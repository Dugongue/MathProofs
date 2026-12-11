# Proofs

Status: informal, not independently audited.

## 0. Conventions and inputs

- B_n is the braid group, identified with Mod(D, P), the mapping class group of a closed disc D relative to ∂D, with a set P of n marked points in the interior (Artin's classical identification). Δ² = T_∂ is the full twist (Dehn twist about a curve parallel to ∂D); it is central, and its image under the abelianisation ab: B_n → ℤ (ab(σ_i) = 1) is n(n−1) ≠ 0, so it has infinite order.
- K = {n : φ_n(n) halts}, the halting set; it is c.e.-complete.
- "Free generation" of a tuple (g_1, …, g_m) in a group Ω means: the evaluation map ev: F_m → Ω, y_i ↦ g_i, is injective.
- Graph conventions for right-angled Artin groups (RAAGs) as in the cited papers: A(Γ) has a generator per vertex, adjacent generators commute. C_5 is the pentagon with vertices a, b, c, d, e in cyclic order.

Inputs, each opened and read in the source:

- **[Kaz 1.2]** I. Kazachkov, arXiv:2611.37215, Theorem 1.2(2): if S is a connected orientable surface of finite type with σ(S) = 3g − 3 + p ≥ 2, then A(C_5) ≤ Mod(S). The proof (§8) sends the five generators to powers of Dehn twists about five curves whose disjointness graph is C_5 (an induced pentagon in the curve graph, Katayama–Kuno Lemma 3.27, then Koberda).
- **[Kaz 1.5]** Kazachkov, Theorem 1.5: there is a fixed finitely generated free subgroup H ≤ G = A(C_5) such that no algorithm decides membership of b^{−n} e b^{n} in H. In the form reproved in Yang–Zhang, Proposition 3.2 (arXiv:2612.10525): there are explicit free generators h_1, …, h_s of H (s = 2r + 2, r the number of rules of a fixed universal two-counter machine) and computable words x_n ∈ G with x_n ∈ H ⇔ n ∈ K.
- **[YZ 3.3]** Yang–Zhang, Lemma 3.3: if H ≤ G is free on h_1, …, h_s and B = ⟨t, u | [t, u]⟩ ≅ ℤ², then in G * B the tuple (h_1, …, h_s, t, x u x^{−1}) is a free basis of the group it generates if x ∉ H, and generates H * B if x ∈ H. (The proof there is complete and purely group-theoretic: free-product normal form.)
- **[YZ 3.6]** Yang–Zhang, Lemma 3.6: if Δ is torsion-free and contains ℤ², every subdirect product S ≤ Δ^k (1 ≤ k < ∞) contains ℤ². (Proof recalled in §4.)
- **[KK 2]** S. Kim and T. Koberda, *Embedability between right-angled Artin groups*, arXiv:1105.5056v3, Theorem 2: for finite graphs Λ, Γ, if Λ is an induced subgraph of the extension graph Γ^e then A(Λ) ≤ A(Γ). Here Γ^e has as vertices the conjugates in A(Γ) of the vertex generators, two of them adjacent iff they commute.
- **[KK 25(5)]** Kim–Koberda, Lemma 25(5): if Γ is connected then Γ^e is connected, and it has infinite diameter unless Γ is a single vertex or a nontrivial join.

Classical facts used without a theorem number: Artin's identification B_n ≅ Mod(D_n); the Alexander lemma (a mapping class of a disc rel boundary supported in a disc without marked points is trivial); the inclusion of a sub-disc D′ ⊂ D containing all marked points induces an isomorphism Mod(D′, P) → Mod(D, P) carrying T_{∂D′} to T_{∂D}; Kurosh's subgroup theorem; multiplicativity of the rational Euler characteristic; Stallings folding (deciding whether a tuple in a free group is a free basis of the subgroup it generates); solvable word problem in B_n.

## 1. The pentagon group inside B_4

**Lemma 1.1.** There are braids β_a, …, β_e ∈ PB_4 such that v ↦ β_v defines an injective homomorphism φ: A(C_5) → B_4. Its image Γ satisfies Γ ∩ ⟨Δ²⟩ = 1.

*Proof.* Apply [Kaz 1.2] to S = S_{0,5}, the sphere with marked points p_1, …, p_5 (σ = 2). It gives curves γ_v (v ∈ {a, …, e}) and N ≥ 1 such that ι: v ↦ T_{γ_v}^N is injective on A(C_5). Realise the five curves simultaneously in pairwise minimal position (for instance as geodesics of a complete hyperbolic metric on S² ∖ {p_i}); then curves whose classes are disjoint are disjoint, and all five avoid a closed disc U around p_5. Put D = S² ∖ int U, a closed disc containing p_1, …, p_4, so Mod(D, {p_1, …, p_4}) ≅ B_4.

In Mod(D) let β_v = T_{γ_v}^N. If v, w are adjacent in C_5, then γ_v ∩ γ_w = ∅ in D, so β_v and β_w have disjoint supports and commute. Hence φ: v ↦ β_v is a homomorphism A(C_5) → B_4. Let cap: Mod(D) → Mod(S_{0,5}) be extension by the identity over U; it is a homomorphism and cap(T_γ) = T_γ for every curve γ ⊂ D. So cap ∘ φ = ι is injective, hence φ is injective. Finally cap(T_∂) = 1 because ∂D bounds the once-marked disc U; so if φ(g) ∈ ⟨Δ²⟩ then ι(g) = cap φ(g) = 1 and g = 1. Twists fix every marked point, so Γ ≤ PB_4. ∎

(Independently, Gray and Nyberg-Brodda, arXiv:2409.11335, record that B_4 contains A(C_5), following the proof of Almeida–Lima, Lemma 4.2; we did not open the Almeida–Lima paper and use the proof above.)

**Lemma 1.2.** A(C_5 ⊔ {v}) ≤ A(C_5), where v is an isolated vertex.

*Proof.* C_5 is connected, is not a single vertex, and is not a join (its complement is again a 5-cycle, which is connected). By [KK 25(5)], C_5^e is connected of infinite diameter. The five vertex generators a, …, e are vertices of C_5^e; two of them commute iff they are adjacent in C_5 (generators x ≠ y of a RAAG commute only if adjacent: if they are not adjacent they generate the free group of the induced two-vertex subgraph). So they span an induced pentagon, of diameter 2. Choose a vertex x of C_5^e with dist(x, a) ≥ 4. For each base vertex y, dist(x, y) ≥ dist(x, a) − dist(a, y) ≥ 2, so x is distinct from and non-adjacent to all five. Thus C_5 ⊔ {x} is an induced subgraph of C_5^e, and [KK 2] gives A(C_5 ⊔ {v}) ≤ A(C_5). ∎

**Lemma 1.3.** G * ℤ² ≤ A(C_5) for G = A(C_5), and hence G * ℤ² ≤ Γ ≤ PB_4.

*Proof.* A(C_5 ⊔ {v}) = G * ⟨v⟩. In it put t = v a v^{−1}, u = v b v^{−1} (a, b adjacent, so ⟨a, b⟩ ≅ ℤ²). An alternating product of nontrivial elements of G and of v⟨a, b⟩v^{−1} is reduced in the free product G * ⟨v⟩, because each nontrivial element of G separates a v^{−1} from the following v. So ⟨G, t, u⟩ = G * ⟨t, u⟩ ≅ G * ℤ² (this is the first paragraph of Yang–Zhang, Lemma 3.4). Combine with Lemma 1.2 and Lemma 1.1. ∎

All embeddings above are given by finitely many fixed words, so every element of G * ℤ² can be computed as a braid word from its word in the generators.

## 2. Theorem A: subgroup membership in B_4

**Theorem A.** There is a fixed finitely generated free subgroup H_4 ≤ PB_4 ≤ B_4 and a computable sequence of braids β_n such that β_n ∈ H_4 ⇔ n ∈ K. Hence the subgroup membership problem of B_4 (and of PB_4, and of B_n for every n ≥ 4) is undecidable.

*Proof.* Let H ≤ G = A(C_5) and x_n be as in [Kaz 1.5]. Put H_4 = φ(H), β_n = φ(x_n). Since φ is injective, β_n ∈ H_4 ⇔ x_n ∈ H ⇔ n ∈ K. For n ≥ 4, B_4 ≤ B_n by adding n − 4 straight strands; this is injective because forgetting those strands is a homomorphism on the braids that fix them, left inverse to the inclusion. ∎

## 3. Theorem B: free generation of finite tuples

**Theorem B.** (1) For n ≤ 3 there is an algorithm deciding, for a finite tuple of braids in B_n, whether it freely generates.
(2) For n ≥ 4 there are m = 2r + 4, fixed braids g_1, …, g_{m−1} ∈ PB_4 and a fixed braid u′, and a computable sequence of braids y_n, such that with g_m(n) = y_n u′ y_n^{−1}:
- n ∉ K ⇒ (g_1, …, g_{m−1}, g_m(n)) freely generates a free group of rank m;
- n ∈ K ⇒ ⟨g_1, …, g_m(n)⟩ ≅ F_{m−2} * ℤ², which is torsion-free, not free, and contains ℤ².
Hence the set of tuples of braids in B_n (n ≥ 4) that freely generate is co-c.e.-complete, and the set of tuples whose group is abstractly free is co-c.e.-hard.

*Proof of (2).* Inside G * ℤ² ≤ PB_4 (Lemma 1.3) apply [YZ 3.3] with the basis h_1, …, h_s of H and x = x_n: the tuple (h_1, …, h_s, t, x_n u x_n^{−1}) has the two stated behaviours (when x_n ∈ H the group is H * ℤ² ≅ F_{s} * ℤ²; s = m − 2). Transport by the embedding; y_n is the image of x_n and u′ the image of u. The map n ↦ tuple is computable. The complement of free generation is c.e.: enumerate nonempty reduced words and test them with the word-problem algorithm of B_n. Every abelian subgroup of a free group is cyclic, so in the case n ∈ K the group is not free. For n ≥ 4 use B_4 ≤ B_n. ∎

*Proof of (1).* B_1 = 1 and B_2 ≅ ℤ: a tuple in ℤ freely generates iff it is empty or a single nonzero element. Let n = 3.

*Step 1 (a free-by-cyclic subgroup of index 6).* Write x = σ_1σ_2σ_1, y = σ_1σ_2; then B_3 = ⟨x, y | x² = y³⟩ and x² = Δ² is central, ab(x²) = 6. Let Λ = {g : ab(g) ≡ 0 mod 6}, a normal subgroup of index 6. For g ∈ Λ, g·x^{−ab(g)/3} has ab = 0, so lies in the commutator subgroup B_3′ (the abelianisation of ⟨x, y | 2x = 3y⟩ is ℤ, so ab is the abelianisation map). Since x² is central and ab(x^{2t}) = 6t, Λ = B_3′ × ⟨x²⟩. The quotient B_3/⟨x²⟩ = ⟨x, y | x², y³⟩ ≅ ℤ/2 * ℤ/3, and B_3′ maps injectively into it (B_3′ ∩ ⟨x²⟩ = 1) onto the kernel of the induced map to ℤ/6, which is injective on both free factors. That kernel has index 6 and is torsion-free (a torsion element of a free product is conjugate into a factor), hence free by Kurosh, with Euler characteristic 6·(1/2 + 1/3 − 1) = −1, so of rank 2. Thus Λ ≅ F_2 × ℤ, with an explicit free basis of B_3′ obtained by Reidemeister–Schreier in ℤ/2 * ℤ/3, and the coordinates of any g ∈ Λ are computable.

*Step 2 (free generation in F × ℤ).* Let F be free and (f_i, n_i) ∈ F × ℤ, i ≤ m. If m ≥ 2: the tuple freely generates iff (f_1, …, f_m) freely generates in F. Indeed, if the f_i freely generate, the projection to F is injective on the image. Conversely, if N = ker(F_m → F) ≠ 1, pick w ∈ N ∖ {1} and v ∈ F_m not commuting with w (centralisers in F_m are cyclic and F_m is not, as m ≥ 2). Then [w, v] ∈ N is nontrivial and has image 0 in ℤ, so it lies in the kernel of F_m → F × ℤ. For m = 1 the tuple freely generates iff the element is nontrivial; m = 0 always. Whether (f_i) freely generates in F is decidable by Stallings folding.

*Step 3 (passing to finite index).* Given g_1, …, g_m ∈ B_3, let q: B_3 → ℤ/6 be ab mod 6 and F′ = ker(q ∘ ev) ⊴ F_m, of index d ≤ 6, with a Schreier basis computable from the finite permutation action. Claim: ev is injective iff ev|F′ is. If k ∈ ker ev is nontrivial, then k^d ∈ F′ (F_m/F′ has order d), k^d ≠ 1 (F_m is torsion-free), and k^d ∈ ker ev. Now ev|F′ is injective iff the images of the Schreier basis freely generate in Λ ≅ F_2 × ℤ, which Step 2 decides (if m ≥ 2 then F′ has rank d(m − 1) + 1 ≥ 2). ∎

**Corollaries of the proof of (2).** The tuple lives in any group containing G * ℤ². Hence free generation of tuples is co-c.e.-complete in:
- Mod(S) for every connected orientable finite-type S with σ(S) ≥ 2, by [Kaz 1.2] and Lemmas 1.2–1.3 (word problem solvable in Mod(S));
- Aut(F_n) for n ≥ 4, through Artin's faithful representation B_n → Aut(F_n) (classical; not re-derived here);
- SL_10(ℤ): A(C_5) ≤ SL_10(ℤ) by the construction in the proof of Yang–Zhang Lemma 3.4 applied to C_5 instead of C_5 ⊔ {v} (each vertex doubled to an infinite dihedral group; the canonical representation of the resulting right-angled Coxeter group on 10 involutions is faithful and integral, and each Artin generator, a product of two reflections, has determinant 1). With Lemmas 1.2–1.3 this puts the tuple in SL_10(ℤ), one step below the SL_12(ℤ) of Yang–Zhang.

For Mod(S) with σ(S) ≤ 1 the group is virtually free ([Kaz 1.2](1)), and the argument of Step 3 with a free normal subgroup of finite index and Stallings folding decides free generation, once such a subgroup is written down explicitly; for SL_2(ℤ) ≅ Mod(S_{1,0}) ≅ Mod(S_{1,1}) one can take Γ(3). We have not written out the case S_{0,4}. So the Mod(S) dichotomy is: undecidable for σ(S) ≥ 2 (proved), decidable for σ(S) ≤ 1 (sketched, classical ingredients).

## 4. Theorem C: two braids

### 4.1 An abstract two-generator lemma

Let Γ be a group and k ≥ 1. Let W = W_k(Γ) = Γ^k ⋊ ⟨ρ⟩, where ρ has infinite order and acts by the cyclic shift, ρ g ρ^{−1} = σ(g) with σ(g)_j = g_{j−1} (indices mod k). Since σ^k = id, ρ^k is central in W, and W_0 := Γ^k × ⟨ρ^k⟩ is the kernel of W → ℤ/k, ρ ↦ 1. Let π_j: W_0 → Γ be the j-th coordinate (a homomorphism, killing ρ^k).

**Lemma 4.1.** Let (c, b_0, …, b_{k−1}) be a tuple in Γ generating Δ ≤ Γ, and put
P = (c, 1, …, 1)·ρ, Q = (b_0, …, b_{k−1}) in W.
(i) If (c, b_0, …, b_{k−1}) freely generates, then (P, Q) freely generates a free group of rank 2.
(ii) If Δ is torsion-free and contains ℤ², then ⟨P, Q⟩ contains ℤ².

*Proof.* Let F = F(p, q), ev: p ↦ P, q ↦ Q, and N = ker(F → ℤ/k), p ↦ 1, q ↦ 0. N ⊴ F has the free basis p^k, p^{−j} q p^j (0 ≤ j < k) (Schreier basis for the covering of the rose with a p-cycle of length k and a q-loop at each vertex; Yang–Zhang (3.2)). The composite F → W → ℤ/k equals F → ℤ/k, so ker ev ⊆ N and ev(N) ⊆ W_0.

Coordinates. Put c̄ = (c, 1, …, 1). Then P^j = X_j ρ^j with X_j = c̄·σ(c̄)⋯σ^{j−1}(c̄), which has c in coordinates 0, …, j − 1 and 1 elsewhere (1 ≤ j ≤ k). Hence P^k = (c, …, c)·ρ^k and π_0(P^k) = c. Also P^{−j} Q P^{j} = ρ^{−j} X_j^{−1} Q X_j ρ^{j} = σ^{−j}(X_j^{−1} Q X_j), whose coordinate 0 is the coordinate j of X_j^{−1} Q X_j, namely b_j (for j < k, X_j is trivial in coordinate j). So π_0 ∘ ev sends the basis of N bijectively to (c, b_0, …, b_{k−1}).

(i) The homomorphism π_0 ∘ ev|_N maps a free basis of N to a free basis of Δ, so it is injective; hence ev|_N is injective, and ker ev ⊆ N gives ker ev = 1.

(ii) Let S = ev(N) ≤ W_0. First π_0(S) = Δ. For 1 ≤ i < k put t = k − i. Since ρ^k is central, π_i(S) = π_0(ρ^{−i} S ρ^{i}) = π_0(ρ^{t} S ρ^{−t}). From P^t = X_t ρ^t and P^t S P^{−t} = S (as N ⊴ F) we get ρ^t S ρ^{−t} = X_t^{−1} S X_t, and π_0(X_t^{−1} S X_t) = c^{−1} Δ c = Δ, because X_t has c in coordinate 0 and c ∈ Δ. So the projection pr: W_0 → Γ^k (forgetting ρ^k) maps S onto a subdirect product S′ ≤ Δ^k.

By [YZ 3.6] S′ contains commuting s_1, s_2 generating ℤ². (Recall the proof: choose a minimal set I of coordinates on which S′ projects injectively; if |I| = 1 then S′ ≅ Δ ⊇ ℤ²; otherwise for distinct i, j ∈ I there are nontrivial s_i, s_j ∈ S′ supported in coordinates i and j alone; they commute, and torsion-freeness gives independence.) Lift them to ŝ_1, ŝ_2 ∈ S. In W_0 = Γ^k × ⟨ρ^k⟩ two elements commute iff their Γ^k-components do, so ŝ_1, ŝ_2 commute; and ŝ_1^a ŝ_2^b = 1 implies s_1^a s_2^b = 1, so a = b = 0. Thus ℤ² ≤ S ≤ ⟨P, Q⟩. ∎

### 4.2 Cabling realises W_k(Γ) in B_{4k}

**Lemma 4.2.** Let Γ ≤ B_4 with Γ ∩ ⟨Δ²⟩ = 1 and k ≥ 2. Then W_k(Γ) embeds in B_{4k}, with ρ sent to a braid that cyclically permutes k round sub-discs and Γ^k sent to braids inside the sub-discs.

*Proof.* Let D be the unit disc and R the rotation by 2π/k. Choose a closed disc D_0 ⊂ {|z| < 1 − ε} such that the discs D_j = R^j(D_0) are pairwise disjoint, four marked points P_0 ⊂ int D_0, P_j = R^j(P_0), P = ⋃ P_j; so Mod(D, P) = B_{4k}. Let ρ be the homeomorphism equal to R on {|z| ≤ 1 − ε} and, on the collar 1 − ε ≤ |z| ≤ 1, the rotation by angle (2π/k)(1 − |z|)/ε; it fixes ∂D and maps P_j to P_{j+1}. Then ρ^k is the identity on {|z| ≤ 1 − ε} and the full twist on the collar: ρ^k = T_∂, central in Mod(D, P).

Identify Γ ≤ B_4 with a subgroup of Mod(D_0, P_0) and let ι_0: Mod(D_0, P_0) → Mod(D, P) be extension by the identity. Put g^{(j)} = ρ^j ι_0(g) ρ^{−j}; it is supported in D_j. Elements supported in different D_j commute, and ρ^k is central, so ρ g^{(k−1)} ρ^{−1} = ρ^k g^{(0)} ρ^{−k} = g^{(0)}. Therefore Θ(g_0, …, g_{k−1}) = ∏_j g_j^{(j)}, Θ(ρ) = ρ defines a homomorphism Θ: W_k(Γ) → Mod(D, P) (the defining relation ρ g ρ^{−1} = σ(g) holds).

Injectivity. Suppose Θ(g ρ^m) = 1 with g ∈ Γ^k. Θ(g) preserves each P_j and ρ maps P_j to P_{j+1}, so the permutation of marked points forces k | m; write m = kl, so Θ(g) = T_∂^{−l}. For each j, the braids preserving P_j form a subgroup on which forgetting P ∖ P_j is a homomorphism F_j to Mod(D, P_j). For i ≠ j, F_j(g_i^{(i)}) is supported in D_i, which contains no point of P_j, so it is trivial (Alexander lemma). Hence F_j(Θ(g)) = F_j(g_j^{(j)}), while F_j(T_∂) = T_∂. Under the isomorphism Mod(D_j, P_j) ≅ Mod(D, P_j) induced by inclusion (T_{∂D_j} ↦ T_{∂D}) and the identification Mod(D_j, P_j) ≅ B_4 by R^j, this says g_j = Δ^{−2l} in B_4. Since Γ ∩ ⟨Δ²⟩ = 1 and Δ² has infinite order, l = 0 and g_j = 1 for every j. ∎

### 4.3 The theorem

**Theorem C.** Let k = m − 1 = 2r + 3 and n_0 = 4k. There are fixed braids P, Q_* ∈ B_{n_0} and a computable sequence S_n ∈ B_{n_0} such that, with Q_n = S_n Q_* S_n^{−1}:
- n ∉ K ⇒ (P, Q_n) freely generates a free group of rank 2;
- n ∈ K ⇒ ⟨P, Q_n⟩ contains ℤ².
Hence, for every N ≥ n_0, the set {Q ∈ B_N : (P, Q) freely generates} is co-c.e.-complete and the set {Q : ⟨P, Q⟩ is abstractly free} is co-c.e.-hard.

*Proof.* Take Γ = φ(A(C_5)) ≤ B_4, so Γ ∩ ⟨Δ²⟩ = 1 (Lemma 1.1) and Γ is torsion-free. Write the tuple of Theorem B(2) as (C, B_0, …, B_{k−1}) with only B_{k−1} = y_n u′ y_n^{−1} depending on n. Put P = Θ((C, 1, …, 1)ρ), Q_n = Θ(B_0, …, B_{k−1}), Q_* = Θ(B_0, …, B_{k−2}, u′), S_n = Θ(1, …, 1, y_n). By Lemma 4.2, ⟨P, Q_n⟩ ≅ the corresponding subgroup of W_k(Γ). If n ∉ K the tuple freely generates, and Lemma 4.1(i) applies. If n ∈ K, Δ = ⟨C, B_j⟩ ≅ F_{m−2} * ℤ² is torsion-free and contains ℤ², and Lemma 4.1(ii) applies. The complement of marked free generation is c.e. (word problem). For N ≥ n_0 use B_{n_0} ≤ B_N. ∎

**Corollary C′.** The same holds for pairs in Aut(F_N), N ≥ n_0, through Artin's faithful representation (classical), and for pairs in SL_{10k}(ℤ) by the Yang–Zhang block construction applied to A(C_5) ≤ SL_10(ℤ) (dimension 10(2r + 3) instead of 12(2r + 3)). For Mod(S_{0,N+1}), N ≥ n_0, it holds through the capping map B_N → Mod(S_{0,N+1}), granted the classical fact that its kernel is ⟨Δ²⟩: in the free case ⟨P, Q_n⟩ ∩ ⟨Δ²⟩ is central in F_2, hence trivial; in the other case the two lifts ŝ_1, ŝ_2 of Lemma 4.1 remain independent modulo ρ^k = Δ².

## 5. What is not proved

- Pairs in B_n for 4 ≤ n < n_0. In B_4 the method cannot work: Γ^k with k ≥ 2 contains ℤ^{2k}, while every abelian subgroup of B_4 has rank at most 3.
- Abstract freeness: we prove co-c.e.-hardness, not membership in co-c.e., for braids (the Yang–Zhang upper bound uses a matrix algorithm on commuting pairs).
- The identity problem and the group problem in B_4 (Gray–Nyberg-Brodda) and semigroup freeness in B_4 (Ko–Potapov) remain open; the free subgroup H_4 gives no handle on them.
- SL_3(ℤ), SL_n(ℤ) for 4 ≤ n ≤ 9: open for free generation. SL_3(ℤ) contains neither F_2 × ℤ nor A(C_5) (F_2 × ℤ ≤ A(C_5) via a and the free group ⟨b, e⟩), so this route stops there.
