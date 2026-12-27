# Item 8 needs a doubly exceptional prime, norm graphs push the cross-removal exponent to 1/2, and Turán's conjecture for monotone properties

## Headline

The Wieferich obstruction in Item 8 (Q1) is pushed one p-adic order further and computed exactly: if p ≡ 1 (mod 4) divides u and k and S_p(k) = 0, then p is Wieferich **and** O_p ≡ 0 (mod p²), with no condition on u or k left over. Hence 1093 settles every u it divides, and the exceptional set shrinks to u built only from primes p ≡ 1 (mod 4) satisfying two independent mod-p² conditions; heuristically there are finitely many such primes, against the infinitely many Wieferich primes expected. For the cross-removal exponent (Q4), projective norm graphs give α_k ≥ (t−1)/(2t) whenever k ≥ t + (t−1)! + 1. So α_k ≥ 1/3 for k ≥ 6, and liminf α_k ≥ 1/2. Before this, the best lower bound for every k ≥ 4 was 1/4.

## Results

| Question | What we got | Status |
|---|---|---|
| Q1 (a) | For prime p ≡ 1 (mod 4), p \| u, p \| k: U_c ≡ 2(c−1)!·(O_p − u·β_p) (mod p²), with β_p an explicit harmonic double sum | PROVED |
| Q1 (b) | β_p ≡ q_p + q_p²/2 (mod p) for every prime p ≡ 1 (mod 4) | PROVED |
| Q1 (c) | S_p(k) = 0 with p \| u, p \| k forces 2^{p−1} ≡ 1 (mod p²) and O_p ≡ 0 (mod p²). So Item 8 holds for every odd u with a prime factor that is not such a "doubly exceptional" prime | PROVED |
| Q1 (d) | p = 1093 settles every u divisible by 1093 and every k. This generalizes the source's u = 1093^a. The exceptional set is now: every prime factor of u is doubly exceptional (none is known; each exceeds 6.7·10^15) | PROVED, using one finite evaluation (O_1093 mod 1093²), on the same footing as the source |
| Q1, all u | Item 8 for every u | CONDITIONAL on: no prime p ≡ 1 (mod 4) has q_p ≡ 0 (mod p) and O_p ≡ 0 (mod p²). Unconditionally OPEN |
| Q2 | The residual pairs that non-regular Oliver groups would have to settle now lie inside the smaller exceptional set of Q1 (c) | PARTIAL (moot below 1.3·10^16; OPEN above) |
| Q3 (a) | Turán's conjecture holds for all monotone graph properties: s(f) ≥ n−1, by the Sauer–Spencer / Bollobás–Eldridge packing theorem | PROVED (classical input; very likely folklore) |
| Q3 (b) | Structure of a counterexample: a minimal-edge witness X and a minimal-non-edge witness Y with a copy of X inside Y | PROVED |
| Q3, n = 9, n ≥ 10, general bound | No hand proof of the remaining n = 9 case; no improvement on ⌊n/2⌋ | OPEN |
| Q4 (a) | α_k ≥ (t−1)/(2t) for k ≥ t + (t−1)! + 1. So α_k ≥ 1/3 (k ≥ 6), α_k ≥ 3/8 (k ≥ 11), liminf α_k ≥ 1/2 | PROVED (input: the Kollár–Rónyai–Szabó / Alon–Rónyai–Szabó norm-graph theorem and Gauss sums) |
| Q4 (b) | The spectral (mixing-lemma) method behind every known construction caps at α = 1/2 measured in N | PROVED (a limit of the method) |
| Q4, D = O(log² r + k); exact α_k | Not settled | OPEN |

---

## Q1 The exceptional u in Item 8

### Setting (from the repository note UniversalEngineTopTwentyOpenQuestions/EvasivenessSensitivityAndBoundedVCLogRank.md, "the source")

u ≥ 3 is odd, 1 ≤ k ≤ u−1, and t = u − 2k, which is odd and nonzero. M = u(u−1). For an odd I with 3 ≤ I ≤ u, c = (I−1)/2 and S_I(k) = [x^{2k−1}](1−x)^{I−1}(1−x²)^{u−1−c}. Item 8 asks: for every (u, k), is S_I(k) ≠ 0 for some prime power I | u?

T_0 = 0, T_1 = 1, T_{i+1} = 2t·T_i − λ_i·T_{i−1}, where λ_i = M − i(i−1).

We use the following statements of the source, and we rechecked each one:
- Proposition 1.2: S_I(k) = 0 ⟺ T_{(I−1)/2}(t; M) = 0, valid for 1 ≤ c ≤ u−2.
- Lemma 2.2(b): for c even, T_c = t·U_c with U_c ∈ ℤ[t², M], and U_c(0,0) = 2(c−1)!·O_p, where O_p = Σ_{j odd, 1≤j≤c−1} 1/j.
- Theorem 2.3: S_p(k) ≠ 0 unless p ≡ 1 (mod 4), q_p ≡ 0 (mod p) and p | k. Here q_p = (2^{p−1}−1)/p is the Fermat quotient.

Throughout, p ≡ 1 (mod 4) is prime, c = (p−1)/2 = 2r, r = (p−1)/4, and congruences between rationals whose denominators are prime to p are taken in ℤ_(p). Harmonic numbers are H_n = Σ_{i≤n} 1/i and H_n^{(2)} = Σ_{i≤n} 1/i².

Classical inputs (KNOWN): (L1) H_{(p−1)/2} ≡ −2q_p (mod p) and (L2) H_{⌊p/4⌋} ≡ −3q_p (mod p), both from E. Lehmer, "On congruences involving Bernoulli numbers and the quotients of Fermat and Wilson", Ann. of Math. 39 (1938) 350–360. (L3) H^{(2)}_{(p−1)/2} ≡ 0 (mod p) for p ≥ 5. Proof of (L3): Σ_{i=1}^{p−1} i^{−2} ≡ Σ_{i=1}^{p−1} i² ≡ 0, and (p−i)^{−2} ≡ i^{−2}, so this sum is ≡ 2H^{(2)}_{(p−1)/2}. Consequence (source, Lemma 2.2(b)): O_p ≡ −q_p/2 (mod p).

### 1.1 The polynomial U_c at t = 0. PROVED.

Put ν_i = i(i−1) − M = −λ_i. For odd i write T_i = V_i (even in t), and for even i write T_i = t·U_i. The recurrence splits into U_{i+1} = 2V_i + ν_i U_{i−1} (i odd) and V_{i+1} = 2t²U_i + ν_i V_{i−1} (i even), with U_0 = 0, V_1 = 1. At t = 0 this gives V_{2q+1}(0; M) = Π_{s=1}^{q} ν_{2s}, and then, by induction on r,

  D_{2r}(M) := U_{2r}(0; M) = 2 Σ_{q=0}^{r−1} Π_{s=1}^{q} ν_{2s} · Π_{s=q+1}^{r−1} ν_{2s+1}.

(Check: D_2 = 2. D_{2r+2} = 2V_{2r+1} + ν_{2r+1}D_{2r}, and the new term is q = r.) At M = 0 we have ν_i = i(i−1), so the q-th product equals (2q)!·(2r−1)!/(2q+1)!. This gives D_{2r}(0) = 2(2r−1)!·Σ_q 1/(2q+1), which is the source's value. Every index i that occurs satisfies 2 ≤ i ≤ 2r−1 < p, so each ν_i(0) is a p-adic unit, and logarithmic differentiation (dν_i/dM = −1) gives

  D'_{2r}(0) = 2(2r−1)!·β_p,  β_p := −Σ_{q=0}^{r−1} (A_q + B_q)/(2q+1),

where w_i = 1/(i(i−1)), A_q = Σ_{s=1}^{q} w_{2s} and B_q = Σ_{s=q+1}^{r−1} w_{2s+1}.

### 1.2 Theorem A (linearization mod p²). PROVED.

Let p ≡ 1 (mod 4) be prime with p | u, p | k (so u ≥ 5 and c ≤ u−2). Then

  U_c(t, M) ≡ 2(c−1)!·(O_p − u·β_p) (mod p²).

*Proof.* U_c ∈ ℤ[t², M], and p | t, p | M. So every monomial containing t² or M² is ≡ 0 (mod p²), and U_c ≡ U_c(0,0) + M·∂_M U_c(0,0) = D_c(0) + M·D'_c(0) (mod p²). Since p | u, u² ≡ 0 and M = u² − u ≡ −u (mod p²). Substitute §1.1. ∎

### 1.3 Theorem B (β_p in closed form). PROVED.

For every prime p ≡ 1 (mod 4): β_p ≡ q_p + q_p²/2 (mod p).

*Proof.* Write L(n) = Σ_{i=1}^{n} (−1)^{i+1}/i. Since w_i = 1/(i−1) − 1/i, we get A_q = Σ_{s=1}^{q}(1/(2s−1) − 1/(2s)) = L(2q) and B_q = Σ_{i=2q+2}^{2r−1} (−1)^i/i = L(2q+1) − L(c−1). Hence A_q + B_q = 2L(2q) + 1/(2q+1) − L(c−1), and with j = 2q+1,

  β_p = −2X − P_2 + L(c−1)·O_p,  X = Σ_{j odd ≤ c−1} L(j−1)/j,  P_2 = Σ_{j odd ≤ c−1} 1/j².

*Step 1: L(c−1).* The even i ≤ c−1 are i = 2s with s ≤ r−1. So L(c−1) = O_p − H_{r−1}/2. Since 4r = p−1, 1/r ≡ −4, and so H_{r−1} = H_r − 1/r ≡ −3q_p + 4 by (L2). Hence L(c−1) ≡ −q_p/2 + 3q_p/2 − 2 = q_p − 2, and L(c−1)·O_p ≡ (q_p − 2)(−q_p/2) = q_p − q_p²/2.

*Step 2: reduce X.* Split L(j−1) into its odd and even parts: X = X_oo − X_eo, where X_oo = Σ_{i<j, i,j odd ≤ c−1} 1/(ij) = (O_p² − P_2)/2 and X_eo = Σ_{j odd ≤ c−1} (1/j)·Σ_{2s<j} 1/(2s) = S/2, with S := Σ_{l=0}^{r−1} H_l/(2l+1). Hence 2X + P_2 = O_p² − S.

*Step 3: S ≡ (5/4)q_p² (mod p).* We have 2l+1 ≡ −(p−1−2l) = −2(c−l). With m = c − l, which runs over r+1, …, 2r, this gives S ≡ −½ Σ_{m=r+1}^{2r} H_{2r−m}/m = −½ Σ_{(s,m)∈R} 1/(sm), where R = {s ≥ 1, m ≥ r+1, s+m ≤ 2r}. The triangle Δ = {s, m ≥ 1, s+m ≤ 2r} is the disjoint union of R, its mirror image R' = {m ≥ 1, s ≥ r+1, s+m ≤ 2r}, and the square [1,r]² (if s, m ≤ r then s+m ≤ 2r automatically, and s, m ≥ r+1 cannot both hold). For every n, Σ_{s+m≤n} 1/(sm) = Σ_{N≤n} (1/N)Σ_{s+m=N}(1/s + 1/m) = 2Σ_{N≤n} H_{N−1}/N = 2Σ_{s<N≤n} 1/(sN) = H_n² − H_n^{(2)}, using 1/(sm) = (1/N)(1/s + 1/m) for s + m = N. With n = 2r = c, by symmetry Σ_R = Σ_{R'}, so Σ_Δ = 2Σ_R + H_r². Hence Σ_R = ½(H_c² − H_c^{(2)} − H_r²) ≡ ½(4q_p² − 0 − 9q_p²) = −(5/2)q_p², by (L1), (L3) and (L2). Hence S ≡ (5/4)q_p².

*Conclusion.* 2X + P_2 = O_p² − S ≡ q_p²/4 − 5q_p²/4 = −q_p². So β_p ≡ q_p² + q_p − q_p²/2 = q_p + q_p²/2. ∎

### 1.4 Theorem C (the residual case needs a doubly exceptional prime). PROVED.

Let u be odd, p ≡ 1 (mod 4) a prime with p | u and p | k, and 1 ≤ k ≤ u−1. If S_p(k) = 0, then q_p ≡ 0 (mod p) and O_p ≡ 0 (mod p²).

*Proof.* By Proposition 1.2 and T_c = t·U_c with t ≠ 0, S_p(k) = 0 forces U_c(t, M) = 0. Theorem A then gives O_p ≡ u·β_p (mod p²). Reducing mod p gives O_p ≡ 0, so q_p ≡ −2O_p ≡ 0 (mod p). By Theorem B, β_p ≡ 0 (mod p). Together with p | u this gives u·β_p ≡ 0 (mod p²). Hence O_p ≡ 0 (mod p²). ∎

Call p **doubly exceptional** if p ≡ 1 (mod 4), 2^{p−1} ≡ 1 (mod p²), and O_p ≡ 0 (mod p²).

**Corollary D (Item 8).** Let u be odd, and suppose u has a prime factor p that is not doubly exceptional. Then S_p(k) ≠ 0 for every 1 ≤ k ≤ u−1. So Item 8 holds for u with I = p, and by Theorem 4 of the evasiveness note (repository note UniversalEngineOnFourProofAtlasProblems/EvasivenessOfRegularUniformProperties.md), every nontrivial monotone regular-uniform property on 2u vertices is evasive.

*Proof.* If p ≡ 3 (mod 4), or if p ∤ k, use Theorem 2.3 of the source. If p ≡ 1 (mod 4) and p | k, use Theorem C. ∎

**Corollary E (p = 1093).** 1093 is not doubly exceptional, because O_{1093} ≡ 393·1093 ≢ 0 (mod 1093²). (This value is a finite exact evaluation of a sum of 273 reciprocals mod 1093². The source uses it in its Corollary 2.4, and it was recomputed here.) So every u divisible by 1093 satisfies Item 8 with I = 1093. This replaces the source's Corollary 2.4 (u = 1093^a only) by all multiples of 1093. ∎

**New exceptional set.** u is exceptional if every prime factor of u is doubly exceptional. 1093 and 3511 are the only Wieferich primes below 6.7·10^15 (Dorais–Klyve, J. Integer Sequences 14 (2011), Article 11.9.2), and 3511 ≡ 3 (mod 4). So no doubly exceptional prime is known, and any such prime exceeds 6.7·10^15. Item 8, and with it evasiveness of all nontrivial monotone regular-uniform graph properties for every n, is CONDITIONAL only on: *there is no doubly exceptional prime*.

**Remarks.**
1. *Heuristic.* Wieferich primes are expected to be infinite, since the expected count Σ 1/p diverges. Doubly exceptional primes impose two independent-looking mod-p conditions, so the expected count Σ 1/p² converges. Beyond the search bound X = 6.7·10^15 it is about 1/(X ln X), which is below 10^{−17}. The hypothesis has therefore changed from "a set expected to be infinite has no member ≡ 1 (mod 4) other than 1093" to "a set expected to be finite, and very likely empty, is empty". This is heuristic, not proof.
2. *Explicit form (not used).* A numerical fit, checked for all primes p ≡ 1 (mod 4) with 13 ≤ p ≤ 700, gives O_p ≡ −q_p/2 + p(q_p²/4 + E_{p−3}/2) (mod p²), where E_n is the n-th Euler number. This is consistent with Lehmer's mod-p² refinement of (L2). If it holds, a Wieferich p ≡ 1 (mod 4) is doubly exceptional iff q_p/p ≡ E_{p−3} (mod p). We did not prove the fit, and nothing above uses it.
3. *Why this does not yet close Item 8.* At the next order (mod p³), the terms t²·∂_{t²}U_c no longer vanish. The condition then depends on t/p mod p through a quadratic, so it cannot be discharged uniformly in k by this method.

---

## Q2 Non-regular transitive Oliver groups

Nothing new was proved about the groups themselves. The source's Propositions 2.1 and 2.2 stand. By Corollary D, the regular groups Z_{u/I} × D_I already settle every (n, k) with n = 2u, unless every prime factor of u is doubly exceptional. So the question "can non-regular Oliver groups settle the residual pairs?" has content only for such u. PARTIAL: moot below n = 1.3·10^16, and above that, OPEN on the smaller set of Q1.

---

## Q3 Turán's sensitivity conjecture for graph properties

**Definitions.** A graph property is f : {graphs on [n]} → {0,1}, invariant under relabelling vertices. s(f, G) is the number of pairs e ∈ C([n],2) with f(G ⊕ e) ≠ f(G), and s(f) = max_G s(f, G). Conjecture (Turán): s(f) ≥ n−1 for every nonconstant f. "Has an isolated vertex" shows the bound is tight.

**Input (KNOWN, packing theorem).** If G and H are graphs on n ≥ 2 vertices with |E(G)| ≤ n−2 and |E(H)| ≤ n−2, then they pack: some relabelling π has π(G) and H edge-disjoint. Sources: N. Sauer and J. Spencer, "Edge disjoint placement of graphs", J. Combin. Theory Ser. B 25 (1978) 295–302; B. Bollobás and S. E. Eldridge, "Packings of graphs and applications to computational complexity", J. Combin. Theory Ser. B 25 (1978) 105–124. We did not check theorem numbering. The bound n−2 is sharp: the star K_{1,n−1} does not pack with a perfect matching.

**Theorem 3.1 (monotone properties).** Every nonconstant monotone graph property has s(f) ≥ n−1. PROVED.

*Proof.* Replacing f by 1 − f, or by G ↦ f(Ḡ), changes neither sensitivity nor monotonicity type, so we may assume f is increasing, f(∅) = 0 and f(K_n) = 1. Let X be an inclusion-minimal graph with f(X) = 1. Then f(X − e) = 0 for each edge e of X, so s(f, X) ≥ |E(X)|. Let Y be an inclusion-maximal graph with f(Y) = 0. Then f(Y + e) = 1 for each non-edge e, so s(f, Y) ≥ |E(Ȳ)|. If both counts are ≤ n−2, then X and Ȳ pack: π(X) ⊆ Y for some π. By monotonicity 1 = f(π(X)) ≤ f(Y) = 0, a contradiction. ∎

We expect this to be known, since Bollobás–Eldridge introduced packing for exactly this kind of complexity question. We record it because the source does not state it. Note that for monotone f, s(f) equals the certificate complexity, and the proof shows max(min-term size, max-term size) ≥ n−1.

**Proposition 3.2 (shape of a counterexample).** Suppose f is nonconstant with s(f) ≤ n−2, normalized so that f(∅) = 0. Let m_0 = min{|E(G)| : f(G) = 1} and m_1 = min{|E(Ḡ)| : f(G) ≠ f(K_n)}. Then m_0, m_1 ≤ n−2. Moreover there are graphs X ⊆ Y with |E(X)| = m_0, f(X) = 1, |E(Ȳ)| = m_1 and f(Y) ≠ f(K_n). If f(K_n) = 1, then f(X) = 1 > 0 = f(Y) with X ⊆ Y, so f is not monotone. PROVED.

*Proof.* Every graph with fewer than m_0 edges has value 0, so all m_0 edges of a minimizer X are sensitive. Symmetrically, all m_1 non-edges of a minimizer Y are sensitive. Then pack X with Ȳ as in Theorem 3.1. ∎

**n = 9, n ≥ 10, and the general bound.** OPEN here. The single remaining 9-vertex case of the source (its candidate 221, a 7-edge minimal witness) has no hand proof, and the rules exclude closing it by search. We did not improve ⌊n/2⌋ (Karpas, arXiv 1609.05320) or the unrefereed ⌈(2n−10)/3⌉ (Alhamdan, Hexagon 2612.04468).

---

## Q4 Cross-removal exponent and D = O(log² r + k)

**Definitions (from the repository note UniversalEngineOnFourProofAtlasProblems/LogRankWithoutSignedIdentitySubmatrices.md, "the log-rank note").** For a 0/1 matrix M, μ_1(M) is the largest k such that the identity I_k is a submatrix. δ_k(r) is the largest δ such that every M with μ_1(M) < k and rank ≤ r has a monochromatic rectangle A' × B' with |A'| ≥ δ|A| and |B'| ≥ δ|B|. α_k is the exponent with δ_k(r) = r^{−α_k + o(1)} (we use the lim inf / lim sup bounds below). The log-rank note's Lemma 2 gives α_k ≤ k−1. The source gives α_3 ≥ 1/6 and α_k ≥ 1/4 for k ≥ 4, and α_k = 0 for k ≤ 2.

### Theorem 4.1 (norm-graph lower bound). PROVED.

Let t ≥ 2 and k ≥ t + (t−1)! + 1. Then δ_k(r) ≤ 4(r−1)^{−(t−1)/(2t)} for infinitely many r → ∞. Hence α_k ≥ (t−1)/(2t). In particular α_k ≥ 1/4 for k ≥ 4 (t = 2), α_k ≥ 1/3 for k ≥ 6 (t = 3), α_k ≥ 3/8 for k ≥ 11 (t = 4), α_k ≥ 2/5 for k ≥ 30 (t = 5), and liminf_{k→∞} α_k ≥ 1/2.

*Construction.* Let q be a prime power, Q = q^{t−1}, and 𝒩 : F_Q → F_q the norm, 𝒩(X) = X^{(Q−1)/(q−1)}. Let Γ = F_Q × F_q^* (the additive group times the multiplicative group), an abelian group of order N = Q(q−1). Let S = {(X, 𝒩(X)) : X ∈ F_Q^*}, of size d = Q−1. Define Z(g, h) = 1_S(g·h), that is, Z((A,a),(B,b)) = 1 iff 𝒩(A+B) = ab. (A+B = 0 is impossible, since 𝒩(0) = 0 ≠ ab.) This is the bipartite form of the projective norm graph. Put G = J − Z, an N × N 0/1 matrix.

**Input 1 (KNOWN).** Any t distinct rows of Z have at most (t−1)! common columns with entry 1. This is J. Kollár, L. Rónyai, T. Szabó, "Norm-graphs and bipartite Turán numbers", Combinatorica 16 (1996) 399–406, and N. Alon, L. Rónyai, T. Szabó, "Norm-graphs: variations and applications", J. Combin. Theory Ser. B 76 (1999) 280–290, Theorem 3.3 (projective norm graphs are K_{t,(t−1)!+1}-free). Their argument counts the solutions (X, x) of the system 𝒩(D_i + X) = d_i·x for t distinct (D_i, d_i). It never uses (X, x) ≠ (D_i, d_i), so it applies verbatim to the bipartite matrix Z.

**Input 2 (KNOWN).** Gauss sums: for a nontrivial additive character ψ and a nontrivial multiplicative character Φ of F_Q, |Σ_{X≠0} ψ(X)Φ(X)| = √Q.

*Step 1: μ_1(G) < k.* Suppose I_k is a submatrix of G, on rows a_1..a_k and columns b_1..b_k. Then Z(a_i, b_j) = 1 for all i ≠ j. The t distinct rows a_1..a_t then have the k−t distinct columns b_{t+1}..b_k as common 1-columns, so k − t ≤ (t−1)! by Input 1. This contradicts k ≥ t + (t−1)! + 1.

*Step 2: spectrum.* For a character χ of Γ, (Zχ)(g) = Σ_h 1_S(gh)χ(h) = χ̄(g)·ŝ(χ), where ŝ(χ) = Σ_{s∈S} χ(s). So Z²χ = |ŝ(χ)|²χ, and the singular values of Z are the |ŝ(χ)|. Write χ = ψ_α ⊗ φ, with ψ_α(X) = ψ(αX) and φ a character of F_q^*. Then ŝ(χ) = Σ_{X≠0} ψ(αX)·(φ∘𝒩)(X). The norm maps F_Q^* onto F_q^*, so φ∘𝒩 is nontrivial iff φ is. The four cases are:
- (α, φ) = (0, 1): d.
- α = 0, φ ≠ 1: 0.
- α ≠ 0, φ = 1: −1.
- α ≠ 0, φ ≠ 1: absolute value √Q, by Input 2.

So Z·𝟙 = d·𝟙, Z is symmetric and maps 𝟙^⊥ to itself, and ‖Z|_{𝟙^⊥}‖ ≤ λ := q^{(t−1)/2}. The rank of Z is N − (q−2), so rk G ≥ N − q + 1 → ∞, and rk G ≤ N + 1.

*Step 3: homogeneous rectangles are small.* Let A' × B' be monochromatic in G.
- If it is all-ones in G, then Z vanishes on it. Write 𝟙_{A'} = (|A'|/N)𝟙 + v and 𝟙_{B'} = (|B'|/N)𝟙 + w with v, w ⊥ 𝟙. Then 0 = 𝟙_{A'}^T Z 𝟙_{B'} = d|A'||B'|/N + v^T Z w, and |v^T Z w| ≤ λ‖v‖‖w‖ ≤ λ√(|A'||B'|). So min(|A'|, |B'|) ≤ √(|A'||B'|) ≤ Nλ/d.
- If it is all-zero in G, then Z is all-ones on it, so by Input 1, |A'| ≤ t−1 or |B'| ≤ (t−1)!.

Since Q/(Q−1) ≤ 2 and q−1 ≥ q/2, we get Nλ/d ≤ 2q·q^{(t−1)/2}. Hence the relative size min(|A'|,|B'|)/N ≤ max(4q^{−(t−1)/2}, (t−1)!/N). The first term dominates for large q. With N ≤ q^t, that is q ≥ N^{1/t}, this is ≤ 4N^{−(t−1)/(2t)} ≤ 4(r−1)^{−(t−1)/(2t)}, where r = rk G ≤ N+1. Letting q → ∞ through prime powers gives the claim. ∎

For t = 2 (Q = q and 𝒩 the identity), this is the Erdős–Rényi type graph and recovers the source's α_k ≥ 1/4 for k ≥ 4. For t ≥ 3 the bound is new. For k = 3 and k = 5 the source's bounds 1/6 and 1/4 remain the best we have.

### Proposition 4.2 (limit of the spectral method). PROVED.

Let Z be an N × N 0/1 matrix in which every row and every column has d ones, with 1 ≤ d ≤ N/2. Let λ be its largest singular value on 𝟙^⊥. Then the mixing bound of Step 3 can certify no bound better than Nλ/d ≥ √N for the min side. So, measured in N, this method cannot give an exponent above 1/2.

*Proof.* Z𝟙 = d𝟙 and Z^T𝟙 = d𝟙, so d is a singular value with singular vectors 𝟙/√N. The squares of the singular values sum to trace(ZZ^T) = Nd. So (N−1)λ² ≥ Nd − d², which gives λ² ≥ d(N−d)/N. Hence Nλ/d ≥ √(N(N−d)/d) ≥ √N when d ≤ N/2. ∎

Theorem 4.1 attains this cap up to the factor q^{1/2} as t → ∞. Whether a non-spectral argument, or a construction not of the form J − Z, gives α_k > 1/2 is OPEN.

### D = O(log² r + k) and the exact α_k

OPEN. The bounds now stand at (t−1)/(2t) ≤ α_k ≤ k−1 for k ≥ t + (t−1)! + 1, 1/6 ≤ α_3 ≤ 2, and 1/4 ≤ α_4, α_5. Theorem 4.1 is consistent with D = O(log² r + k): a polynomial loss r^{−O(1)} uniform in k would suffice for that statement. Our constructions show only that the loss is at least r^{−1/2+o(1)} for large k. They do not separate r^{−O(1)} from r^{−Θ(k)}.

---

## What is new relative to the sources

- Q1: the mod-p² linearization (Theorem A). The closed form β_p ≡ q_p + q_p²/2 (Theorem B, via a lattice-point decomposition of quarter-range harmonic double sums). The k-independent and u-independent obstruction O_p ≡ 0 (mod p²) (Theorem C).
- Q1: Item 8 for every u divisible by 1093 (previously u = 1093^a only). The exceptional set is reduced to doubly exceptional primes.
- Q3: Turán's conjecture for monotone graph properties via packing (stated; probably folklore), and the packing structure of any counterexample.
- Q4: α_k ≥ (t−1)/(2t) for k ≥ t + (t−1)! + 1 (norm graphs). This is new for every k ≥ 6, and liminf α_k ≥ 1/2. The spectral method cannot exceed 1/2.

## Sanity checks (C++17, g++ -O2; none is used in a proof)

- `q1_padic.cpp lift 1093 41` and `lift 13 301`: for u = p·u′ and every k ≡ 0 (mod p), U_c(t, M) mod p² equals U_c(0,0) + M·∂_M U_c(0,0). There were 420 and 22,650 checks, with no mismatch (Theorem A). For p = 1093 it prints ∂_M U_c(0,0) ≡ 0 (mod 1093) and U_c(0,0) ≡ 799·1093 (mod 1093²), consistent with Theorems B and C and with O_{1093} ≡ 393·1093.
- `q1_reduce.cpp 20000`: for all 1,125 primes p ≡ 1 (mod 4) up to 20,000, the recurrence value of β_p agrees with −2X − P_2 + L(c−1)·O_p, with q_p + q_p²/2, and with S ≡ (5/4)q_p². No mismatches.
- `q1_euler.cpp`: the fit in Remark 2 (unique small-rational fit over 58 primes).
- `normgraph_check.cpp q` (t = 3, q = 3, 5, 7): Z is (q²−1)-regular, and any 3 distinct rows have at most 2 = (t−1)! common 1-columns (Input 1).

## Questions that remain open

1. (Q1) Is there a prime p ≡ 1 (mod 4) with 2^{p−1} ≡ 1 (mod p²) and O_p ≡ 0 (mod p²)? If none exists, Item 8 holds for every odd u. Independently: for such a p, with p | u and p | k, can T_{(p−1)/2}(u−2k; u(u−1)) vanish? The next order (mod p³) depends on (u−2k)/p mod p.
2. (Q2) For u all of whose prime factors are doubly exceptional, does some non-regular transitive Oliver group give S_Γ(2k) ≠ 0?
3. (Q3) Turán's conjecture for general (non-monotone) graph properties: the last 9-vertex case by hand, any n ≥ 10, and any bound better than ⌊n/2⌋.
4. (Q4) On μ_1 < k, is D = O(log² r + k)? What is α_k exactly? Is α_k bounded as k → ∞, or even ≤ 1/2 + o(1)? Can α_3 > 1/6 or α_4, α_5 > 1/4?
