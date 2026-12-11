# The spectrum of p-Jordan exponents: full proofs

Status: written proof, not independently audited.

## 0. Definitions and conventions

Fix a prime p. For a finite group G let |G|_p be the order of a Sylow p-subgroup and

  κ_p(G) = min { [G : B] : B ⊴ G, B abelian, p ∤ |B| }.

(The trivial subgroup qualifies, so κ_p(G) ≤ |G|.) For a group Γ, a real number e is *admissible* if there is J ≥ 1 with κ_p(G) ≤ J |G|_p^e for every finite subgroup G ≤ Γ. The set A(Γ) of admissible exponents is upward closed. Γ is *p-Jordan* if A(Γ) ≠ ∅, and its p-Jordan exponent is e(Γ) = inf A(Γ) ∈ {−∞} ∪ ℝ. The exponent is *attained* if e(Γ) ∈ A(Γ). This is Kourovka Problem 21.121 (C. Shramov). Define the spectrum

  E_p = { e(Γ) : Γ a p-Jordan group }.

If one prefers to restrict exponents to e ≥ 0, replace −∞ by 0 below; nothing else changes.

Basic facts used throughout.

(F1) κ_p(G) ≥ |G|_p, since an admissible B has order prime to p.
(F2) κ_p and |·|_p are invariant under isomorphism, in particular under conjugation in Γ.
(F3) If G = G_1 × G_2 then κ_p(G) ≤ κ_p(G_1) κ_p(G_2) (take B_1 × B_2).
(F4) Every finite subgroup of a free product of groups is conjugate into a free factor; every finite subgroup of an HNN extension or of an amalgamated free product is conjugate into a vertex group. (A finite group acting on a tree without inversions fixes a vertex: Serre, *Trees*, I.4.3, Example 6.3.1.) Every finite subgroup of a restricted direct product lies in a finite subproduct.

Consequently, if every finite subgroup of Γ is conjugate to a finite subgroup of Γ' and conversely, then A(Γ) = A(Γ').

## 1. The lower gap

**Theorem A.** Let Γ be p-Jordan.
(i) If the finite p-subgroups of Γ have bounded order, then A(Γ) = ℝ, so e(Γ) = −∞ (attained by every real).
(ii) Otherwise A(Γ) ⊆ [1, ∞), so e(Γ) ≥ 1.
(iii) (Named input, see below.) e(Γ) ≤ 3. Hence E_p ⊆ {−∞} ∪ [1, 3].

*Proof.* (i) Suppose |G|_p ≤ p^b for every finite G ≤ Γ and e_0 ∈ A(Γ) with constant J_0. For any real e, J_0 |G|_p^{e_0} = J_0 |G|_p^{e_0 − e} |G|_p^{e} ≤ J_0 p^{b|e_0 − e|} |G|_p^{e}. (ii) If e < 1 and J is given, pick a finite p-subgroup P with |P|^{1−e} > J; then κ_p(P) = |P| > J |P|^e by (F1). (iii) is Corollary 2 of the collection entry shramov-kourovka-21-121b-p-jordan (written proof, CFSG; no Lean). ∎

## 2. Every exponent in [1, 2]

### 2.1 Cyclotomic input

For c ≥ 3 let Φ_c be the c-th cyclotomic polynomial and let n_c be the largest divisor of Φ_c(p) coprime to c.

**Lemma 2.1.** (a) Every prime ℓ dividing n_c has multiplicative order ord_ℓ(p) = c.
(b) n_c ≥ Φ_c(p)/c.
(c) |log_p Φ_c(p) − φ(c)| < 2. Hence φ(c) − 2 − log_p c < log_p n_c < φ(c) + 2.

*Proof.* (a) and (b) are the classical facts: if ℓ | Φ_c(p) then either ord_ℓ(p) = c, or ℓ | c; and for c ≥ 3 the part of Φ_c(p) supported on primes dividing c is 1 or a single prime ℓ (the largest prime factor of c), which is ≤ c. (See e.g. M. Roitman, *On Zsigmondy primes*, Proc. AMS 125 (1997), Lemma 1, or H. Lüneburg, *Ein einfacher Beweis für den Satz von Zsigmondy*, 1981.) For (c), Möbius inversion gives Φ_c(x) = ∏_{d|c} (x^d − 1)^{μ(c/d)}, so

  log_p Φ_c(p) = Σ_{d|c} μ(c/d) (d + log_p(1 − p^{−d})) = φ(c) + Σ_{d|c} μ(c/d) log_p(1 − p^{−d}).

The error is at most Σ_{d≥1} −log_p(1 − p^{−d}) ≤ Σ_{d≥1} −log_2(1 − 2^{−d}) = −log_2 ∏_{d≥1}(1 − 2^{−d}) = −log_2(0.2887…) < 1.8. The second sentence combines this with (b) and n_c ≤ Φ_c(p). ∎

### 2.2 The building blocks

Let V_c = (F_{p^c}, +) and let C_c = μ_{n_c} ≤ F_{p^c}^× (which exists since n_c | Φ_c(p) | p^c − 1). Put

  H_c = V_c ⋊ C_c,  with C_c acting by multiplication.

**Lemma 2.2.** (a) Every 1 ≠ x ∈ C_c generates F_{p^c} as a field; hence x has no nonzero fixed vector, and the only F_p-subspaces of V_c invariant under x are 0 and V_c.
(b) For every subgroup K ≤ H_c one of the following holds, up to conjugacy in H_c:
 - K is a p-group, and κ_p(K) = |K| = |K|_p;
 - K is a cyclic p'-group, and κ_p(K) = 1;
 - K = V_c ⋊ μ_d with 1 < d | n_c, and κ_p(K) = |K| = p^c d, |K|_p = p^c.
In particular κ_p(K) ≤ p^c n_c and, for every e ≥ 1, κ_p(K)/|K|_p^e ≤ max(1, p^{c(1−e)} n_c), with equality for K = H_c.

*Proof.* (a) Some power x^k has prime order ℓ | n_c, and F_p(x^k) = F_{p^{ord_ℓ p}} = F_{p^c} by Lemma 2.1(a); so F_p(x) = F_{p^c}. A fixed vector v satisfies (x − 1)v = 0 with x − 1 a unit, so v = 0. An x-invariant F_p-subspace is an F_p[x] = F_{p^c}-subspace of the one-dimensional space V_c.

(b) W := K ∩ V_c is normal in K and K/W embeds in C_c, a p'-group, so W is the Sylow p-subgroup of K. By Schur–Zassenhaus K = W ⋊ C_1 with C_1 a p'-group. Since V_c C_1 = V_c (V_c C_1 ∩ C_c) (Dedekind), C_1 and V_c C_1 ∩ C_c are complements to the normal Hall subgroup V_c in V_c C_1, hence conjugate (Schur–Zassenhaus); conjugating by an element of V_c (which normalizes V_c, so preserves W's description), we may assume C_1 = μ_d ≤ C_c. If d = 1, K = W is a p-group and κ_p(K) = |K| by (F1). If d > 1, W is μ_d-invariant, so W ∈ {0, V_c} by (a). If W = 0, K = μ_d is cyclic, κ_p = 1. If W = V_c, let B ⊴ K be an abelian p'-subgroup. Then B ∩ V_c = 1 and [B, V_c] ≤ B ∩ V_c = 1, so B ≤ C_K(V_c). An element v·x (v ∈ V_c, 1 ≠ x ∈ μ_d) acts on V_c by multiplication by x ≠ 1, so C_K(V_c) = V_c, and B ≤ V_c ∩ B = 1. Thus κ_p(K) = |K| = p^c d. The final sentence follows since d ≤ n_c and, for e ≥ 1, |K|_p^{1−e} ≤ 1. ∎

### 2.3 The groups Γ_S

For an infinite set S of integers ≥ 3, let Γ_S = ∗_{c∈S} H_c (free product).

**Proposition 2.3.** e(Γ_S) = 1 + L where L = limsup_{c∈S, c→∞} φ(c)/c ∈ [0, 1]. Moreover e(Γ_S) is attained if and only if sup_{c∈S} (log_p n_c − L c) < ∞; in particular
 (a) it is attained if φ(c) ≤ L c for all c ∈ S;
 (b) it is not attained if φ(c) − L c − log_p c → ∞ along S.

*Proof.* By (F4) the finite subgroups of Γ_S are, up to conjugacy, the subgroups of the H_c. The V_c are p-subgroups of unbounded order, so A(Γ_S) ⊆ [1, ∞) by Theorem A(ii). For e ≥ 1, Lemma 2.2(b) gives: e ∈ A(Γ_S) iff sup_{c∈S} p^{c(1−e)} n_c < ∞, i.e. iff sup_{c∈S} (log_p n_c − (e − 1)c) < ∞. By Lemma 2.1(c),

  φ(c) − (e−1)c − log_p c − 2 < log_p n_c − (e−1)c < φ(c) − (e−1)c + 2.

If e − 1 > L, fix ε with L + ε < e − 1; for all large c ∈ S, φ(c) ≤ (L + ε)c, so the upper expression tends to −∞: e ∈ A. If 1 ≤ e < 1 + L, fix ε with e − 1 < L − ε; along infinitely many c ∈ S, φ(c) ≥ (L − ε)c, and the lower expression is at least (L − ε − (e − 1))c − log_p c − 2 → ∞: e ∉ A. So e(Γ_S) = 1 + L. Attainment at e = 1 + L is the displayed criterion with e − 1 = L, and (a), (b) follow from the two-sided bound. Γ_S is p-Jordan since e = 2 is admissible (n_c < p^c). ∎

### 2.4 Choosing S

**Lemma 2.4.** Let 0 < λ < 1, N ≥ 1 and 0 < δ < 1 − λ. There are finite sets of primes, all larger than N, whose products c satisfy (i) λ − δ < φ(c)/c ≤ λ, respectively (ii) λ + δ ≤ φ(c)/c < λ + 2δ.

*Proof.* Let ℓ_1 < ℓ_2 < … be the primes larger than N' = max(N, 2/δ, 2/(1 − λ − δ)). Since Σ 1/ℓ_i = ∞, the products P_k = ∏_{i≤k}(1 − 1/ℓ_i) decrease to 0, and each factor exceeds 1 − δ/2 and also exceeds λ + δ. For a target t ∈ {λ, λ + δ}, let k ≥ 1 be largest with P_k ≥ t (k ≥ 1 because P_1 > λ + δ ≥ t). Then P_{k+1} < t ≤ P_k, so t ≤ P_k < t/(1 − 1/ℓ_{k+1}) ≤ t(1 + 2/ℓ_{k+1}) < t + δ, and t(1 − δ/2) < P_{k+1} < t. For (i) take c = ℓ_1⋯ℓ_{k+1} with t = λ; for (ii) take c = ℓ_1⋯ℓ_k with t = λ + δ. For squarefree c, φ(c)/c = ∏_{ℓ|c}(1 − 1/ℓ). ∎

**Theorem B.** For every prime p and every e ∈ [1, 2] there is a countable p-Jordan group Γ with e(Γ) = e. More precisely:
 (a) for every e ∈ (1, 2] there is such a Γ with the exponent attained;
 (b) for every e ∈ [1, 2) there is such a Γ with the exponent not attained;
 (c) e = 1 is also attained (by an infinite elementary abelian p-group), and in every case Γ can be taken 2-generated.
Hence [1, 2] ⊆ E_p.

*Proof.* Put λ = e − 1 and use Proposition 2.3.
 - e = 2, attained: S = primes ≥ 3. Then φ(c)/c = 1 − 1/c → 1 and φ(c) = c − 1 ≤ c, so (a) of 2.3 applies with L = 1.
 - e = 1, not attained: S = {c_i}, c_i = product of the first i primes (i ≥ 2). Then φ(c_i)/c_i = ∏_{ℓ ≤ p_i}(1 − 1/ℓ) → 0 (Mertens), so L = 0, and φ(c_i) − log_p c_i → ∞ (φ(c_i) ≥ ∏_{j=2}^{i}(p_j − 1) grows faster than log c_i), so 2.3(b) applies.
 - e ∈ (1, 2), attained: by Lemma 2.4(i) with δ = 1/i and N = i, choose c_i > i with λ − 1/i < φ(c_i)/c_i ≤ λ; then L = λ and 2.3(a) applies.
 - e ∈ (1, 2), not attained: by Lemma 2.4(ii) with δ_i = 1/i (for i large) and N = i³, choose c_i > i³ with λ + 1/i ≤ φ(c_i)/c_i < λ + 2/i. Then L = λ and φ(c_i) − λ c_i − log_p c_i ≥ c_i/i − log_2 c_i ≥ i² − 3 log_2 i → ∞ (the function x/i − log_2 x is increasing for x ≥ i³), so 2.3(b) applies.
 - e = 1 attained: Γ = ⊕_ℕ ℤ/p. Every finite subgroup G is a p-group with κ_p(G) = |G| = |G|_p.

2-generation: by the Higman–Neumann–Neumann embedding (Lyndon–Schupp, *Combinatorial Group Theory*, IV.3.1), a countable group G embeds in a 2-generated group G* obtained from G ∗ F as an HNN extension with free associated subgroups, F free of rank 2. By (F4) every finite subgroup of G* is conjugate into G ∗ F and then into G. So A(G*) = A(G), and the exponent and its attainment are unchanged. ∎

*Remark.* Prior to this, non-attainment was known at e = 1 (A. Jayadevan, Zenodo 10.5281/zenodo.22751568, a triangular subgroup of GL_2 over the algebraic closure of F_p) and at e = 1 + log 3/log 8 for p = 2 (M. Kinyon and J. Urban, repository JUrban/kour1, file 21.121a-proof.md). Theorem B gives non-attainment at every e ∈ [1, 2) and attainment at every e ∈ (1, 2], for every p.

## 3. Exotic exponents strictly between 2 and 3 for p = 2

Let 𝒮 be the class of finite simple groups

  SL_2(4) ≅ A_5,  SL_2(2^f) (f an odd prime),  Sz(2^f) (f an odd prime).

For S ∈ 𝒮 put ρ(S) = log|S| / log|S|_2.

**Lemma 3.1.** Each S ∈ 𝒮 satisfies
 (P1) S is nonabelian simple;
 (P2) every proper subgroup of S is solvable, so the perfect subgroups of S are 1 and S;
 (P3) every subgroup of S of odd order is cyclic.
Moreover 2 < ρ(S) < 3, ρ(S) is irrational, ρ(SL_2(2^f)) = 1 + log_{2^f}(4^f − 1) increases to 3, and ρ(Sz(2^f)) = 1 + log_{4^f}((4^f + 1)(2^f − 1)) increases to 5/2.

*Proof.* For SL_2(q), q = 2^f: by Dickson's theorem (Huppert, *Endliche Gruppen I*, II.8.27) every subgroup is contained in a Borel subgroup E_q ⋊ C_{q−1}, a dihedral group D_{2(q±1)}, a subfield subgroup SL_2(2^{f'}) with f' | f, or (only when f is even) A_4 or A_5. For f an odd prime the subfield groups are SL_2(2) ≅ S_3 and S itself, so (P2) holds; for f = 2, S ≅ A_5 and (P2) is direct. Odd-order subgroups of the Borel subgroup are conjugate into the cyclic C_{q−1} (Schur–Zassenhaus), of D_{2(q±1)} lie in the cyclic C_{q±1}, and of A_5 have order 1, 3, 5; so (P3). For Sz(q), q = 2^f with f an odd prime: by Suzuki's theorem (Suzuki, Ann. of Math. 75 (1962); Wilson, *The Finite Simple Groups*, §4.2) every maximal subgroup is the Frobenius group F = Q ⋊ C_{q−1} (|Q| = q²), D_{2(q−1)}, or C_{q±r+1} ⋊ C_4 with r = √(2q) (the subfield subgroups Sz(q_0) need q = q_0^m with q_0 ≥ 8, impossible for f prime). All are solvable, giving (P2), and their odd-order subgroups are cyclic as before, giving (P3). The values: |SL_2(q)| = q(q² − 1), |SL_2(q)|_2 = q; |Sz(q)| = q²(q² + 1)(q − 1), |Sz(q)|_2 = q². Both expressions lie in (2,3), resp. (2, 5/2), and are monotone with the stated limits. A rational value a/b would give |S|^b = |S|_2^a, i.e. |S| a power of 2, which is false. ∎

**Lemma 3.2 (subdirect products).** Let D ≤ S_1 × ⋯ × S_n project onto every S_i, with all S_i nonabelian simple. Then there is a partition of {1,…,n} into blocks I_1, …, I_j and, for each block, a simple group T_k and isomorphisms φ_i : T_k → S_i (i ∈ I_k) such that D = ∏_k Diag_k, Diag_k = {(φ_i(x))_{i∈I_k} : x ∈ T_k}.

*Proof.* Induction on n; n = 1 is clear. Let N = D ∩ S_n (S_n viewed as the last coordinate). N ⊴ D, and N is normal in π_n(D) = S_n, so N ∈ {1, S_n}. If N = S_n then D = π_{<n}(D) × S_n and we apply induction to π_{<n}(D). If N = 1, the projection to the first n − 1 coordinates is injective, so D = {(y, f(y)) : y ∈ D'} with D' = π_{<n}(D) and f : D' → S_n a surjective homomorphism. By induction D' = ∏_k Diag_k. The normal subgroups of a direct product of nonabelian simple groups are subproducts, and D'/ker f is simple, so ker f is the product of all factors but one, Diag_{k_0}, and f restricted to Diag_{k_0} ≅ T_{k_0} is an isomorphism. Adding n to the block I_{k_0} gives the claim. ∎

**Lemma 3.3 (subgroups of products).** Let X = S_1 × ⋯ × S_n with each S_i ∈ 𝒮 (repetitions allowed) and K ≤ X. Let D = K^{(∞)} be the last term of the derived series of K and I = {i : π_i(D) ≠ 1}. Then K = K_0 × D, where K_0 = K ∩ ∏_{i∉I} S_i is solvable, every odd-order subgroup of K_0 is abelian, and D ≅ ∏_k T_k with T_k ∈ 𝒮.

*Proof.* D is perfect, so each π_i(D) is a perfect subgroup of S_i, hence 1 or S_i by (P2). Thus D ≤ X_I := ∏_{i∈I} S_i projects onto each factor there, and Lemma 3.2 gives D = ∏_k Diag_k. 

Claim: N_{X_I}(D) = D. The Diag_k are the minimal normal subgroups of D. An element g ∈ X_I normalizing D permutes them; conjugation is coordinatewise, so it preserves supports, and distinct Diag_k have disjoint supports I_k; hence g normalizes each Diag_k. Fix k and i_0 ∈ I_k. There is a bijection β of T_k with g_i φ_i(x) g_i^{−1} = φ_i(β(x)) for all i ∈ I_k; from i = i_0, β is the conjugation by b := φ_{i_0}^{−1}(g_{i_0}) (an automorphism conjugate to an inner one is inner: φ^{−1} ∘ inn(g) ∘ φ = inn(φ^{−1}(g))). Then for every i ∈ I_k, inn(g_i) = inn(φ_i(b)) on S_i, so g_i = φ_i(b) because Z(S_i) = 1. Hence g|_{I_k} ∈ Diag_k, and g ∈ D.

Now D ⊴ K, and since D ≤ X_I, conjugation of D by k ∈ K equals conjugation by its projection π_I(k) ∈ X_I. So π_I(K) normalizes D and contains D, hence π_I(K) = D by the claim. The kernel of π_I on K is K_0, so |K| = |K_0| |D|. D ∩ K_0 = 1 and [D, K_0] = 1 (disjoint supports), so K_0 × D ≤ K has order |K|: K = K_0 × D. K_0^{(∞)} ≤ K^{(∞)} ∩ K_0 = D ∩ K_0 = 1, so K_0 is solvable. An odd-order subgroup O ≤ K_0 projects to odd-order subgroups of the S_i, which are cyclic by (P3), and O ≤ ∏ π_i(O) is abelian. ∎

**Lemma 3.4 (coprime action).** If an abelian group A of odd order acts faithfully on a nontrivial 2-group P, then |A| < |P|.

*Proof.* By Burnside's theorem a coprime automorphism acting trivially on P/Φ(P) is trivial, so A acts faithfully on V = P/Φ(P) = F_2^d. By Maschke V = ⊕ V_i with V_i irreducible of dimension d_i. By Schur's lemma A/C_A(V_i) embeds in the multiplicative group of the finite field End_A(V_i), of order at most 2^{d_i}; so |A/C_A(V_i)| ≤ 2^{d_i} − 1. Faithfulness gives A ↪ ∏ A/C_A(V_i), so |A| ≤ ∏(2^{d_i} − 1) < 2^d ≤ |P|. ∎

**Lemma 3.5 (the solvable part has exponent at most 2).** Let K_0 be a finite solvable group whose odd-order subgroups are abelian. Then κ_2(K_0) ≤ |K_0|_2^2.

*Proof.* O := O_{2'}(K_0) is a normal abelian subgroup of odd order, so κ_2(K_0) ≤ |Q| with Q = K_0/O. Q is solvable with O_{2'}(Q) = 1 and |Q|_2 = |K_0|_2. If Q = 1 we are done. Otherwise the Fitting subgroup is P = O_2(Q) ≠ 1 and C_Q(P) ≤ P. A Hall 2'-subgroup H of Q is the image of a Hall 2'-subgroup of K_0, hence abelian of odd order, and H ∩ C_Q(P) ≤ H ∩ P = 1, so H acts faithfully on P. By Lemma 3.4, |H| < |P|. Therefore |Q| = |Q|_2 |H| < |Q|_2 |P| ≤ |Q|_2^2. ∎

**Theorem C.** Let p = 2, let T ⊆ 𝒮 be nonempty, and let Γ_T = ⊕_{S∈T} ⊕_ℕ S be the restricted direct product (a countable locally finite group). Then Γ_T is 2-Jordan and

  e(Γ_T) = sup_{S∈T} ρ(S),

attained with constant J = 1. Consequently E_2 contains the countably infinite set {ρ(S) : S ∈ 𝒮} ⊂ (2, 3), whose accumulation points are exactly 5/2 and 3, together with 5/2 and 3 themselves.

*Proof.* Put ρ* = sup_{S∈T} ρ(S) ∈ (2, 3]. Let K ≤ Γ_T be finite. By (F4) K lies in a finite product X = S_1 × ⋯ × S_n with S_i ∈ T. By Lemma 3.3, K = K_0 × D with D ≅ ∏_k T_k, T_k ∈ T. Take B = B_0 × 1 where B_0 ⊴ K_0 realizes κ_2(K_0); it is a normal abelian subgroup of odd order in K. By Lemma 3.5 and since ρ* ≥ 2,

  κ_2(K) ≤ κ_2(K_0) |D| ≤ |K_0|_2^2 ∏_k |T_k|_2^{ρ(T_k)} ≤ |K_0|_2^{ρ*} |D|_2^{ρ*} = |K|_2^{ρ*}.

So ρ* ∈ A(Γ_T) with J = 1. Conversely, for S ∈ T and j ≥ 1, the subgroup S^j ≤ Γ_T has no nontrivial normal abelian subgroup (its normal subgroups are subproducts of nonabelian simple groups), so κ_2(S^j) = |S|^j = (|S|_2^j)^{ρ(S)}; for e < ρ(S), κ_2(S^j)/|S^j|_2^e = |S|_2^{j(ρ(S) − e)} → ∞. Hence no e < ρ* is admissible and e(Γ_T) = ρ*. The last sentence follows from Lemma 3.1 with T = {S}, T = all Sz-groups in 𝒮 (sup 5/2), and T = all SL_2-groups in 𝒮 (sup 3). ∎

*Remark.* The case T = {A_5}, e = log 60/log 4 ≈ 2.9534, is due to M. Kinyon and J. Urban (repository JUrban/kour1, file 21.121b-a5-proof.md, September 2026), by essentially the same decomposition. Theorem C extends it to the infinite families and to arbitrary unions. Sample values: ρ(SL_2(8)) = log 504/log 8 ≈ 2.9925; ρ(Sz(8)) = log 29120/log 64 ≈ 2.4716; ρ(Sz(32)) = log 32537600/log 1024 ≈ 2.4956.

## 4. The exponent is not computable from presentations

**Theorem D.** For every prime p and every real c, the set of finite presentations of groups Γ that are p-Jordan with c ∈ A(Γ) is not recursive. The set of finite presentations of p-Jordan groups is not recursive either.

*Proof.* By the Adian–Rabin theorem it suffices that the property 𝒫 (p-Jordan with c admissible, resp. p-Jordan) is invariant under isomorphism, holds for some finitely presented group, and that some finitely presented group embeds in no finitely presented group with 𝒫. Invariance is clear. The trivial group has 𝒫 (κ_p = 1, |G|_p = 1). Thompson's group V is finitely presented (Cannon–Floyd–Parry, Enseign. Math. 42 (1996)) and contains a copy of every finite symmetric group S_n (permutations of the 2^k standard dyadic intervals of level k give S_{2^k}). For n ≥ 5, the normal subgroups of S_n are 1, A_n, S_n, so κ_p(S_n) = n!, while |S_n|_p ≤ p^{n/(p−1)}. For any J and e, n! > J p^{en/(p−1)} for large n (Stirling). So no group containing V is p-Jordan, since 𝒫 passes to subgroups (finite subgroups of a subgroup are finite subgroups of the group). ∎

## 5. What remains open

1. For odd p, is E_p = {−∞} ∪ [1, 2] ∪ {3}? (For odd p we know [1,2] ∪ {3} ⊆ E_p: e = 3 is realized by GL_2 over the algebraic closure of F_p, which contains SL_2(p^c) for all c, with κ_p(SL_2(q)) ≥ |SL_2(q)|/2 and |SL_2(q)|_p = q, and is 3-admissible by Brauer–Feit and Larsen–Pink as recorded in the Kourovka statement.)
2. For p = 2, is E_2 ∩ (2, 3) countable? Is it the closure of {ρ(S) : S ∈ 𝒮} under suprema, or do other simple groups (for example Sz(2^f) with f composite, where proper Suzuki subgroups appear) or non-split extensions contribute further values?
3. Is there a p-Jordan group with e(Γ) = 2 not attained? (Every example in Theorem B attains e = 2; Kinyon–Urban show 2 is admissible for virtually soluble groups.)
4. Is the exponent of a finitely presented p-Jordan group always a computable real, or can it encode the halting problem?
