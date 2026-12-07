# Characteristic p, marks versus any degree, and the number of quadrics

## Summary

1. (a) Mod p, the rook graph of M-A's map B_𝒮 is exactly the machine 𝒮 run over the finite groups ±ρ̄_j(F(Y_j)), with sign-blind guards. These groups are SL_2(F_p) for p > 3 and p ≥ |Y_j| ≥ 2. At p = 3 they are trivial, and all input marks of the SBR machine coincide. A lifting lemma gives d_p = d_0 once p > 2κ^{d_0}c^{|W|+|W'|+ℓ}, and d_p ≥ c′·log p − O(|W|+|W'|) off the char-0 component. Soft but sharp: for every p, and also for all p at once, infinitely many rejected inputs have marks that connect mod p. Whether all marks connect mod every p ≥ 5 is OPEN. The bounded problem with p in binary and k in unary is NP-complete (deterministic hardness needs a poly-time prime generator; randomized hardness is unconditional). With k in binary it is in PSPACE.
2. (c) is now a theorem for an exactly stated class, and conditional in general. The any-degree clause (distance form) holds iff every rational curve in Z_B is vertical, and this forces the interior loci E_U, E_V (kernel dimension ≥ 2) to contain no rational curves. For realisation-type gadgets B(X,Σ) with Δ ⊂ Σ, the clause holds iff X has no rational curves. If the relevant locus has polynomially many Q-points per bit length, then explicit-coordinate bounded distance is NP-hard only if P = NP (Mahaney), and the binary version is NEXP-hard only if NEXP ⊆ P/poly. That point count is unconditional when the locus has dimension ≤ 1 or maps finitely to an abelian variety. In general it is a Lang-type hypothesis (PS).
3. Side results for (c). "Few rational curves" is DEAD: one rational curve in X already breaks the clause. "Non-proper vertex spaces" are DEAD: E_V is closed, and no infinite orbit of a linear group fits inside it. Normalised integral interior vertices on a curve in E_V are finite (Siegel).
4. (d) Sharper obstruction (PROVED): at every line of a smooth complete intersection of p quadrics, edim − dim ≤ h^1(N_{ℓ/X}) ≤ max(0, p−2). This reproves Reid's p ≤ 2 smoothness for lines. It gives p(W) ≥ δ(W) + 2 for singular W, and at a singular point with p = 3 the normal bundle is O(1)^{N−5} ⊕ O(−2). For fixed p and fixed dim W the realisable W form a bounded family, so the length of finite F_1 is bounded in p. Three quadrics are not universal for any family that contains some W with δ ≥ 2, or an unbounded family of fixed dimension. Existence of singular W with p = 3 is OPEN (a heuristic count says it is a divisor condition).
5. (b) Q.1 and Q.2 hold over F_Q for every finite field Q > D(W), in particular over all large extensions of the base field (PROVED modulo Q.1's proof). Over small fixed q the question is OPEN. The union bound diverges on strata whose conditions span a fixed space. Smoothness along P^m can be forced deterministically by a multiplication matrix (Lemma B2).

---

## (a) Characteristic p for the machine map B_𝒮 of M-A

Notation as in MachinesInBilinearMaps §0–§3. ρ_j(y_i) = T_i := U^iVU^{−i} = I + 3N_i, with N_i = U^iE_{21}U^{−i}, N_i² = 0. For a prime p, put H_{j,p} := ρ̄_j(F(Y_j)) ≤ SL_2(F_p), the image mod p. Conf_p is the set of vectors (e_{q_1},…,e_{q_{n+1}}; (M_j)_{j∈J'}) with M_j ∈ ±H_{j,p}.

**Definition (mod-p machine Γ_p(𝒮)).** The graph on Conf_p in which τ is applicable to c = (q; M) iff the state letters of c in the blocks mentioned by τ are those of τ, and M_j = ±ρ̄_j(v_j) for every sector j inner to τ. The result is τc := g_τ c, computed blockwise as in MachinesInBilinearMaps §2 (state block e_q ↦ e_{q'}, inner sector M ↦ Mρ̄(v)^{−1}ρ̄(v′), boundary sectors M ↦ ρ̄(y)Mρ̄(x)). The reduction of an admissible word W is c̄_W := x_W mod p.

### Theorem A1 (mod-p rook graph = mod-p machine). PROVED

For every prime p, every field L of characteristic p, and all admissible W, W′:
(i) The G_{B_𝒮}-component of the mark m̄_W over L consists of the vertex points (λx, μx′) with x, x′ in the Γ_p-component of c̄_W and either λμ = 0 or x′ ∈ {x} ∪ {τx}, together with the u-points described in M-A(4) with x_W replaced by elements of Conf_p.
(ii) d_{B,L}(m̄_W, m̄_{W'}) = 2⌈d_{Γ_p}(c̄_W, c̄_{W'})/2⌉, and d_{B,L}(m̄_W, (0, c̄_{W'})) = least odd integer ≥ max(d_{Γ_p}, 1).
(iii) For p > 3 and every sector with |Y_j| ≥ 2 and p ≥ |Y_j|, H_{j,p} = SL_2(F_p) (which contains −I). For |Y_j| = 1 and p ≠ 3, H_{j,p} = {I + tN_1 : t ∈ F_p} ≅ Z/p. For p = 3 every H_{j,3} is trivial.

*Proof.* (i), (ii). By M-P(1), the Linear Realisation Lemma (MachinesInBilinearMaps Lemma 1) and (G1)–(G3) hold over L, so d_B = d_Σ on pure points (Lemma 1(c)). For the Σ-graph we need three facts.
- Normalisation: every vector of Conf_p has state-block coordinates 0/1 with exactly one 1 per block. So [x] = [x′] in P(V_0)(L) for x, x′ ∈ Conf_p forces x = x′: the coordinate e_{q_1} fixes the scalar to 1, as in Lemma 2(iv).
- Guards: x ∈ S_τ ⊗ L iff each block lies in the corresponding block of S_τ. For state blocks this is equality of letters. For an inner sector it means M_j = cρ̄(v_j) with c ∈ L, and taking determinants, 1 = c², so c = ±1.
- Moves: by (G3) the Σ-neighbours of [x]_X are [h x]_{X'} with x ∈ S_h, h ∈ {id} ∪ R. If x ∈ Conf_p then h x ∈ Conf_p, because the block maps send ±H to ±H (they multiply by elements of H) and e_q to e_{q'}.
Hence the Σ-component of [c̄_W]_L consists of configuration vertices [x]_{L/R}, x in the Γ_p-component of c̄_W, and each Σ-step applies one Γ_p-edge or id. The distance formulas follow word for word as in M-A(3): pad with id, and use parity of sides. The description of the component in (i) is M-A(4)'s argument verbatim (Lemma 1(a),(d) over L).
(iii) If p ≠ 3 then T_i^t = I + 3tN_i, so ⟨T_i⟩ = {I + sN_i : s ∈ F_p}. N_i has image = kernel = U^i⟨e_2⟩ = ⟨(3i,1)⟩. For i ≠ i′ these lines differ mod p iff p ∤ 3(i−i′), which holds when p > 3 and p ≥ |Y_j| > |i − i′|. In the basis f_1 = (3i′,1), f_2 = (3i,1) of F_p² (independent, because their determinant is 3(i′−i) ≠ 0), N_i maps f_1 ↦ λf_2, f_2 ↦ 0, and N_{i′} maps f_2 ↦ μf_1, f_1 ↦ 0, with λμ ≠ 0. So the two groups are the full lower and upper unitriangular groups in this basis. These generate SL_2(F_p): every element of SL_2 over a field is a product of elementary matrices, and conjugation by a GL_2 basis change preserves SL_2. If |Y_j| = 1, H = ⟨T_1⟩ = {I + sN_1}. If p = 3, U ≡ V ≡ I. ∎

**Corollary A1′ (p = 3 collapse; PROVED modulo the SBR definition of σ, read at arXiv:math/9811105 source, lines 3227–3238).** For the SBR machine 𝒮(M) and the input marks m_u = m_{σ(c_u)}: all m_u are congruent mod 3 as vectors. If some input u_0 is accepted, then for every input u, d_{B,F_3}(o, m_u) ≤ d_{B,Q}(o, m_{u_0}).
*Proof.* In σ(c) the state letters are E(i), x(i), F_{q_i}(i), E′(i), p(i), …, F′_{q_i}(i). They depend on c only through the TM state vector, which is the start vector for every input configuration c_u. Mod 3 every sector block is I. So x_{σ(c_u)} ≡ x_{σ(c_{u_0})} mod 3. Then reduce the rational path from m_{u_0} to o (M-P(2)). ∎

### Theorem A2 (lifting; thresholds in p). PROVED

Let ‖·‖ be the max-row-sum norm on 2×2 matrices. Put c := max_{y, ±} ‖ρ_j(y)^{±1}‖ over all letters, and κ := max over rules τ and sector blocks of ‖A‖·‖A′‖, where the block map of g_τ is M ↦ AMA′ (A, A′ products of fixed ρ-images, or I). Let ℓ be the maximal length of a guard word v_j. For admissible W, W′ and K ≥ 0 put P(K,W,W′) := 2κ^K c^{|W|+|W′|+ℓ}.
1. d_{Γ_p}(c̄_W, c̄_{W'}) ≤ d_𝒮(W,W′) for every p.
2. If p > P(K,W,W′) and d_{Γ_p}(c̄_W, c̄_{W'}) ≤ K, then d_𝒮(W,W′) ≤ d_{Γ_p}(c̄_W, c̄_{W'}).
3. Consequently d_p := d_{Γ_p}(c̄_W, c̄_{W'}) = d_𝒮(W,W′) whenever p > P(d_𝒮, W, W′). If d_𝒮 = ∞, then d_p > K for all p > P(K,W,W′), i.e. d_p ≥ (log(p/2) − (|W|+|W′|+ℓ) log c)/log κ, which tends to ∞ (or d_p = ∞).

*Proof.* 1 is M-P(2): reduce a rational shortest path.
2. Take a Γ_p-walk c̄_W = c_0, c_1, …, c_k = c̄_{W'}, k ≤ K, where c_i = g_{τ_i} c_{i−1} with c_{i−1} passing τ_i's guards mod p (id-steps deleted). Define integer vectors y_0 = x_W and y_i = g_{τ_i} y_{i−1}. The g_τ are total integer linear maps, so y_i is defined, and y_i ≡ c_i mod p by induction (the walk vertices are normalised, so the projective steps are exact vector equalities). Sector blocks of y_i have norm ≤ κ^i c^{|W|} ≤ κ^K c^{|W|}.
Claim: by induction, y_{i−1} = x_{V_{i−1}} for an admissible word V_{i−1} with V_{i−1} = τ_{i−1}⋯τ_1 W (V_0 = W). Assume y_{i−1} = x_{V_{i−1}}. The state letters of y_{i−1} agree with those of c_{i−1}, since they are 0/1 and reduction is injective on them. For an inner sector j of τ_i, M := ρ(u_j(V_{i−1})) satisfies M ≡ ερ(v_j) mod p with ε = ±1. Every entry of M − ερ(v_j) has absolute value ≤ κ^K c^{|W|} + c^ℓ < p, so M = ερ(v_j) over Z. ε = −1 would give ρ(u_j v_j^{−1}) = −I, which is impossible (MachinesInBilinearMaps §0). So M = ρ(v_j), and τ_i applies to V_{i−1} over Z (MachinesInBilinearMaps Lemma 2(i)). Then y_i = g_{τ_i}x_{V_{i−1}} = x_{τ_i V_{i−1}} (Lemma 2(ii)).
At the end, y_k ≡ x_{W'} mod p. Both have entries of absolute value < p/2, so y_k = x_{W'}, and V_k = W′ by Lemma 2(iv). This is an 𝒮-computation of length ≤ k.
3. Apply 2 with K = d_𝒮 to get d_p ≥ d_𝒮, and use 1. If d_𝒮 = ∞, 2 gives the contrapositive. ∎

So FieldsAndBounds Thm F(3)'s logarithmic lower bound for the Mikhailova gadget holds for every S-machine gadget, with the explicit constant 1/log κ. The squarefree upper bound of F(4) is not claimed here: it needs expansion for the specific machine.

### Theorem A3 (the mod-p shadow never separates; PROVED, soft)

Let B = B_U (M-B, universal NTM U), A_p := {u : d_{B,F_p}(o, m_u) < ∞} and A_∀ := ∩_p A_p.
(i) L(U) ⊆ A_∀ ⊆ A_p. Each A_p is decidable, uniformly in p.
(ii) For every prime p, A_p ∖ L(U) is infinite.
(iii) A_∀ ∖ L(U) is infinite. So infinitely many rejected inputs have marks that connect modulo EVERY prime.
*Proof.* (i): the inclusion is Theorem A2(1). Decidability: Γ_p is a finite graph computable from p (Theorem A1). (ii): L(U) is c.e.-complete, hence undecidable. If A_p ∖ L(U) were finite, then L(U) = A_p minus a finite set would be decidable. (iii): A_∀ is Π^0_1 by (i). A c.e.-complete set is not Π^0_1 (otherwise it would be decidable), so A_∀ ≠ L(U). If the difference were finite, L(U) would be Π^0_1. ∎

Status of the earlier question "do marks always connect mod p?". For p = 3: yes (Cor A1′). For B_U and p ≥ 5: OPEN. By A3 the answer is yes for infinitely many rejected u, and by A1(iii) the question is about the SBR machine run over SL_2(F_p). For a machine with no rules, marks W = qr and W′ = q a r disconnect for every p ≠ 3, so the answer is machine-dependent.

### Theorem A4 (complexity as p varies). PROVED except where marked

Fix B = B_U. The input is a word u, a prime p in binary, and k.
- MODRBD¹ = {(u, p, 1^k) : d_{B,F_p}(o, m_u) ≤ k}.
- MODRBD² = the same with k in binary.
- MODRCONN = {(u,p) : d < ∞}.
(i) MODRBD¹ ∈ NP. MODRBD², MODRCONN ∈ PSPACE.
(ii) MODRBD¹ is NP-hard under polynomial-time Las Vegas (ZPP) many-one reductions. It is NP-hard under deterministic polynomial-time many-one reductions CONDITIONAL on (PR): a deterministic algorithm that outputs, in time poly(b), a prime p ≥ 2^b.
(iii) Hardness of MODRBD² beyond NP, and any hardness for MODRCONN: OPEN.
*Proof.* (i) Primality is in P (Agrawal–Kayal–Saxena). For MODRBD¹, guess ≤ k labelled Γ_p-steps and verify them mod p in time poly(k, |u|, log p). This is legitimate by Theorem A1(ii); arbitrary vector inputs reduce the same way. For the PSPACE bounds, the vertices of Γ_p have O(log p) bits and adjacency is polynomial-time; reachability within k steps, with a counter of log k bits, is in NPSPACE = PSPACE (Savitch).
(ii) Let L ∈ NP. M-B and M-D give a poly-time map x ↦ (u_x, K_x) with K_x ≤ poly(|x|), such that x ∈ L ⇒ d_0(o, m_{u_x}) ≤ K_x and x ∉ L ⇒ d_0 = ∞. Choose a prime p > P(K_x, σ(c_{u_x}), W_0); its bit length is b = O(K_x + |u_x|) = poly(|x|). By A2(1),(3): x ∈ L ⇒ d_p ≤ K_x, and x ∉ L ⇒ d_p > K_x. Producing p: by Chebyshev's bound, the primes in [2^b, 2^{b+1}) have density ≥ c/b, so random sampling with AKS succeeds in expected poly(b) time and the output is always correct (Las Vegas). Deterministically, (PR) supplies p. ∎

---

## (c) Polynomial integer marks versus an any-degree clause

Throughout, B: U × V → W is concise and bilinear, Z_B ⊂ P(U) × P(V) is its zero scheme, X_B ≅ Z_B is its Segre image, and k is an algebraically closed field. A curve in Z_B is *vertical* if it lies in a fibre {u} × P(V) or P(U) × {v}. A *rational curve* is the image of a nonconstant morphism P^1 → Z_B. Chains of curves and their lengths are as in RealisationAndDoublings Thm 1(iii).

**(AD) any-degree clause, distance form.** For all z, z′ ∈ X_B(k), the least length of a chain of rational curves (any degree) joining z and z′ equals the least length of a chain of lines.

### Lemma C1 (AD = verticality). PROVED, any algebraically closed k

AD holds iff every rational curve in Z_B is vertical.
*Proof.* ⇐: Z_B ∩ ({u} × P(V)) = {u} × P(ker B(u,·)) is linear, and Segre maps it to a linear space inside X_B. So two points of a vertical rational curve lie on a line of X_B. In a rational chain z = y_0, y_1, …, y_k = z′ (y_i ∈ C_i ∩ C_{i+1}), replace C_i by the line through y_{i−1} and y_i, or drop it if they coincide. The length does not increase, and lines are rational curves.
⇒: Let f = (u(t), v(t)): P^1 → Z_B be nonconstant with both u and v nonconstant. Lines of X_B lie in fibres (LowOrderTensors Lemma 0), so two points of the image lie on a common line only if they share u or share v. The sets A = {(t,t′) : u(t) = u(t′)} and B = {(t,t′) : v(t) = v(t′)} are closed in P^1 × P^1. If every pair of image points had line distance ≤ 1, then A ∪ B = P^1 × P^1, which is irreducible, so A or B is everything, i.e. u or v is constant. So some pair at rational distance 1 has line distance ≥ 2, and AD fails. ∎

**Interior loci.** E_U := {[u] : dim ker B(u,·) ≥ 2} and E_V := {[v] : dim ker B(·,v) ≥ 2}. These are closed (rank conditions). In any rook path, an interior vertex has two distinct neighbours on the path, so **every interior vertex of a shortest path lies in E_U ∪ E_V**, over any field.

### Theorem C2 (AD ⇒ interior loci contain no rational curves). PROVED, any algebraically closed k

If AD holds, then neither E_U nor E_V contains a rational curve.
*Proof.* Let u: P^1 → E_U be nonconstant, with a homogeneous polynomial lift. Over the function field k(t), the matrix B(u(t),·) has rank equal to its rank at a general point, which is ≤ dim V − 2. So there are k(t)-independent kernel vectors v_1(t), v_2(t), with polynomial entries after clearing denominators.
- If [v_1(t)] is nonconstant: t ↦ ([u(t)],[v_1(t)]) extends to a morphism P^1 → P(U) × P(V). It lies in Z_B on a dense open set, hence everywhere, so it is a non-vertical rational curve, contradicting Lemma C1.
- If [v_1] and [v_2] are both constant, = [a] and [b] with a, b independent, then a, b ∈ ker B(u(t),·) for all t. So v_3 = a + tb is a nonconstant kernel section, and we are back in the first case.
E_V is symmetric. ∎

### Corollary C3 (what AD excludes). PROVED (part (iv) modulo Siegel)

Assume AD over k = Q̄ (B over Q).
(i) *Linear-group machines.* char k = 0. If Γ ≤ GL(V)(k) and Γ·[x] ⊂ E_V, then Γ·[x] is finite. In particular, if a single linear map g has g^n[x] ∈ E_V for all n ≥ 0, the orbit is finite. So no unguarded linear counter can run through interior vertices.
(ii) *MachinesInBilinearMaps gadgets.* For every map of MachinesInBilinearMaps Lemma 1 with some g ≠ id and dim S_g ≥ 2, AD fails. (This reproves Remark 1 after R1 in LowOrderTensors.)
(iii) *Non-proper vertex spaces.* A vertex set that is not closed constrains nothing beyond its Zariski closure, which lies in the closed set E_V. Torus orbits, unipotent orbits and orbits of any positive-dimensional connected linear group are excluded by (i).
(iv) *Integral marks.* Let ℓ be a linear form over Q and Y ⊂ E_V an irreducible curve with Y ⊄ {ℓ = 0}. Then only finitely many points of Y(Q) are represented by integer vectors with ℓ = ±1.

*Proof.* (i) Let G be the Zariski closure of Γ. The closure of Γ[x] equals the closure of G[x], and lies in E_V. The connected group G^0 is generated by its one-dimensional connected closed subgroups (a maximal torus, root subgroups and one-parameter unipotent subgroups; char 0). If all of them fix [x], then G^0 does, and G[x] is finite. Otherwise some H ≅ G_a or G_m has H[x] ≠ [x]. The orbit map is a nonconstant map from an open subset of P^1, and the closure of its image is a rational curve in E_V, contradicting C2.
(ii) Take α ∈ S_g∖0 with g ≠ id. The vertex (α,0) has neighbours αe_id and αe_g, so P(S_g) × {0} ⊂ E_V, a projective space of dimension ≥ 1, which contains lines. Contradiction with C2.
(iii) restates (i).
(iv) By C2, Y has geometric genus ≥ 1. Y meets the hyperplane {ℓ = 0}, so Y ∖ {ℓ = 0} is an affine curve of genus ≥ 1 with at least one point at infinity. The given points are integral points on it (integral after passing to the normalisation, up to a fixed denominator). Siegel's theorem says they are finite. ∎

### The problems

B is fixed over Q. The input is a point p ∈ P(U)(Q) ⊔ P(V)(Q) and a point q, each as a primitive integer vector in binary, plus k. Paths run over Q.
- BD¹_EX(B) = {(p,q,1^k) : d_{G_B}(p,q) ≤ k}.
- BD²_EX(B) = the same with k in binary.
For a closed Y ⊂ P^n_Q put N_Y(m) := #{y ∈ Y(Q) : the primitive integer vector of y has bit length ≤ m}.
**(PS) for Y**: N_Y(m) ≤ poly(m).

### Theorem C4 (incompatibility, general class). PROVED MODULO Mahaney

Let B be concise over Q with AD, and assume:
- **(EA) effective anchors**: for every vertex point p ∈ P(V)(Q), the set A(p) := N(p) ∩ E_U is finite, and a polynomial-time algorithm outputs its Q-points; symmetrically for P(U).
- (PS) for E_U and for E_V.
Then: if BD¹_EX(B) is NP-hard, P = NP. If BD²_EX(B) is NEXP-hard, NEXP ⊆ P/poly.

*Proof.* |A(p)| ≤ deg E_U =: c for every p, because a zero-dimensional linear section of E_U has at most deg E_U points (Bézout).
Distance reduction. Let p ≠ q. Then d_G(p,q) = 1 iff p, q are on opposite sides with B(p,q) = 0. d_G(p,q) = 2 iff they are on the same side and N(p) ∩ N(q) ≠ 0, a kernel-intersection test in linear algebra. Otherwise every shortest path p, w_1, …, w_{d−1}, q has interior w_1, w_{d−1} ∈ E with w_1 ∈ N(p), w_{d−1} ∈ N(q), all rational. So
 d_G(p,q) = 2 + min{d_G(a,a′) : a ∈ A(p)(Q), a′ ∈ A(q)(Q)}.
Sparse set. S := {⟨P, P′, 1^j⟩ : P, P′ ⊂ (E_U ∪ E_V)(Q), |P|, |P′| ≤ c, min_{a∈P, a′∈P′} d_G(a,a′) ≤ j}. A string of length ≤ m lists ≤ 2c points of bit length ≤ m, so #S^{≤m} ≤ (m+1)·(N_{E_U}(m) + N_{E_V}(m) + 1)^{2c}, which is poly(m) by (PS).
Reduction. f(p,q,1^k) is: a fixed yes-instance if p = q, or if the d ≤ 2 tests succeed with d ≤ k; a fixed no-instance if k < 3; otherwise ⟨A(p), A(q), 1^{k−2}⟩. f is polynomial-time by (EA) and correct by the distance formula. So BD¹_EX ≤_m^p S.
If SAT ≤_m^p BD¹_EX, then SAT ≤_m^p S with S sparse, and P = NP by Mahaney's theorem. The hypothesis there is only that S is sparse and NP-hard; S need not lie in NP (proof read in Grochow, arXiv:1610.05825, source lines 124–144: the pruning argument uses only the census bound s(n) and the reduction f).
Binary k. S′ := {⟨P, P′, 1^m, i, β⟩ : bit i of min(min d_G, 2^m) is β} is sparse by the same count. BD²_EX is polynomial-time truth-table reducible to S′, so it is in P/poly: the advice lists S′ up to the query length. NEXP-hardness would put NEXP in P/poly. ∎

### Theorem C5 (incompatibility, realisation class; exact class). PROVED (iii) modulo classical theorems

**Class 𝓡_Δ.** The maps B = B(X,Σ) of RealisationAndDoublings Thm 1 over Q, with X ⊂ P^r_Q projective and Σ ⊂ X × X closed with Δ_X ⊂ Σ. This contains every machine gadget of the earlier chapters that has "id ∈ 𝒢", in particular RealisationAndDoublings Thm 2 and LowOrderTensors R2. φ = v_e∘(embedding).
(i) AD holds iff X_{Q̄} contains no rational curve.
(ii) If (PS) holds for φ(X), then BD¹_EX(B) NP-hard ⇒ P = NP, and BD²_EX(B) NEXP-hard ⇒ NEXP ⊆ P/poly. (EA) is not needed.
(iii) (PS) holds unconditionally if X_{Q̄} has no rational curves and either dim X ≤ 1, or X admits a finite morphism over Q to an abelian variety. In general, "no rational curves ⇒ (PS)" is a Lang-type statement and is not proved here; on it the theorem is CONDITIONAL.

*Proof.* (i) ⇐ is RealisationAndDoublings Thm 1(iii), which gives exactly AD. ⇒: let c: P^1 → X be nonconstant. Since (x,x) ∈ Σ, (φc(t), φc(t)) ∈ Σ_0 ⊂ V(𝔽), so t ↦ (φc(t)⊗φc(t), [φc(t), 0]) lies in Z_B (RealisationAndDoublings Step 3). Both coordinates are nonconstant, so this is a non-vertical rational curve, and AD fails by Lemma C1.
(ii) By RealisationAndDoublings Step 3 and Thm 1(i),(ii), the following is a polynomial-time classification of an arbitrary input point:
- rank(u) ≥ 2: isolated;
- u = α⊗β: factor it, then evaluate the fixed forms 𝔽, ℍ. It is attached at distance 1 to [α,0] if (α,β) ∈ V(𝔽), and to [0,β] if (α,β) ∈ V(ℍ);
- [a,0]: a genuine vertex point iff a ∈ φ(X) (evaluate the equations of φ(X)); otherwise it has no neighbours;
- mixed [a,b]: a leaf on a⊗b if (a,b) ∈ Σ_0, else isolated.
Each input thus has ≤ 2 attached vertex points of φ(X)(Q) at a common offset o ∈ {0,1,2}. The finitely many private configurations (equal points, a common u, leaves on the same u) are decided directly. Distances between vertex points are 2·d_{𝔅_Σ} (Thm 1(i)). Now repeat the proof of C4 with P, P′ ⊂ φ(X)(Q) × {L,R}, |P| ≤ 2, offsets subtracted from k, and (PS) for φ(X).
(iii) Heights of points of X in two projective embeddings by ample bundles are linearly comparable (Weil height machine; Hindry–Silverman Part B). So (PS) does not depend on the embedding, and bit length ≍ logarithmic height.
- dim X ≤ 1. A Q-point lies either in the finite intersection of two distinct geometric components, or on a geometrically irreducible component C defined over Q. The normalisation C̃ has genus ≥ 1, since a rational normalisation would make C a rational curve. Genus ≥ 2: C̃(Q) is finite (Faltings 1983). Genus 1: C̃(Q) is empty or an elliptic curve with E(Q) ≅ Z^r ⊕ T, and an ample height on it is a positive definite quadratic form plus a linear form plus O(1) (Néron–Tate). So #{h ≤ m} = O(m^{r/2} + 1). Points of C correspond to points of C̃, up to finitely many, with comparable heights.
- ψ: X → A finite over Q. ψ(X) ⊂ A is closed. By Faltings 1991 (Mordell–Lang for abelian varieties), ψ(X)(Q) is a finite union of x_i + B_i(Q), with B_i abelian subvarieties. On each translate, an ample height is quadratic plus linear in B_i(Q) ≅ Z^{r_i} ⊕ T, giving O(m^{r_i/2} + 1) points. ψ^*(ample) is ample on X, and fibres have ≤ deg ψ points, so N_X(m) ≤ deg ψ · poly(m).
All classical inputs are used as stated in the literature and were not re-read. ∎

**Remarks.** (1) RealisationAndDoublings Thm 3′ is the abelian case of C5 (ψ = id).
(2) MachinesInBilinearMaps' B_𝒮 has rational vertex spaces and fails AD by C3(ii). So within 𝓡_Δ the theorem answers RealisationAndDoublings open question 1: for every 𝓡_Δ gadget whose vertex space has dimension ≤ 1, or maps finitely to an abelian variety, AD and NP-hard explicit bounded distance are incompatible unless P = NP. For higher-dimensional rational-curve-free vertex spaces it is CONDITIONAL on (PS).
(3) A counterexample to the general incompatibility would need a variety without rational curves carrying superpolynomially many Q-points of bit length ≤ m. That contradicts Lang-type expectations; (PS) was not derived here from a named conjecture.
(4) The connectivity form of AD is weaker: rational curves inside one rook component are allowed. C1–C5 do not cover it. OPEN.

---

## (d) The minimal number of quadrics

### Proposition D1 (tangent excess at a line). PROVED, any field

Let X ⊂ P^N be a smooth complete intersection of p quadrics, n = N − p, and ℓ ⊂ X a line. Then
 edim_ℓ F_1(X) − dim_ℓ F_1(X) ≤ h^1(N_{ℓ/X}) ≤ max(0, p − 2).
If h^1(N_{ℓ/X}) = p − 2 ≥ 1, then N_{ℓ/X} ≅ O(1)^{N−p−2} ⊕ O(−2). For p = 3 this is O(1)^{N−5} ⊕ O(−2).
*Proof.* N := N_{ℓ/X} is a vector bundle of rank n − 1 = N − p − 1 (X is smooth along ℓ). By adjunction its degree is (N + 1 − 2p) − 2 = N − 1 − 2p. N ⊂ N_{ℓ/P^N} = O(1)^{N−1}. Write N = ⊕O(a_i) (Grothendieck). A nonzero map O(a_i) → O(1)^{N−1} forces a_i ≤ 1.
T_{[ℓ]}F_1(X) = H^0(N), so edim = h^0(N) = (2N − 2 − 3p) + h^1(N) by Riemann–Roch (deg + rank = 2N − 2 − 3p). F_1(X) is the zero scheme of a section of (Sym²U^∨)^{⊕p}, of rank 3p, on Gr(2,N+1), which has dimension 2N − 2. So every component through ℓ has dimension ≥ 2N − 2 − 3p (Krull), and the first inequality follows.
Let P = {i : a_i ≥ 0} and Ng = {i : a_i < 0}. Then Σ_P a_i ≤ |P| ≤ (N − p − 1) − |Ng|, and Σ_{Ng} |a_i| = Σ_P a_i − (N − 1 − 2p) ≤ p − |Ng|. So h^1(N) = Σ_{Ng}(|a_i| − 1) ≤ p − 2|Ng|. If h^1 ≥ 1 then |Ng| ≥ 1, so h^1 ≤ p − 2. Equality forces |Ng| = 1 with a = −2 and all a_i = 1 on P. ∎

**Corollary D2.** (i) For p ≤ 2, F_1(X) is smooth of the expected dimension 2N − 2 − 3p at every point. This is Reid's Thm 2.6 restricted to lines, reproved; the cross-check agrees. (ii) For singular W, p(W) ≥ δ(W) + 2, where δ(W) = max_x(edim_x − dim_x). This improves Q.5's "3p ≥ δ". (iii) If p(W) = 3, then W has edim_x ≤ dim_x + 1 at every point, and the normal bundle at singular points is the one in D1.

### Proposition D3 (boundedness). PROVED (standard finiteness arguments)

Fix p and w. Every W with dim W = w that is F_1 of a smooth complete intersection of p quadrics arises with N ≤ (w + 2 + 3p)/2, because some component has dimension ≥ 2N − 2 − 3p. So such W are fibres of F_1(𝒳/P) → P for finitely many N, where P is the finite-type parameter space of smooth complete intersections. They form a bounded family. In particular:
- for fixed p, the lengths of finite F_1(X) are bounded by some L_p: the quasi-finite locus is open, and fibre length is upper semicontinuous and constructible on a finite-type base;
- hence p(n reduced points) → ∞ and p(Spec k[x]/(x^n)) → ∞ as n → ∞.

**Verdict on "three quadrics universal for an infinite family".** DEAD for:
- every family containing a W with δ(W) ≥ 2, e.g. Spec k[x,y]/(x,y)², or the union of the three coordinate axes;
- every family of fixed dimension that is not bounded;
- finite schemes of unbounded length.
Any infinite family with p = 3 must have δ ≤ 1 and, if unbounded, unbounded dimension. OPEN: existence of singular W with p(W) = 3. Heuristic, not a proof: the lines with N ≅ O(1)^{N−5} ⊕ O(−2) have h^1(End N) = 2(N−5). The pairs (X, ℓ) with such ℓ then have codimension 2(N−5) among pairs, and the count 9 − (2N−2) + 2(N−5) = 1 says the nets carrying such a line form a divisor for every N ≥ 6. Unchecked: that a general member of that divisor is smooth, and that dim_ℓ F_1 = 2N − 11 there. For N = 6 this is the classical "lines of the second kind" on the genus-5 Fano threefold, which I did not source.

---

## (b) Finite fields for Q.1 / Q.2

### Proposition B1. PROVED MODULO the proof of Q.1 (resp. Q.2)

Let S ⊂ P^m_{F_q} be cut out by quadrics, with data as in Q.1. There is D = D(S, Γ) such that for every finite field F_Q ⊇ F_q with Q > D, the conclusions (i)–(iii) of Q.1 hold over F_Q. Hence, by Cor Q.1′ and LowOrderTensors S2 (valid over any field), every projective W/F_q satisfies: W_{F_Q} ≅ F_1(X) for a smooth complete intersection of quadrics X over F_Q, for all Q > D(W). The same holds for Q.2.
*Proof.* Q.1's proof uses that K is infinite only to pick a K-point outside the bad set. That set is constructible, defined over the base field, and of dimension < M := p·dim Γ′; the dimension counts are made over the algebraic closure in every characteristic. Its closure B̄ is a proper closed subset defined over F_q, so some nonzero f ∈ F_q[A^M] of degree D vanishes on it. By Schwartz–Zippel, |V(f)(F_Q)| ≤ D·Q^{M−1} < Q^M. ∎

### Lemma B2 (deterministic smoothness along P^m). PROVED, any field

Take r ≥ p + m and identify z ∈ K^{m+1} with z(t) = Σ z_k t^k. Let (L_{ij}(z)) be the p × (p+m) matrix of the multiplication map K[t]_{<p} → K[t]_{<p+m}, f ↦ z·f, and put Q_i = γ_i(z) + Σ_j u_j L_{ij}(z) + (any form of degree ≥ 2 in u). Then X = V(Q_1, …, Q_p) is smooth of codimension p at every point of X ∩ P^m.
*Proof.* At (z, 0), dQ_i has du_j-component L_{ij}(z), because the u-quadratic terms have zero differential there. For z ≠ 0 the matrix has rank p over K̄ (K̄[t] is a domain), so the dQ_i are independent (Jacobian criterion). ∎

OPEN over small fixed q. The union bound over closed points diverges on strata whose conditions span a fixed space. Stratum 3(a) is cured by p ≥ dim Γ with γ's spanning Γ, and smoothness along P^m by B2. Smoothness off P^m and strata 3(b)–(d) remain. The degree D in B1 is not explicit.

---

## Candidates examined

| id | candidate | verdict | rung | reason |
|---|---|---|---|---|
| a1 | mod-p graph described exactly | SURVIVES | K4 | Thm A1 |
| a2 | p = 3 total collapse of input marks | SURVIVES | K3 | U ≡ V ≡ I mod 3; Cor A1′ |
| a3 | rejected marks separate mod some p | DEAD | K1 | Thm A3, Π^0_1 vs c.e.-complete |
| a4 | all marks connect mod every p (as R1(3)) | OPEN (machine-dependent) | — | no-rule machine fails; B_U unknown for p ≥ 5 |
| a5 | MODRBD¹ NP-complete | SURVIVES (ZPP; deterministic CONDITIONAL on PR) | K4 | Thm A4 |
| a6 | MODRBD² NEXP-hard | DEAD | K1 | in PSPACE |
| c1 | AD ⟺ X has no rational curves (𝓡_Δ) | SURVIVES | K4 | C5(i) |
| c2 | few rational curves + many points | DEAD | K3 | one curve suffices (C5(i), C2) |
| c3 | non-proper / torus / unipotent vertex spaces | DEAD | K3 | E_V closed; C3(i) |
| c4 | MachinesInBilinearMaps linear gadgets with AD | DEAD | K3 | C3(ii) |
| c5 | full incompatibility, all concise B, unconditional | NOT REACHED; CONDITIONAL on PS (+EA) | — | needs Lang-type counts in dim ≥ 2 |
| c6 | AD connectivity form | OPEN | — | rational curves inside components allowed |
| d1 | δ ≤ 3p bound sharp | IMPROVED | K4 | δ ≤ p − 2 (D1) |
| d2 | p = 3 universal for an infinite family (bounded dim, or containing δ ≥ 2) | DEAD | K2 | D1, D3 |
| d3 | singular W with p = 3 exists | OPEN | — | divisor heuristic only |
| b1 | Q.1 over all large finite fields | SURVIVES | K4 | B1 |
| b2 | Q.1 over F_2 or any fixed small q | OPEN | — | union bound diverges |
| b3 | Weil restriction from F_{q^k} | DEAD | K3 | projectivised product of cones is singular |

## Open questions, ranked

1. (PS) for varieties without rational curves in dimension ≥ 2, or a direct proof of C4/C5 avoiding it, e.g. via Mori (K_X nef) plus the integral-point version C3(iv).
2. Do the marks of B_U connect mod every p ≥ 5? This is the SBR machine over SL_2(F_p). Expansion (SGV) for MODRBD upper bounds.
3. Hardness of MODRCONN and MODRBD² (PSPACE?).
4. Singular W with p(W) = 3: make the divisor count rigorous. Explicit rate for p(n points).
5. Q.1 over small q.
6. AD in connectivity form.


## Sources and what was not checked

Read: Agrawal's proof of Mahaney's theorem as given by Grochow (arXiv:1610.05825), valid for arbitrary sparse NP-hard sets; the definition of σ(c) in Sapir–Birget–Rips (arXiv:math/9811105).

Used as stated and not re-read: Faltings 1983 (Mordell) and 1991 (Mordell–Lang for abelian varieties), Siegel's theorem on integral points, Néron–Tate heights, Agrawal–Kayal–Saxena, Chebyshev's bound on primes, Grothendieck's splitting theorem, and T_ℓF_1 = H^0(N_{ℓ/X}).

Not checked: Sapir–Birget–Rips beyond the definition of σ(c); comparability constants for heights; the polynomial-time solving of zero-dimensional systems implicit in hypothesis (EA), which is assumed.
