# Proofs

Conventions. K is a number field, d ≥ [K:Q], K̄ an algebraic closure, G_K = Gal(K̄/K). An elliptic curve E/K is *non-CM* if End_{K̄}(E) = Z. A subgroup C ⊂ E(K̄) is *K-rational* if σ(C) = C for all σ ∈ G_K. c = 2^(2^(2^20)), P(d) = c·d⁴. ack is the Ackermann function as in the Lean files (ack(m, ·) increasing in its second argument). ψ(N) = N∏_{p∣N}(1 + 1/p).

## 0. The two announced inputs, as used

**(S) = statement 33, `SerreUniformityQuestion.lean`, clause `LargeImageAbove (2^2^2^20)`.** For every number field F, every elliptic curve W/F without CM (in the sense `WithoutComplexMultiplication`: at every complex embedding the period lattice has only integer multipliers, i.e. End_{F̄}(W) = Z), and every prime p with c·[F:Q]⁴ < p, the statement `ContainsSpecialLinear W p` holds. That is, there is a basis of W[p] in which every g ∈ SL_2(F_p) is realised by some σ ∈ Gal(F̄/F).

**(U) = statement 23, `UniformMordellCountSharp.lean`, clause `Count`.** For every number field F and every smooth proper geometrically integral curve C/F of genus g ≥ 2, #C(F) ≤ ack(11, g + [F:Q] + 5). The Lean genus is the dimension of the regular differentials, which is the usual genus.

## 1. Classical facts about X_0(M)

(F1) X_0(M) is a smooth projective geometrically integral curve over Q. Its non-cuspidal K̄-points are in bijection with K̄-isomorphism classes of pairs (E, C), C ⊂ E cyclic of order M. The map j: X_0(M) → X(1) = P¹ has degree ψ(M).

(F2) Moduli over K. Let x ∈ Y_0(M)(K) with j(x) ≠ 0, 1728. Take any E/K with j(E) = j(x) and a cyclic C with (E, C) representing x. For σ ∈ G_K the pair (E, σC) = σ(E, C) represents σ(x) = x, so some automorphism α of E carries C to σC. Since Aut_{K̄}(E) = {±1} and −1 preserves every subgroup, σC = C. So C is K-rational. Conversely, every pair (E, C) over K with C K-rational gives a point of Y_0(M)(K).

(F3) Genus formula (Shimura, cited by name, not opened): g(X_0(M)) = 1 + μ/12 − ν_2/4 − ν_3/3 − ν_∞/2, with μ = ψ(M), ν_2, ν_3 ≤ 2^{ω(M)} and ν_∞ = Σ_{e∣M} φ(gcd(e, M/e)).

**Lemma 1.1.** For every prime ℓ, the least j(ℓ) ≥ 1 with g(X_0(ℓ^j)) ≥ 2 exists, and j(ℓ) ≤ 16. Moreover g_ℓ := g(X_0(ℓ^{j(ℓ)})) ≤ 1 + ψ(ℓ^{j(ℓ)})/12.

*Proof.* Let M = ℓ^j. Then ν_2, ν_3 ≤ 2, ν_∞ = Σ_{i=0}^{j} φ(ℓ^{min(i, j−i)}) ≤ (j + 1)ℓ^{j/2}, and μ = ℓ^{j−1}(ℓ + 1) > ℓ^j. So g > ℓ^j/12 − (j + 1)ℓ^{j/2}/2 − 1/6. Put x = ℓ^{j/2} and assume x ≥ 12(j + 1). Then x²/12 ≥ (j + 1)x, so g > (j + 1)x/2 − 1/6 ≥ 24 − 1/6 > 2. For ℓ = 2 the condition holds at j = 16 (2⁸ = 256 ≥ 204). For larger ℓ it holds at some j ≤ 16, since ℓ^{j/2} is increasing in ℓ. The upper bound on g_ℓ is the formula with the negative terms dropped. ∎

(With Ogg's classical list of levels of genus ≤ 1, cited by name, not opened, one gets the exact values j(2) = 6, j(3) = 4, j(5) = j(7) = 3, j(ℓ) = 2 for ℓ ∈ {11, 13, 17, 19}, and j(ℓ) = 1 for ℓ ≥ 23. Only Lemma 1.1 is used below.)

## 2. Two lemmas

**Lemma 2.1 (prime support, from (S)).** Let E/K be non-CM with [K:Q] ≤ d, and let p > P(d) be prime. Then E has no K-rational subgroup of order p.

*Proof.* Since c·[K:Q]⁴ ≤ c·d⁴ < p, (S) gives a basis of E[p] in which the image of G_K contains SL_2(F_p). SL_2(F_p) acts transitively on F_p² \ {0}, so it stabilises no line. A K-rational subgroup of order p would be a G_K-stable line. ∎

**Lemma 2.2 (chain).** Let E/K be non-CM, ℓ prime, and C ⊂ E a K-rational cyclic subgroup of order ℓ^k. Let 1 ≤ j ≤ k. Then X_0(ℓ^j)(K) contains at least k − j + 1 distinct non-cuspidal points.

*Proof.* For 0 ≤ i ≤ k put C_i = ℓ^{k−i}C, the unique subgroup of C of order ℓ^i. It is K-rational, being characteristic in the K-rational cyclic group C. Put E_i = E/C_i, an elliptic curve over K. For 0 ≤ i ≤ k − j the group D_i = C_{i+j}/C_i ⊂ E_i is cyclic of order ℓ^j and K-rational. So x_i = [(E_i, D_i)] ∈ Y_0(ℓ^j)(K) by (F2).

Distinctness. Suppose x_i = x_{i′} with i < i′. Then E_i ≅ E_{i′} over K̄. The natural isogeny E_i → E_{i′} has kernel C_{i′}/C_i, cyclic of order ℓ^{i′−i} > 1. Composing it with an isomorphism E_{i′} ≅ E_i gives α ∈ End_{K̄}(E_i) with cyclic kernel of order > 1. But E_i is isogenous to E, so End_{K̄}(E_i) ⊗ Q ≅ End_{K̄}(E) ⊗ Q = Q, and End_{K̄}(E_i) = Z. So α = [m] with m² = ℓ^{i′−i} > 1, and ker[m] ≅ (Z/m)² is not cyclic. Contradiction. ∎

## 3. Theorem 1

Let C ⊂ E be K-rational cyclic of order N, E non-CM, [K:Q] ≤ d. For a prime ℓ with ℓ^k ∥ N, k ≥ 1, the ℓ-part C[ℓ^∞] = (N/ℓ^k)C is K-rational and cyclic of order ℓ^k.

- **Prime support.** Its subgroup of order ℓ is K-rational. By Lemma 2.1, ℓ ≤ P(d).
- **Exponents.** If k ≥ j(ℓ), Lemma 2.2 with j = j(ℓ) gives k − j(ℓ) + 1 distinct points in X_0(ℓ^{j(ℓ)})(K). Now X_0(ℓ^{j(ℓ)})_K is smooth proper and geometrically integral of genus g_ℓ ≥ 2 (Lemma 1.1). By (U), k − j(ℓ) + 1 ≤ ack(11, g_ℓ + [K:Q] + 5) ≤ ack(11, g_ℓ + d + 5). So k ≤ k(ℓ, d). If k < j(ℓ), this holds trivially.

Hence N divides ∏_{ℓ ≤ P(d)} ℓ^{k(ℓ, d)} = N_0(d). ∎

Where each input enters: (S) only in the prime-support step, (U) only in the exponent step.

## 4. Theorem 2

Let x ∈ X_0(N) be a non-cuspidal, non-CM closed point with residue field K, [K:Q] ≤ d. Then j(x) ∉ {0, 1728} (both are CM), so by (F2) x comes from a pair (E, C) over K with C K-rational and cyclic of order N, and E is non-CM. By Theorem 1, N ∣ N_0(d). Contrapositively, if N ∤ N_0(d) every non-cuspidal point of degree ≤ d is CM. ∎

## 5. Theorem 3

Let E, E′ be non-CM over K and K-isogenous. Then Hom_{K̄}(E, E′) is a finitely generated torsion-free Z-module and Hom ⊗ Q ≅ End_{K̄}(E) ⊗ Q = Q, so Hom_{K̄}(E, E′) = Zφ_0. The group G_K acts on it by group automorphisms, since E and E′ are defined over K. So σφ_0 = ±φ_0 for each σ.

- If σφ_0 = −φ_0 for some σ, the only G_K-invariant element is 0, so Hom_K(E, E′) = 0. This contradicts K-isogeny. Hence φ_0 is defined over K and Hom_K(E, E′) = Zφ_0.
- φ_0 is cyclic. If E[m] ⊂ ker φ_0 with m > 1, then φ_0 = φ_1 ∘ [m] for some φ_1 ∈ Hom_{K̄}(E, E′), contradicting that φ_0 generates.
- ker φ_0 is a K-rational cyclic subgroup of order deg φ_0, so deg φ_0 ∣ N_0(d) by Theorem 1.

Counting. E′ ≅_K E/ker φ_0, and ker φ_0 is one of the cyclic subgroups of E of order dividing N_0(d). There are ψ(N) cyclic subgroups of order N. So the K-isogeny class has at most Σ_{N ∣ N_0(d)} ψ(N) = I(d) members up to K-isomorphism. ∎

## 6. Theorem 4 (unconditional)

Fix N. The cover j: X_0(N) → P¹_Q is a morphism of degree ψ(N) between geometrically irreducible curves (F1). By Hilbert's irreducibility theorem (cited by name, not opened), the j_0 ∈ Q whose fibre is not a single closed point of degree ψ(N) form a thin set. A thin set does not contain all of Q minus a finite set. So pick j_0 outside it, with j_0 not among the 13 rational CM j-invariants.

The fibre point has residue field K with [K:Q] = ψ(N). By (F2) it gives (E, C) over K with j(E) = j_0 non-CM and C K-rational cyclic of order N.

Hence a bound valid for all fields of degree ≤ d must allow every N with ψ(N) ≤ d. For N = 2^k we have ψ(2^k) = 3·2^{k−1}. ∎

## 7. Corollary 5 (size)

For ℓ ≤ P(d): g_ℓ ≤ 1 + ψ(ℓ^{j(ℓ)})/12 ≤ 1 + ℓ^{j(ℓ)}/6. If ℓ ≥ 576, the proof of Lemma 1.1 applies at j = 1 (x = ℓ^{1/2} ≥ 24 = 12·2), so j(ℓ) = 1 and ℓ^{j(ℓ)} = ℓ ≤ P(d). If ℓ < 576, then ℓ^{j(ℓ)} ≤ 576^{16} < P(d). In every case g_ℓ ≤ 1 + P(d).

Hence k(ℓ, d) ≤ 15 + ack(11, P(d) + d + 6) ≤ 16 + ack(11, 2P(d) + d + 6). There are at most P(d) primes ℓ ≤ P(d), each with log ℓ ≤ log P(d). So log N_0(d) ≤ P(d)·(16 + ack(11, 2P(d) + d + 6))·log P(d). As a function of d this is ack(11, ·) composed with elementary functions, so it lies in E^11. ∎

## 8. Self-check

- The chain points are distinct only for non-CM E. For CM E the chain can close up (E_i ≅ E_{i′}), and the hypothesis is genuinely needed: a CM curve over a field containing its CM field has rational isogenies of every split prime degree.
- (U) is applied to X_0(ℓ^j) base-changed to K, which is a curve over K; the count includes cusps and CM points, so it is an upper bound for the chain points.
- (S) is applied at p > c·[K:Q]⁴ only. No use is made of the clause with p ∤ disc K.
