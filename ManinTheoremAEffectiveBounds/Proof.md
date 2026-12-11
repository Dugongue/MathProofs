# Proofs

Conventions follow the README. All spaces are of finite type. H is a simply connected, homotopy-associative H-space with unit o, and χ_s: H → H is the s-fold sum. Homotopy associativity gives χ_a ∘ χ_b ≃ χ_{ab}: bracketings of a product of ab copies of the same map are homotopic by finitely many uses of the associativity homotopy. For a pair (U,V), the product pair is (H,o) × (U,V) = (H × U, o × U ∪ H × V). The map χ_s × id is a self-map of this pair.

## 1. Convolution powers modulo p

Let F = F_p. Since H has finite type, the Künneth theorem over a field gives H*(H^N; F) ≅ H*(H;F)^{⊗N}. The relative Künneth theorem over a field gives a natural isomorphism

  H*((H,o) × (U,V); F) ≅ H̃*(H;F) ⊗ H*(U,V;F), (1.1)

natural in self-maps of (H,o). (Relative Künneth theorem over a field, Spanier, *Algebraic Topology*, Ch. 5; cited by name, not opened.) Under (1.1), (χ_s × id)* = χ_s*|_{H̃} ⊗ id.

Let μ_N: H^N → H be the left-normed N-fold product and Δ_N: H → H^N the diagonal, so that χ_N = μ_N Δ_N. Write Δ^{(N)} = μ_N*: H*(H) → H*(H)^{⊗N} and m_N = Δ_N*: H*(H)^{⊗N} → H*(H) for the N-fold cup product. Let ε be the projection onto H⁰ followed by the unit, and ρ = id − ε the projection onto positive degrees. Expand id^{⊗N} = (ε + ρ)^{⊗N} into 2^N terms indexed by subsets S ⊆ {1,…,N}, the places where ρ stands. Since o is a homotopy unit, μ_N restricted to the coordinates in S (with o elsewhere) is homotopic to the left-normed |S|-fold product. So the S-term equals ρ^{(|S|)} := m_{|S|} ∘ ρ^{⊗|S|} ∘ Δ^{(|S|)}, and

  χ_N* = Σ_{i=0}^{N} C(N,i) ρ^{(i)},  ρ^{(0)} = ε. (1.2)

**Lemma 1.1.** For x ∈ H̃^j(H;F), ρ^{(i)}(x) = 0 whenever 2i > j.

*Proof.* ρ^{(i)}(x) is the cup product of the components of Δ^{(i)}x in H^{a_1} ⊗ ⋯ ⊗ H^{a_i} with all a_l ≥ 1 and Σ a_l = j. Since H is simply connected, H¹(H;F) = Hom(H₁H, F) = 0, so every nonzero component has all a_l ≥ 2. That forces 2i ≤ j. ∎

**Lemma 1.2.** If 2p^e > j ≥ 1, then χ_{p^e}* = 0 on H̃^j(H;F_p).

*Proof.* By (1.2), χ_{p^e}* = ε + Σ_{0<i<p^e} C(p^e,i)ρ^{(i)} + ρ^{(p^e)}. The binomial coefficients in the middle vanish mod p, ε vanishes in positive degree, and the last term vanishes by Lemma 1.1. ∎

## 2. Proof of Theorem 1

**(a)** First let A = F_p. A class in H^k((H,o)×(U,V);F_p) is, by (1.1), a sum of tensors h ⊗ w with h ∈ H̃^j(H), 1 ≤ j ≤ k. With e = e_p(k) we have 2p^e > k ≥ j, so Lemma 1.2 kills every h. Hence (χ_{p^e} × id)* = 0.

Next let A = Z/p^a and argue by induction on a. The coefficient sequence 0 → Z/p → Z/p^a → Z/p^{a−1} → 0 gives an exact sequence

  H^k(−;Z/p) →ι H^k(−;Z/p^a) →π H^k(−;Z/p^{a−1})

of relative groups, natural in χ × id. Let x ∈ H^k(−;Z/p^a) and y = (χ_{p^{(a−1)e}} × id)*x. By induction π(y) = 0, so y = ι(z) for some z, and then (χ_{p^e} × id)*y = ι((χ_{p^e}×id)*z) = 0. Since χ_{p^{(a−1)e}} ∘ χ_{p^e} ≃ χ_{p^{ae}}, the class (χ_{p^{ae}} × id)*x vanishes.

For a general finite A, decompose A into cyclic summands of prime-power order. Each p-primary summand is killed by p^{a_p e_p(k)}, where p^{a_p} is the p-part of the exponent. Since χ_{st} ≃ χ_s ∘ χ_t ≃ χ_t ∘ χ_s, a multiple of a killing integer still kills, so the product σ(N,k) kills every summand.

**(b)** Write A = Z^b ⊕ T with T finite, and α = α_Z + α_T. The class α_T is killed by σ(τ(A), k) by (a). Each coordinate of α_Z is an integral class with Nα_Z = 0. By the Bockstein sequence of 0 → Z →N Z → Z/N → 0 it is β(γ) for some γ ∈ H^{k−1}(−;Z/N), and β commutes with (χ × id)*. By (a), (χ_{σ(N,k−1)} × id)*γ = 0. Multiply the two integers.

**(c)** Write L = H^k(H × U, o × U; Z)/torsion. By (1.1) over Q,

  L ⊗ Q = ⊕_{j=2}^{k} H̃^j(H;Q) ⊗ H^{k−j}(U;Q),

and L ⊂ L ⊗ Q.

*Claim.* On H̃^j(H;Q), the operator χ_r* satisfies ∏_{i=1}^{⌊j/2⌋}(χ_r* − r^i) = 0.

Let I be the augmentation ideal of H*(H;Q). The map χ_r* is a ring endomorphism preserving I, so it preserves each power I^i. By (1.2) over Q, χ_r*x = r x + Σ_{i≥2} C(r,i)ρ^{(i)}(x), and ρ^{(i)}(x) ∈ I^i ⊆ I² for i ≥ 2. Hence χ_r* acts on I/I² as multiplication by r, and on I^i/I^{i+1} as multiplication by r^i, because I^i is spanned by products of i elements of I. Positive-degree elements have degree at least 2, so I^i vanishes in degree j once i > j/2. Thus χ_r* − r^i maps I^i ∩ H^j into I^{i+1} ∩ H^j, and the product over 1 ≤ i ≤ ⌊j/2⌋ vanishes in degree j.

Put ℓ = ⌊k/2⌋ and P(T) = ∏_{i=1}^{ℓ}(T − r^i). The claim, tensored with H*(U;Q), gives P(M) = 0 for M = (χ_r × id)* on L ⊗ Q, hence on L. Expand P(T) = T^ℓ + Σ_{j=1}^{ℓ}(−1)^j e_j T^{ℓ−j}, where e_j is the j-th elementary symmetric function of r, r², …, r^ℓ. Each e_j is divisible by r^j. Therefore M^ℓ = −Σ_j (−1)^j e_j M^{ℓ−j} ∈ r·End(L). Since M^ℓ = (χ_{r^ℓ} × id)* on L, every x ∈ H^k(−;Z) satisfies (χ_{r^ℓ}×id)*x = r y + θ with θ torsion and tθ = 0. By (b), applied with coefficients Z, the map χ_{σ(t,k−1)} kills θ. So (χ_{r^ℓ σ(t,k−1)} × id)*x = r·(χ_{σ(t,k−1)}×id)*y. For A = Z^b ⊕ T apply this coordinatewise on Z^b. On H^k(−;T), the group is killed outright by σ(τ(A),k), using (a). ∎

**(d)** BU is simply connected, of finite type, and a homotopy-commutative and homotopy-associative H-space under Whitney sum. Since c(2ξ) = c(ξ)², we get χ₂*c₂ = 2c₂ + c₁² ≡ c₁² ≠ 0 in H⁴(BU;F₂) = F₂c₁² ⊕ F₂c₂. On the other hand, c(4ξ) = c(ξ)⁴ gives χ₄*c₂ = 4c₂ + 6c₁² ≡ 0 mod 2, and χ₄*c₁² = 16c₁². Also σ(2,4) = 2^{e₂(4)} = 4, because 2·2¹ = 4 is not greater than 4 while 2·2² > 4. ∎

**Bound on σ.** If e_p(k) ≥ 1, minimality gives 2p^{e−1} ≤ k, so p^{e} ≤ pk/2. Hence σ(N,k) ≤ ∏ p^a(k/2)^a = N(k/2)^{Ω(N)} ≤ N^{1+log₂(k/2)} = N^{log₂ k}, using Ω(N) ≤ log₂ N.

## 3. Proof of Theorem 2

We follow Manin §4.3 and §6.2 and keep his notation. Y_n → Y_{n−1} is the principal K(π_n, n)-fibration with k-invariant k_n ∈ H^{n+1}(Y_{n−1}; π_n), where π_n = π_n(Y). Each H_n is a simplicial abelian group, so χ_q is a strict homomorphism and commutes with projections H_n → H_{n−1}. Property (∗) through d is equivalent to k_n ⊗ Q = 0 for all n ≤ d, since Y_d is rationally a product of Eilenberg–MacLane spaces exactly when its minimal model has zero differential through degree d (Manin, Prop. 2.1).

**Step 1 (q₀).** Rationally, u_{n−1} is an equivalence and k_n vanishes, so u_{n−1}*k_n ∈ H^{n+1}(H_{n−1}; π_n) is torsion. Its order divides N₀·τ(π_n): coordinatewise, the free-coefficient part lies in the torsion of H^{n+1}(H_{n−1}; Z) and the torsion-coefficient part is killed by τ(π_n). Theorem 1(b) with (U,V) = (pt, ∅) gives χ_{q₀}*u_{n−1}*k_n = 0. The pulled-back principal fibration is trivial, which yields û.

**Step 2 (q₁).** Put A = H_n × M(û), B = H_n × H_n ∪ o × M(û) and C = o × M(û). Then (A,B) = (H_n, o) × (M(û), H_n). The lifting-extension problem of Manin's step 2 with multiplier q₁ is the pullback of the problem with q₁ = 1 along the map of pairs χ_{q₁} × id. This is checked on the three pieces of the diagram: the top map becomes add∘(χ_{q₁}, id) on H_n × H_n and stays the projection on o × M(û), and the bottom map becomes (χ_{q₀}χ_{q₁}, id). By naturality its obstruction is O(q₁) = (χ_{q₁} × id)*O(1) ∈ H^{n+1}(A,B; π_n). The group H^{n+1}(A,B; Z) is finite of exponent N₁: by Künneth over Q it is H̃*(H_n;Q) ⊗ H*(M(û), H_n;Q) = 0, since û is a rational equivalence. With coefficients π_n, the class O(1) is a sum of a free-coefficient part of order dividing N₁ and a part with finite coefficients. Theorem 1(b) for the pair (H_n,o) × (M(û),H_n) gives O(q₁) = 0. This replaces Manin's detour through the triple (A,B,C) and Lemma 3.6(iii).

**Step 3 (q₂).** Let act = Hact|_{H_n × Y_n}. The two maps act∘(add, id) and act∘(id, act) from H_n × H_n × Y_n to Y_n agree strictly on o × o × Y_n, since both equal the identity there. They lie over maps to Y_{n−1} that are homotopic relative to that subspace by the inductive hypothesis. Lift such a homotopy relative to o × o × Y_n. The difference class D then lies in H^n(H_n × H_n × Y_n, o × Y_n; π_n). Manin shows that the diagram commutes after rationalization. Relative rational cohomology injects into absolute rational cohomology, because the restriction to o × Y_n is split. So the lifted homotopy can be chosen with D torsion, of order dividing N₂·τ(π_n). Replacing act by act∘(χ_{q₂}, id) replaces D by (χ_{q₂} × χ_{q₂} × id)*D. This uses act(χ(h₁ + h₂), y) = act(χh₁ + χh₂, y), since χ is a homomorphism, and χ_{q₂} × χ_{q₂} is the power map of the product H-space H_n × H_n. Theorem 1(b) kills the new D.

The left square of (4.3) then holds strictly, as in Manin: act_n(h, u_n h′) = û(χ_{q₁q₂}h + χ_{q₁q₂}h′) = u_n(h + h′), with u_n = ûχ_{q₁q₂}.

**Only the top stage needs v.** The inductive construction of stage n uses act_{n−1}, u_{n−1} and Hact_{n−1}. Hact_{n−1} exists by the left square of (4.3) in degree n−1. The maps v_n and the right square are used only in §4.2, at n = d. So steps 4 and 5 can be skipped for n < d.

**Step 4 (q₃).** A map M(u_d) → H_d restricting to χ_{q₃} on H_d is a tuple of classes c_i ∈ H^i(M(u_d); π_i) with u_d*c_i = q₃·pr_i, where pr_i ∈ H^i(H_d; π_i) is the i-th fundamental class. Here χ_q*pr_i = q·pr_i because χ_q is the product of the multiplication maps of the factors. By the exact sequence of the pair (M(u_d), H_d), the class q₃·pr_i extends iff its image in H^{i+1}(M(u_d), H_d; π_i) vanishes. That group is finite, because u_d is a rational equivalence and the coefficients are finitely generated. So q₃, a multiple of all its exponents, works. Then v_d u_d ≃ χ_{q₃}.

**Step 5 (q₄).** The maps v_d∘act_d and add∘(χ_{q₃}, v_d) from H_d × Y_d to H_d agree strictly on o × Y_d, so their difference is a tuple D ∈ ⊕_i H^i(H_d × Y_d, o × Y_d; π_i). It is rationally zero: rationally act_d(h,y) = u_d(h + u_d^{−1}y) and v_d = χ_{q₃}u_d^{−1}, so both maps are rationally χ_{q₃}h + χ_{q₃}u_d^{−1}y, and relative rational cohomology injects into absolute. Hence D is torsion and q₄D = 0. Replace v_d by χ_{q₄}v_d. Then χ_{q₄}∘(add∘(χ_{q₃}, v_d)) = add∘(χ_{q₃q₄}, χ_{q₄}v_d), and the difference becomes q₄D = 0 relative to o × Y_d. So (4.3) commutes up to homotopy relative to o × Y_d, with r_d = q₃q₄ and v_d u_d ≃ χ_{r_d}. ∎

## 4. Proof of Corollary 3

By Theorem 1's bound, σ(M,k) ≤ M^{log₂ k} for k ≥ 2. Each of q₀, q₁, q₂ is a product of two values of σ at arguments dividing E with k ≤ n+1 ≤ d+1. So q₀q₁q₂ ≤ E^{6 log₂(d+1)}. The multiplier of u_d on π_i is the product of q₀q₁q₂ over the stages after i, which is at most E^{6(d−1)log₂(d+1)}. Also r_d = q₃q₄ ≤ E².

N₀ and q₄ involve only the torsion of H*(H_n; Z), of H*(Y_d; Z) in degrees ≤ d, and of π_{≤d}(Y). Here H^{≤d}(Y_d) = H^{≤d}(Y), because Y → Y_d is (d+1)-connected. For N₂, the Künneth formula for H_n² × Y_n relative to o × Y_n involves H^j(Y_n) only for j ≤ n − 1 = H^j(Y). This gives the dependence stated in the README. ∎

## 5. Proof of Proposition 4

In Manin §4.2 the pushed-forward action of G = [X/A, H_d] on [X, H_d]^{v_d f} is α·ψ = r_dα + ψ. The set [X,H_d]^{v_d f} is a G-torsor under ordinary addition, so its orbits are the cosets ψ₀ + a + r_dG with a ∈ G/r_dG. In the LaTeX source of arXiv v3 (§6.3) the set is S = {ψ_N = ψ₀ + v_d u_d φ_N}, with φ_N a map representing a_N. Since v_d u_d ≃ χ_{r_d}, we get ψ_N = ψ₀ + r_d a_N, which lies in the orbit of ψ₀ for every N.

Example. Take X = S², A = ∅, Y = S² ∪_{3η} e⁴ and d = 4; Y is rationally CP² and π₃(Y) = Z/3. G = H²(S²; π₂) = Z. Let Q be the degree of u₄ on π₂ and R that of v₄, so QR = r₄. The k-invariant k₃ = ±ι² ∈ H⁴(K(Z,2); Z/3) forces 3 | Q at stage 3. On π₂, the action is α·e = Qα + e, since act_*(h, y) = act_*(h, 0) + act_*(0, y) = u_*h + y. So [S², Y] = Z has exactly Q orbits. The printed S consists of ψ_N = r₄a_N, whose unique preimages e = Qa_N all lie in the orbit of 0. With S = {ψ₀ + φ_N}, the preimages run over all residues, as intended. ∎

## 6. Proof of Proposition 5

If (4.3) commutes only up to an absolute homotopy K, then K restricted to o × Y_d is a loop of self-maps of Y_d → H_d based at v_d. For e extending f, the rel-A comparison of v_d(α·e) with r_dα + v_d e is then off by the image of that loop on A. This is an element of the image of δ: ⊕ H^{i−1}(A; π_i) → ⊕ H^i(X, A; π_i), which need not vanish. Section 3, steps 3 and 5, makes both homotopies stationary on the relevant subspace. ∎
