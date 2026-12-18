# Rational tensor rank: pencils, rank four and an elliptic barrier

## Headline

Over Q, rank of 2×b×c tensors is decidable for every r, by an exact rank formula for pencils, rank(T) = n + m − ρ + δ_F(T). We give a new module-theoretic proof of its lower bound, valid over every field. Rank ≤ 4 is decidable for every tensor whose concise format is not 3×3×3. At r = 7 elliptic curves appear: we give an explicit integer tensor T_{a,b} of format 17×3×14 with rank_Q T_{a,b} ≤ 17 if and only if y² = x³ + ax + b has positive Mordell–Weil rank. So any unconditional algorithm for "rank_Q ≤ 17" in that one format would decide positivity of the rank of elliptic curves over Q.

Honest placement: around #22–#35, so probably just outside the top 20. The pencil formula itself is classical (Grigoriev 1978, Ja'Ja' 1979). What is new is its proof and lower bound over all fields, the field classification for pencils (Result 2), the rank-4 decision procedure (Result 3) and the elliptic barrier (Result 4). Together these give the first map of the threshold between the decidable r ≤ 3 and the undecidable r = ℓ + 3. The map is not sharp: r = 5, 6 and 3×3×3 at r = 4 remain open, and Result 4 is a reduction to a famous open problem, not an undecidability proof.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Pencil rank. Let F be any field and T ∈ F²⊗F^n⊗F^m be concise in the two matrix modes. Then rank_F T ≥ n + m − ρ + δ_F(T), and equality holds when \|F\| ≥ max(n,m). Here ρ is the generic rank of sA₀ + tA₁ and δ_F counts the homogeneous invariant factors that are not products of distinct F-rational linear forms | PROVED |
| 2 | Field classification for pencils. Let F be a computable field. Rank of 2×b×c tensors (all b, c, r) is decidable over F if F is finite, or if F decides the predicate "f is a product of pairwise non-associate linear factors". For infinite F the converse also holds. This covers Q, number fields, Q(t), F_q(t), and all fields with a factoring algorithm. There is a computable field of characteristic 0 over which "rank ≤ 2" for 2×2×2 tensors is undecidable | PROVED (the last sentence uses the Fröhlich–Shepherdson field Q(√p_n : n ∈ K)) |
| 3 | Rank ≤ 4. Let F be a number field. Then "rank_F T ≤ 4" is decidable for every tensor T whose concise format is not 3×3×3. In the case with a side equal to 4, the rank-one locus has only lines, planes, quadric surfaces, and curves birational to a line or a conic, so it contains no curve of positive genus | PROVED (3×3×3 at r = 4: OPEN) |
| 4 | Elliptic barrier. For m ≥ 4 and E = E_{a,b}: y² = x³+ax+b (a, b ∈ Z, 4a³+27b² ≠ 0) there is an explicit concise tensor T_{a,b,m} of format (m+3)×3×m, with entries in {0, 1, a, b}, whose rank-one locus is exactly E. Over Q, rank_Q T ≤ m+3 if and only if no nonzero section of O((m+3)O) vanishes on E(Q). For m = 14 (format 17×3×14): rank_Q T ≤ 17 ⟺ rank E(Q) ≥ 1. For m = 4 (format 7×3×4): rank_Q T ≤ 7 ⟺ rank E(Q) ≥ 1 or \|E(Q)_tors\| ≥ 8 | PROVED |
| 5 | Threshold map over Q (assembled from 1–4, the repository notes, and Z Diophantine in Q): r ≤ 3 decidable; r = 4 decidable except for 3×3×3; r = 7 already contains Mordell–Weil positivity (format 7×3×4, curves with \|E(Q)_tors\| ≤ 7), and r = 17 contains all of it; some fixed r = ℓ+3 is undecidable. Format 2×b×c is decidable for every r | PROVED as a summary of 1–4 and the cited results; least undecidable r: OPEN |

Notation used throughout. For a tensor T ∈ F^{n₁}⊗F^{n₂}⊗F^{n₃}, its *slices in mode 1* are the matrices T(α,·,·). T is *concise* if each flattening is surjective, and its *concise format* is the triple of flattening ranks. rank_F is the least number of F-rational rank-one terms a⊗b⊗c. Lemma 4.1 of the repository note TensorRankOverFunctionFieldsOfPositiveCharacteristic (the *slice criterion*) is used repeatedly: if T is concise with first side r and L ⊆ F^{n₂×n₃} is its r-dimensional space of mode-1 slices, then rank_F T ≤ r if and only if the F-rational points of X = P(L) ∩ {rank ≤ 1} span P(L).

This criterion is a span test of exactly the shape treated in the repository note UniversalEngineTransport/Filling.md, display (1): is a fixed target in the span of the vectors that are available, here the F-rational rank-one matrices? All arithmetic content therefore sits in X(F). Results 3 and 4 are statements about which kinds of variety X can be: rational pieces at r ≤ 4, and elliptic curves at r = 7.

---

## 1. The rank of a pencil over every field

### Definitions

Let T ∈ F²⊗F^n⊗F^m have mode-1 slices A₀, A₁ ∈ F^{n×m}, and put P(s,t) = sA₀ + tA₁. We assume T is concise in modes 2 and 3: no nonzero row vector y has yA₀ = yA₁ = 0, and no nonzero column vector w has A₀w = A₁w = 0. A general tensor is first reduced to this case by linear algebra, which changes neither rank nor the invariants below.

- ρ = rank of P over F(s,t).
- For a closed point p of P¹_F, let O_p be its local ring (a discrete valuation ring with uniformiser π_p) and let ℓ be a linear form with ℓ(p) ≠ 0. The matrix P/ℓ has entries in O_p. Its Smith form over O_p is diag(π_p^{e₁(p)}, …, π_p^{e_ρ(p)}, 0, …) with 0 ≤ e₁(p) ≤ … ≤ e_ρ(p). Only finitely many p have some e_k(p) > 0, namely the zeros of the gcd of the ρ×ρ minors.
- δ_F(T) = max( max_{deg p ≥ 2} #{k : e_k(p) ≥ 1} , max_{deg p = 1} #{k : e_k(p) ≥ 2} ).

**Remark (equivalent form).** Define the homogeneous invariant factors i_k = D_k/D_{k−1}, where D_k is the gcd of the k×k minors in F[s,t]. Then v_p(i_k) = e_k(p), because over O_p the gcd of the k×k minors has valuation e₁+…+e_k. Call i_k *good* if it is a product of pairwise non-proportional F-rational linear forms, and *bad* otherwise. The set of bad k is the union over p of the sets {k : e_k(p) ≥ 1} (deg p ≥ 2) and {k : e_k(p) ≥ 2} (deg p = 1). Each of these sets is an upper interval of {1,…,ρ}, because e_k(p) increases with k, so their union is the largest of them. Hence **δ_F(T) is the number of bad homogeneous invariant factors.**

A change of basis g ∈ GL₂(F) in mode 1 changes neither rank nor ρ. It moves the points of P¹ by an F-automorphism, which preserves degrees and the exponents e_k, so δ_F is unchanged as well.

### Theorem 1

(a) For every field F and every T as above, rank_F T ≥ n + m − ρ + δ_F(T).

(b) If |F| ≥ max(n,m), then rank_F T = n + m − ρ + δ_F(T).

For an algebraically closed field this is the Grigoriev–Ja'Ja' formula, in the form "Σ(ε_i+1) + Σ(η_j+1) + N + δ" of the Kronecker canonical form (Ja'Ja', *Optimal evaluation of pairs of bilinear forms*, SIAM J. Comput. 8 (1979); Bürgisser–Clausen–Shokrollahi, *Algebraic Complexity Theory*, §19.1). Three things are new here: the intrinsic form n + m − ρ + δ, the proof of (a) below, and the fact that (a) holds over every field, finite fields included.

### Proof of (a)

Let T = Σ_{i=1}^r x_i⊗u_i⊗v_i with x_i ∈ F², u_i ∈ F^n and v_i ∈ F^m. Then

  P(s,t) = Σ_i ℓ_i(s,t) u_i v_iᵀ,  where ℓ_i = s·x_i[0] + t·x_i[1].

Fix a closed point p. If p = (1:0), exchange A₀ and A₁, a transposition in mode 1. So we may assume p lies in the affine chart t ≠ 0, with coordinate x = s/t. Put R = F[x], P(x) = P(x,1), and let N = coker(P : R^m → R^n). The localisation N_p is the cokernel of P/t over O_p = R_(p). Hence, writing rank for rank over R:

  (∗) rank N = n − ρ, and dim_κ(p^{j−1}N/p^jN) = rank N + #{k : e_k(p) ≥ j}  (κ = R/p).

Here p^{j−1}N/p^jN only sees the p-primary part. In N ≅ R^{n−ρ} ⊕ ⊕_q R/q^{e}, a free summand contributes κ to that quotient, a summand R/p^e contributes κ exactly when e ≥ j, and a summand R/q^e with q ≠ p contributes 0.

*Step 1: a subspace on which P factors through a diagonal pencil.* Concision in mode 2 makes the u_i span F^n. Choose B ⊆ {1..r} with |B| = n and (u_i)_{i∈B} a basis, and let U_B be the invertible matrix with these columns. Put

  W = {w ∈ F^m : v_iᵀw = 0 for all i ∉ B},  c = codim W ≤ r − n.

For w ∈ W, P(x)w = Σ_{i∈B} ℓ_i(x,1)(v_iᵀw)u_i = U_B Δ(x) G w. Here Δ = diag(ℓ_i(x,1))_{i∈B}, whose entries are polynomials of degree ≤ 1 over F, and G : W → F^B, w ↦ (v_iᵀw)_{i∈B}.

*Step 2: the cokernel of the restriction.* Let N_W = coker(P|_W : R⊗W → R^n). Since U_B is constant and invertible, N_W ≅ R^B / Δ·(R⊗V₀) with V₀ = G(W) ⊆ F^B.

Let Z = {i : ℓ_i ≡ 0}. The image of Δ has zero coordinates in Z, so N_W ≅ R^Z ⊕ M′ with M′ = R^{B∖Z}/Δ′(R⊗V′). Here V′ is the projection of V₀ and Δ′ is the injective diagonal part. In the exact sequence

  0 → Δ′R^{B∖Z}/Δ′(R⊗V′) → M′ → R^{B∖Z}/Δ′R^{B∖Z} → 0,

the first term is isomorphic to R^{B∖Z}/(R⊗V′). This module is free, because V′ is an F-subspace and so R⊗V′ is a direct summand. Hence Tors(M′) embeds in ⊕_{i∉Z} R/(ℓ_i). Each R/(ℓ_i) is 0 or R/(x−λ) with λ ∈ F. Therefore:

  (∗∗) t_{p,1}(N_W) = 0 for every p of degree ≥ 2, and t_{p,2}(N_W) = 0 for every p of degree 1,

where t_{p,j}(M) = #{elementary divisors p^e of M with e ≥ j}.

*Step 3: ranks.* The kernel of P|_W over F(x) is {w : (Gw)_i = 0 for all i ∉ Z}. This is the extension of a subspace K₀ ⊆ W defined over F. For w ∈ K₀ we have P(x)w = 0 identically in x, so A₀w = A₁w = 0, and concision in mode 3 gives w = 0. Hence rank_{F(x)} P|_W = m − c and rank N_W = n − m + c, so rank N_W − rank N = c − (m − ρ).

*Step 4: comparison.* We have im P = im P|_W + P(R⊗W′), where W′ is a complement of W of dimension c. So N = N_W/C with C generated by c elements. Then p^{j−1}N/p^jN is a quotient of p^{j−1}N_W/p^jN_W, and by (∗):

  #{k : e_k(p) ≥ j} = dim p^{j−1}N/p^jN − rank N ≤ dim p^{j−1}N_W/p^jN_W − rank N = t_{p,j}(N_W) + c − (m − ρ).

With (∗∗), taking j = 1 for deg p ≥ 2 and j = 2 for deg p = 1, this gives #{…} ≤ c − m + ρ at every point. So δ_F(T) ≤ c − m + ρ ≤ r − n − m + ρ. ∎

### Proof of (b)

**Kronecker form.** Over any field, P is strictly equivalent (P ↦ QPS with Q, S constant and invertible) to a block sum of three kinds of block. See Gantmacher, *The Theory of Matrices* II, Ch. XII §§1–5; the reduction uses only polynomial algebra over F.
- L_ε = s[I_ε | 0] + t[0 | I_ε] of size ε×(ε+1), with ε ≥ 1.
- L_ηᵀ of size (η+1)×η, with η ≥ 1.
- A regular part R(s,t) of size N.

Blocks with ε = 0 or η = 0 are excluded by concision. Let α be the number of L_ε blocks.

**Matching the invariants.** Each L_ε has the two coprime maximal minors s^ε and t^ε, so it contributes no torsion. Each L_ηᵀ likewise contributes none. Hence the e_k(p) of T are those of R, and δ_F(T) = δ_F(R). Also ρ = Σε_i + Ση_j + N, n = Σε_i + Σ(η_j+1) + N and m = Σ(ε_i+1) + Ση_j + N. So

  n + m − ρ = Σ(ε_i+1) + Σ(η_j+1) + N.

**Upper bounds.**
- Up to a permutation of modes, L_ε is the tensor of multiplication F[x]_{≤1} × F[x]_{≤ε−1} → F[x]_{≤ε}. Homogeneous evaluation at ε+1 distinct points of P¹(F), which exist since |F| ≥ ε, gives rank ≤ ε+1. The same holds for L_ηᵀ with η+1 points.
- For R: det R is a nonzero binary form of degree N ≤ |F|, so it has a non-zero at some point of P¹(F). Move that point to (1:0) by GL₂(F). Then R₀ = R(1,0) is invertible and R ≅ sI + tA with A = R₀⁻¹R₁. By the rational canonical form, A is similar over F to ⊕ C_{α_k}, the companion matrices of its invariant factors, with Σ deg α_k = N. The point (1:0) is now not a zero of det, so the bad homogeneous invariant factors are exactly the bad α_k, and δ_F(R) = #{k : α_k bad}.
- The block (I, C_α), with d = deg α, is the bilinear map F² × F[x]/(α) → F[x]/(α), ((a,b), g) ↦ (a+bx)g mod α. If α is good, C_α is diagonalisable over F and the rank is d. Otherwise compute (a+bx)g in F[x]_{≤d} by evaluation at d points of F and at ∞, then reduce mod α: rank ≤ d+1.

Summing, rank_F T ≤ Σ(ε_i+1) + Σ(η_j+1) + N + δ_F = n + m − ρ + δ_F. Combined with (a), this proves (b). ∎

**Example.** For f ∈ F[x] monic of degree d and F infinite, rank_F(I_d, C_f) = d + [f is not a product of distinct linear factors over F]. This recovers the classical 2×2×2 criterion "rank 2 iff Δ is a nonzero square" used in Theorem 5(c) of the repository note TensorRankOverFunctionFieldsOfPositiveCharacteristic.

---

## 2. Which fields make pencils decidable

Write Split_F for the set of f ∈ F[x] that are products of pairwise non-associate linear factors in F[x].

### Theorem 2

Let F be a computable field.

(a) If F is finite, or if Split_F is decidable, then there is an algorithm that computes rank_F T for every T ∈ F²⊗F^b⊗F^c. This holds in particular whenever F has a factoring algorithm: Q, number fields, Q(t), F_q(t), and Q̄(t).

(b) If F is infinite and "rank_F T ≤ r" is decidable for the tensors (I_d, C_f), then Split_F is decidable.

(c) There is a computable field F of characteristic 0 for which "rank_F T ≤ 2" is undecidable on 2×2×2 tensors.

### Proof

**(a)** Finite F: search the finitely many decompositions. Infinite F, so |F| ≥ max(n,m) and Theorem 1(b) applies:
1. Reduce to the concise case.
2. Compute ρ by Gaussian elimination over F(x).
3. Compute the Smith forms of P(x,1) over F[x] and of P(1,y) over F[y] by Euclid's algorithm. The first gives the invariant factors α_k(x); the second gives the exponents e_k(∞) at y = 0.
4. Since v_p(i_k) = e_k(p) for every p, i_k is bad iff α_k ∉ Split_F or e_k(∞) ≥ 2. So δ_F = #{k : α_k ∉ Split_F or e_k(∞) ≥ 2}, which the decision procedure for Split_F computes.
5. Output n + m − ρ + δ_F.

**(b)** By the example after Theorem 1, f ∈ Split_F ⟺ rank_F(I_d, C_f) ≤ d.

**(c)** Let K ⊂ N be recursively enumerable and not recursive, and let p_n be the n-th prime. By Fröhlich–Shepherdson (*Effective procedures in field theory*, Phil. Trans. R. Soc. A 248 (1956), §7; see also R. Miller, *Computable fields and Galois theory*, Notices AMS 55 (2008)), the field F = Q(√p_n : n ∈ K) has a computable presentation in which Q is a computable subfield. In F, p_n is a square iff n ∈ K, by Kummer theory over Q. By Theorem 1(b), rank_F(I₂, C_{x²−p_n}) = 2 iff p_n is a square in F, iff n ∈ K. So {n : rank ≤ 2} = K is undecidable. ∎

**Reading.** For pencils the decidability of rank is exactly the decidability of "splits into distinct linear factors". It has nothing to do with Hilbert's tenth problem. Over Q and F_q(t), where H10 is undecidable, all pencils are decidable. Over a computable field where H10 may be trivial, 2×2×2 rank can still be undecidable. So any undecidability of rank over Q must come from formats with every side ≥ 3.

---

## 3. Rank ≤ 4 over number fields

### Theorem 3

Let F be a number field. There is an algorithm that decides rank_F T ≤ 4 for every tensor T over F whose concise format is not 3×3×3.

### Proof

Compute the concise format (n₁,n₂,n₃).
- If some side is > 4, the answer is NO.
- If some side is ≤ 2, T is a pencil and Theorem 2(a) decides.
- Otherwise every side is in {3,4}, and the format is not 3×3×3. Order the modes so that n₁ = 4 and n₂, n₃ ∈ {3,4}. By the slice criterion, rank ≤ 4 iff X(F) spans P³ = P(L). Here X is the zero set of the 2×2 minors Q_j of the generic element of L, which are quadratic forms on P³.

Not all Q_j vanish identically. A linear space of matrices of rank ≤ 1 lies in u⊗F^{n₃} or in F^{n₂}⊗w, which would contradict concision.

We compute the Zariski closure of X(F). Its span is the span of X(F), since hyperplanes are closed. Let g = gcd(Q_j), which is the same over F and over F̄, and h_j = Q_j/g.

**deg g = 2.** X = V(g). Diagonalise g (characteristic 0):
- rank 1: a plane;
- rank 2: two F-planes, or two conjugate planes whose F-points form an F-line;
- rank 3: a cone with F-rational vertex over a conic. The F-points are Zariski dense in the cone if the ternary form is isotropic, and are just the vertex otherwise;
- rank 4: if g is isotropic, V(g) has a smooth F-point, so it is F-rational (project from the point) with dense F-points; if anisotropic, there are none.

Isotropy of forms in ≤ 4 variables is decidable (Hasse–Minkowski, with local conditions computable after factoring).

**deg g = 1.** X = V(g) ∪ V(h_j) with the h_j linear, so X(F) is a plane together with an F-linear space.

**deg g = 0.** Then dim X ≤ 1: an irreducible surface in X is a hypersurface V(f), and f would divide every Q_j. Let C be a geometric curve component of X.

(i) *deg C ≤ 4.* Take Q₁ ≠ 0 in the span of the Q_j. For each irreducible factor f of Q₁, the members divisible by f form a proper subspace, proper because gcd = 1. F̄ is infinite, so some member Q₂ avoids all of these subspaces. Then Q₁, Q₂ are coprime, and C ⊆ V(Q₁,Q₂), which has degree 4.

(ii) *Planar C has degree ≤ 2.* If C lies in a plane H and deg C ≥ 3, each Q_j|_H is a conic containing C, so Q_j|_H = 0. Then the linear form of H divides g = 1, which is impossible.

(iii) *Projections.* Let p₁, p₂ be the two Segre projections restricted to C, and e_k = deg p_k*O(1) ≥ 0, so deg C = e₁ + e₂.
- If e₁ = 0, then p₁(C) = {u} and C lies in the linear space P(L ∩ u⊗F^{n₃}) ⊆ X. Since C is a component, C is that space, a line. The same holds if e₂ = 0.
- Otherwise (e₁,e₂) ∈ {(1,1),(1,2),(2,1),(1,3),(3,1),(2,2)}.
- If some e_k = 1, then p_k is birational onto a line, because e_k = deg(map)·deg(image).
- If e₁ = e₂ = 2 and both images are lines ℓ₁, ℓ₂, then C ⊆ Seg(ℓ₁×ℓ₂) ⊂ P(ℓ̂₁⊗ℓ̂₂) ≅ P³. Here C is non-planar by (ii), since deg C = 4, so C spans that P³. Then P(ℓ̂₁⊗ℓ̂₂) ⊆ P(L), and both are 3-dimensional, so L = ℓ̂₁⊗ℓ̂₂ and n₂ = n₃ = 2, a contradiction.
- So in the (2,2) case one image is a conic and p_k is birational onto it.

In every case where C is not a line, some p_k : C → Y is a birational morphism onto a line or a smooth conic Y.

(iv) *Rational points of a component.* Let C be geometrically irreducible and defined over F. Then Y is defined over F and the inverse ψ : Y ⇢ C extends to a morphism, because Y is a smooth curve. So C(F) ⊇ ψ(Y(F)) is infinite when Y(F) ≠ ∅, since ψ is injective off finitely many points; it is then Zariski dense in C. Conversely, p_k(C(F)) ⊆ Y(F). So C(F) is infinite iff Y is a line or an isotropic conic, and it is empty otherwise, which is decidable.

(v) *Components that are not geometrically irreducible.* Let W be an F-irreducible component that is not geometrically irreducible. Any F-point of W lies on one geometric component, and being Galois-fixed it lies on all of them, since Galois permutes them transitively. So W(F) is contained in their common intersection, which is finite and is computed by elimination and univariate factoring. Isolated points are likewise computed.

Each step is an effective operation over a number field: primary decomposition, absolute irreducibility tests, elimination for p_k(C), and factoring. Seidenberg (*Constructions in algebra*, Trans. AMS 197 (1974)) covers all of them. The closure of X(F) is then an explicit union of F-linear spaces, quadric surfaces, curves and points, and its span is computed by linear algebra. ∎

**Remarks.**
1. The same proof works over F_q(t) with q odd, using the constructive algebra and the Hasse–Minkowski theorem already invoked in Theorem 4(a) of the repository note TensorRankOverFunctionFieldsOfPositiveCharacteristic.
2. The proof shows that at side 4 the rank-one locus never contains a curve of positive genus. Result 4 shows that elliptic curves do occur at side 7.
3. The case left open, concise 3×3×3 with r = 4, is not covered by the slice criterion. There, rank ≤ 4 asks for some rational rank-one matrix R ∉ L such that the rank-one locus of L + ⟨R⟩ has spanning F-points, which is an existential question over P²×P².

---

## 4. An elliptic curve as a rank-one locus

### Construction

Let K be a field of characteristic ≠ 2, 3, let E : y² = x³ + ax + b be smooth over K with origin O at infinity, and let m ≥ 4.

H^0(kO) has the monomial basis {x^i y^ε : 2i + 3ε ≤ k, ε ∈ {0,1}}, of dimension k for k ≥ 1, and there is exactly one monomial of each pole order ≠ 1 (Silverman, *AEC*, III.3.1). Coordinatise P^{m+2} = P(H^0((m+3)O)^∗) by functionals z, and put

  Ω(z)_{u,f} = z(u·f),  u ∈ {1, x, y}, f a monomial of H^0(mO).

This is a 3×m matrix of linear forms in z. Let L = {Ω(z)} and let T_{a,b,m} be the tensor with mode-1 slices Ω(e₁), …, Ω(e_{m+3}). Its entries lie in {0, 1, a, b}: the only nonmonomial products are y·x^i y = x^{i+3} + a x^{i+1} + b x^i.

For m = 4 the slice space is

  Ω(z) = [[z₀, z₂, z₃, z₄],[z₂, z₄, z₅, z₆],[z₃, z₅, z₆ + a z₂ + b z₀, z₇]],

where z_k = z(monomial of pole k). For m = 3 the matrix would be symmetric, L would be all of Sym₃, and its rank-one locus would be the Veronese surface. That is why m ≥ 4 is needed.

### Lemma 4.1

(a) H^0((m+3)O) = H^0(mO) + x·H^0(mO) + y·H^0(mO). Hence z ↦ Ω(z) is injective and T_{a,b,m} is concise of format (m+3)×3×m.

(b) Over K̄, Ω(z) has rank 1 iff z is a nonzero multiple of evaluation ev_P at a point P ∈ E. Here ev_O is the coefficient of the monomial of pole m+3. So the rank-one locus X of L is the image of E under the complete linear system |(m+3)O|, and X(K) = image of E(K).

**Proof.** (a) Let x^i y^ε have pole k ≤ m+3.
- If k ≤ m, it lies in H^0(mO).
- Otherwise, if ε = 1, it is y·x^i with 2i = k − 3 ≤ m.
- Otherwise, if k ≤ m+2, it is x·x^{i−1} with 2i − 2 ≤ m.
- If k = 2i = m+3, write x^i = y·(x^{i−3}y) − a x^{i−2} − b x^{i−3}, where every factor lies in H^0(mO) because m ≥ 3.

For injectivity: if Ω(z) = 0, then z vanishes on the right-hand side, which is everything. For the matrix modes: a relation Σα_u u f = 0 for all f forces (α₁ + α₂x + α₃y) = 0, so α = 0. A relation u·(Σβ_j f_j) = 0 forces β = 0.

(b) Rank one means every row is a multiple of a nonzero row.

*Case z(1) ≠ 0*, scaled so z(1) = 1. Row 1 is (z(f))_f with first entry 1. So row x = q·row 1 and row y = s·row 1, where q = z(x) and s = z(y); that is, z(xf) = q z(f) and z(yf) = s z(f) for all f ∈ H^0(mO).

We show z(g) = g(q,s) for every monomial g, by induction on the pole order k. For k ≤ m+2, write g = x·g′ or y·g′ with g′ of smaller pole order. For k = m+3, use (a). Take g = x³: since x² ∈ H^0(mO) when m ≥ 4, z(x³) = q·z(x²) = q³. Take g = y²: z(y²) = s·z(y) = s². Since y² = x³ + ax + b, linearity gives s² = q³ + aq + b. So P = (q,s) ∈ E and z = ev_P.

*Case z(1) = 0.* Let k₀ be the least pole order with z ≠ 0 on a monomial of that order. Suppose k₀ ≤ m, and let g be such a monomial. Then g is a column index and row 1 is nonzero. So row x = λ·row 1 and row y = μ·row 1. Write g = x·g′ or y·g′ with g′ of pole k₀ − 2 or k₀ − 3. Then z(g) = λz(g′) or μz(g′), and z(g′) = 0 by minimality, a contradiction.

Hence z vanishes on H^0(mO) and row 1 is zero. Let α, β, γ be the values of z on the monomials of poles m+1, m+2, m+3, and use the columns of poles m−2, m−1, m (all exist since m ≥ 4). Modulo H^0(mO) the rows x and y there read (0, α, β) and (α, β, γ). For the y-row, y·x^i y = x^{i+3} + (terms of pole ≤ m−1).
- The minor of columns 1, 2 gives −α² = 0.
- Then the minor of columns 2, 3 gives −β² = 0.
So z = γ·ev_O.

Conversely, each ev_P gives Ω(ev_P) = (u(P))_u ⊗ (f(P))_f, of rank 1, and ev_O gives the matrix whose only nonzero entry is in position (y, top monomial). ∎

### Theorem 4

Let K be a number field, E/K as above, and m ≥ 4. Then rank_K T_{a,b,m} ≥ m+3, and

  rank_K T_{a,b,m} ≤ m+3 ⟺ no nonzero h ∈ H^0((m+3)O) vanishes at every point of E(K).

Here vanishing at O means the top coefficient is 0. Explicitly:
- If E(K) is infinite, rank_K T = m+3.
- If E(K) is finite of order k, then rank_K T = m+3 iff k ≥ m+4, or k = m+3 and the sum of all points of E(K) is nonzero.

**Specialisations over Q** (Mazur: |E(Q)_tors| ≤ 16).
- m = 14, format 17×3×14: rank_Q T_{a,b,14} ≤ 17 ⟺ rank E_{a,b}(Q) ≥ 1.
- m = 4, format 7×3×4: rank_Q T_{a,b,4} ≤ 7 ⟺ rank E(Q) ≥ 1 or |E(Q)_tors| ≥ 8. The case |E(Q)| = 7 gives Z/7, whose elements sum to 0.

### Proof

By Lemma 4.1(a), T is concise with first side m+3, so rank ≥ m+3. By the slice criterion and Lemma 4.1(b), rank ≤ m+3 iff the image of E(K) spans P^{m+2}. A hyperplane is {z : z(h) = 0} with h ≠ 0, and it contains the image of P iff h vanishes at P.

A nonzero h has exactly m+3 zeros counted with multiplicity, so an infinite E(K) is never contained in such a zero set.

Now let E(K) be finite of order k.
- If k ≤ m+2, the k linear conditions leave a nonzero h.
- If k ≥ m+4, there is no such h.
- If k = m+3, such an h exists iff the reduced divisor Σ_{P∈E(K)} P is linearly equivalent to (m+3)O. By Abel's theorem (Silverman III.3.5) this holds iff Σ P = 0 in the group law.

For a finite abelian group the sum of all elements is the sum of its elements of order ≤ 2. This is nonzero only if the group has exactly one element of order 2.

For the specialisations: Mazur gives k ≤ 16 ≤ m+2 when m = 14. ∎

### Corollary 4.2

1. If "rank_Q T ≤ 17" were decidable for integer tensors of format 17×3×14, even only for the family T_{a,b,14}, then positivity of the Mordell–Weil rank would be decidable for every elliptic curve over Q. That is a well-known open problem; it is decidable under the finiteness of the Tate–Shafarevich group, by descent and point search.
2. The same holds at r = 7 in format 7×3×4 for curves with |E(Q)_tors| ≤ 7, which include all curves with trivial torsion.
3. Over a number field K of degree d, the same holds with m + 2 ≥ Merel's uniform torsion bound B(d).

---

## 5. The threshold map over Q

| r, format | status | source |
|---|---|---|
| any r, format 2×b×c | decidable (exact formula) | Theorems 1, 2 |
| r ≤ 3, all formats | decidable | TensorRankOverFunctionFieldsOfPositiveCharacteristic, Theorem 4(a) |
| r = 4, all concise formats except 3×3×3 | decidable | Theorem 3 |
| r = 4, 3×3×3 | open | |
| r = 5, 6 | open: genus-0 analysis not done; positive-genus loci not excluded | |
| r = 7, format 7×3×4 | contains Mordell–Weil positivity for curves with \|E(Q)_tors\| ≤ 7 | Theorem 4 |
| r = 17, format 17×3×14 | contains Mordell–Weil positivity for all E/Q | Theorem 4 |
| r = ℓ+3, one fixed format | undecidable (Z Diophantine in Q, treated as established) | FixedFormatRationalTensorRankIsUndecidable, Theorem 1 |

---

## What is new relative to the sources

1. Theorem 1: the formula is classical (Grigoriev, Ja'Ja'). New are the intrinsic form n + m − ρ + δ_F, the cokernel proof of the lower bound, and the statement that the lower bound holds over every field, finite ones included.
2. Theorem 2: new. It is the field classification of pencil-rank decidability, Split_F decidable ⟺ pencils decidable, with an explicit computable field where 2×2×2 rank is undecidable.
3. Theorem 3: new. It extends Theorem 4(a) of TensorRankOverFunctionFieldsOfPositiveCharacteristic from r = 3 to r = 4, except for 3×3×3, and shows that rank-one loci at side 4 contain no curve of positive genus.
4. Theorem 4 and Corollary 4.2: new. They give an explicit fixed-format integer tensor family whose rational rank is governed by the Mordell–Weil rank. This is the first arithmetic barrier strictly between the decidable r ≤ 4 and the undecidable r = ℓ+3 of FixedFormatRationalTensorRankIsUndecidable.

We found no errors in the statements we used: the slice criterion (Lemma 4.1) and Theorems 4(a) and 5(c) of TensorRankOverFunctionFieldsOfPositiveCharacteristic, and Theorem 1 of FixedFormatRationalTensorRankIsUndecidable.

## Enumeration-only data

Programs are beside this report and compiled with g++ -O2 -std=c++17. Each run took under two minutes.

**ellocus.cpp** enumerates every projective z ∈ P^{m+2}(F_p) and counts those with rank Ω(z) = 1, then checks that each is an evaluation functional:

| p | a | b | m | rank-one points | #E(F_p) | non-evaluation |
|---|---|---|---|---|---|---|
| 7 | 1 | 1 | 4 | 5 | 5 | 0 |
| 7 | 2 | 3 | 4 | 6 | 6 | 0 |
| 11 | 1 | 6 | 4 | 13 | 13 | 0 |
| 11 | 3 | 2 | 5 | 13 | 13 | 0 |
| 13 | 2 | 5 | 4 | 12 | 12 | 0 |
| 13 | 0 | 1 | 4 | 12 | 12 | 0 |
| 5 | 1 | 1 | 6 | 9 | 9 | 0 |

**pencil.cpp** compares exact ranks from breadth-first search over sums of rank-one tensors with n + m − ρ + δ, using flattening ranks in place of n, m:

| format | field | tensors | ranks | mismatches |
|---|---|---|---|---|
| 2×2×2 | F₃ | 6561 (all) | 0:1, 1:128, 2:4032, 3:2400 | 0 |
| 2×2×2 | F₅ | 390625 (all) | 0:1, 1:864, 2:224640, 3:165120 | 0 |
| 2×2×3 | F₃ | 531441 (all) | 0:1, 1:416, 2:50544, 3:480480 | 0 |

**pencil233.cpp** does the same for 2×3×3 over F₃ on all 19683 tensors (I, A) and 100000 random tensors. Ranks ≤ 3 are exact via a table of all rank-≤2 tensors; anything else is recorded as 4, the maximum for 2×3×3. δ includes the irreducible-cubic case. Ranks found: 2:142, 3:25534, 4:94007; mismatches: 0.

## Open questions

1. Is "rank_Q T ≤ 4" decidable for concise 3×3×3 tensors? Equivalently: given a 3-dimensional L ⊂ Q^{3×3}, does some rational rank-one R ∉ L make the rational rank-one matrices of L + ⟨R⟩ span it?
2. At side r ∈ {5, 6}, can the rank-one locus of a concise L ⊂ Q^{b×c} (b, c ≥ 3, dim L = r) contain a curve of positive genus? By Hopf's lemma a genus-1 curve mapped to P²×P² can span as little as P⁴. A natural candidate at r = 6 is A = O(3O), B = O(2O + P) with P ∈ E(Q) ∖ {O}.
3. Is there any format with minimum side 3 in which rank over Q is undecidable? For nets (3×b×c) at r = b, the rank-one locus fibres over a plane curve with linear fibres, so undecidability there would imply that rational points on plane curves are undecidable.
4. What is the least r for which "rank_Q ≤ r" is undecidable in some format? The table in Section 5 places it at ≥ 5 (outside 3×3×3) and at most ℓ+3.
