# Evasiveness of regular-uniform graph properties for n twice an odd number

**Status of the ProofAtlas problem (Evasiveness Conjecture for Graph Properties, rank 365):** the problem remains open. We prove the following. If n = 2u with u odd, and u has a prime factor p with p² ≥ u, and p is not the base-2 Wieferich prime 1093 or any other base-2 Wieferich prime ≡ 1 (mod 4) (no other is known), then every nontrivial monotone *regular-uniform* graph property on n vertices is evasive. This removes the binomial hypothesis of the earlier theorem for these n. Examples are n = 2pq for primes p < q and n = 2p², together with every n = 2pm where m ≤ p. Among odd u ≤ 10001, 4087 of the 5000 satisfy the hypothesis.

A monotone graph property is *regular-uniform* if, for each r, it holds either for every r-regular graph on n vertices or for none. Examples are degree-sequence properties, degeneracy ≥ d, maximum average degree ≥ t, spectral radius ≥ t, and at least m edges.

## Results

| # | Statement | Status | Inputs |
|---|---|---|---|
| 1 | Reduction. Evasiveness for n = 2u, threshold 2k follows from S_I(u,k) ≠ 0 for one prime power I \| u. | KNOWN (earlier note, Lemma 2 and Lemma 4.0) | Kahn–Saks–Sturtevant; Oliver |
| 2 | 2-adic criterion. S_I(u,k) ≠ 0 for **every** odd I ∈ [3, 2u−1] when C(u−2,k−1) is odd; for I ≡ 1 (mod 4) when C(u−2,k−1) ≢ 0 (mod 4); for I ≡ 3 (mod 4) when C(u−2,k−1) − 2C(u−3,k−2) ≢ 0 (mod 4). | PROVED | Kummer |
| 3 | Mod-p criterion for every prime power q = p^b dividing u. It extends the earlier criterion, which covered q = p only. | PROVED | Lucas |
| 4 | Exact identities for the constants Δ_p, R_p and W_p (Lemma 4). | PROVED | Eisenstein's congruence for H_{(p−1)/2} |
| 5 | Suppose p \| u and p \| k, and write M = u/p − 1 and t₀ = k/p − 1. If p ≡ 3 (mod 4), then S_p(u,k) ≡ −4p(−1)^{t₀} M C(M−1,t₀) (mod p²). If p ≡ 1 (mod 4), then S_p(u,k) ≡ p²(−1)^{t₀} C(M,2) R_p [C(M−2,t₀) − C(M−2,t₀−1)] (mod p³), where R_p ≡ −8 q_p(2) (mod p). | PROVED | 4 |
| 6 | **Main theorem.** If u is odd and has a prime factor p ≥ √u with p ≡ 3 (mod 4), or p ≡ 1 (mod 4) and p not a base-2 Wieferich prime (known exception: only 1093), then S_p(u,k) ≠ 0 for every 1 ≤ k ≤ u−1. | PROVED | 3, 5 |
| 7 | Corollary. For such n = 2u, every nontrivial monotone regular-uniform property on n vertices is evasive. | PROVED | 1, 6, earlier Theorem 3 |
| 8 | Item 8 of the earlier note: for all odd u and k there is a prime power I \| u with S_I(u,k) ≠ 0. | OPEN. Items 2, 3 and 5 settle it for all but 484 odd u ≤ 20001; the earlier computation settles every u ≤ 150001. | — |
| 9 | Conjecture: for u = p^a, v_p(S_p(u,k)) = v_p(k) if p ≡ 3 (mod 4) and 2v_p(k) if p ≡ 1 (mod 4). | OPEN (checked for every prime power p^a ≤ 3000 with a ≥ 2) | — |

None of the 2026 results that this project treats as established are used. The arguments are elementary p-adic and 2-adic analysis of one coefficient.

---

## 0. Setting and the known reduction (item 1, KNOWN)

**Decision trees.** A graph property on [n] is a function h on graphs with vertex set [n] that is invariant under relabelling. The N = C(n,2) possible edges are the variables. D(h) is the least worst-case number of edge queries made by a deterministic adaptive decision tree that computes h. h is *evasive* if D(h) = N. It is *monotone increasing* if G ⊆ G′ implies h(G) ≤ h(G′), and *nontrivial* if it is not constant.

**Regular-uniform properties and the threshold.** h is regular-uniform if h takes a single value on all r-regular graphs on [n], for each r. The earlier note (Universal Engine on four ProofAtlas problems, *Evasiveness of regular-uniform monotone graph properties*, Lemma 1) shows the following for an increasing nontrivial regular-uniform h on n vertices: there is r₀ with 1 ≤ r₀ ≤ n−1 such that, for r-regular graphs, h = 1 exactly when r ≥ r₀. A decreasing h is handled by taking complements. That note also proves evasiveness when n is odd, when r₀ is odd, and when 4 | n (its Theorem 3). What remains is **n = 2u with u odd and r₀ = 2k even, where 1 ≤ k ≤ u−1.** We fix this notation throughout and put e = 2k − 1.

**The signed count.** For odd I ≥ 3 with I ≤ 2u−1, put c = (I−1)/2 and J = u − 1 − c ≥ 0, and

  S_I(u,k) = [x^e] (1−x)^{I−1} (1−x²)^J.

**Known reduction.** Let I be a prime power dividing u, with u′ = u/I. The group Γ_I = Z_{u′} × D_I acts regularly on itself, a set of 2u points. It has a normal subgroup of prime-power order with cyclic quotient. Its edge orbits have weights consisting of I ones and J twos. Two inputs are used: the Kahn–Saks–Sturtevant theorem (a nonevasive monotone property has a collapsible complex; see Miller, *Evasiveness of graph properties and topological fixed-point theorems*, arXiv 1306.0110, Theorem 2.1), and Oliver's theorem (Miller, Theorem 4.11). Together they show that if h is not evasive, then S_I(u,k) = 0 (earlier note, Lemma 2 with (★) and Lemma 4.0). So **if S_I(u,k) ≠ 0 for some prime power I | u, every nontrivial monotone regular-uniform property on 2u vertices with threshold 2k is evasive.**

The earlier note proved S_I(u,k) ≠ 0 for some prime power I | u when 3 | u, when 5 | u, when u is prime, under a mod-p criterion, and under a mod-4 criterion that needs I ≡ 3 (mod 4). It left the general case open (its item 8). The present report proves new criteria and the main theorem 6.

Notation: C(a,b) is the binomial coefficient, zero unless 0 ≤ b ≤ a; [x^m]P is the coefficient of x^m; v_p is the p-adic valuation.

---

## 1. Item 2: a 2-adic criterion valid for every I. PROVED.

**Proposition 2.** Let u ≥ 3 be odd, let 1 ≤ k ≤ u−1, and let I = 2c+1 be odd with 3 ≤ I ≤ 2u−1. Then S_I(u,k) ≠ 0 if either
(a) C(u−2, k−1) is odd (any such I); or
(b) I ≡ 1 (mod 4) and C(u−2, k−1) ≢ 0 (mod 4); or
(c) I ≡ 3 (mod 4) and C(u−2, k−1) − 2C(u−3, k−2) ≢ 0 (mod 4).

*Proof.* Put y = x². Since (1−x)² = (1+y) − 2x,

  (1−x)^{2c} = Σ_{j=0}^{c} C(c,j) (−2x)^j (1+y)^{c−j}.

The coefficient of the odd power x^e in (1−x)^{2c}(1−y)^J comes only from odd j. So

  S_I(u,k) = − Σ_{j odd} 2^j C(c,j) A_j,  where A_j = [y^{k−(j+1)/2}] (1+y)^{c−j}(1−y)^J ∈ Z.

For odd j we have C(c,j) = (c/j) C(c−1,j−1), so v_2(C(c,j)) ≥ v_2(c). Hence every term with j ≥ 3 has 2-adic valuation at least 3 + v_2(c). The j = 1 term is −2c A_1, with valuation 1 + v_2(c) + v_2(A_1). If v_2(A_1) ≤ 1, this valuation is at most 2 + v_2(c), strictly below that of every other term, so S_I(u,k) ≠ 0.

It remains to compute A_1 mod 4. Write 1 − y = (1+y) − 2y, so (1−y)^J = Σ_i C(J,i)(−2y)^i(1+y)^{J−i}. Then

  A_1 = Σ_i (−2)^i C(J,i) C(c−1+J−i, k−1−i) ≡ C(u−2,k−1) − 2J·C(u−3,k−2) (mod 4),

because c − 1 + J = u − 2. If I ≡ 1 (mod 4), then c is even and J = u − 1 − c is even, so A_1 ≡ C(u−2,k−1) (mod 4). If I ≡ 3 (mod 4), then J is odd and A_1 ≡ C(u−2,k−1) − 2C(u−3,k−2) (mod 4). In every case A_1 ≡ C(u−2,k−1) (mod 2). So under (a) A_1 is odd; under (b) and (c), A_1 ≢ 0 (mod 4). In all three cases v_2(A_1) ≤ 1, and S_I(u,k) ≠ 0. ∎

The earlier mod-4 criterion needed I ≡ 3 (mod 4) together with C(u−2,k−1) odd. Combining (a) with item 1: **if C(u−2,k−1) is odd, the property with threshold 2k is evasive (any prime power I > 1 dividing u works).**

## 2. Item 3: the mod-p criterion for prime powers. PROVED.

**Proposition 3.** Let q = p^b (b ≥ 1) be a power of an odd prime with q | u. Put u_q = u/q, c = (q−1)/2, and write e = qQ + s with 0 ≤ s ≤ q−1. Then

  S_q(u,k) ≡ 0 (mod p) if s = q−1, and S_q(u,k) ≡ ± C(u_q − 1, ⌊Q/2⌋) · C(c−1, ⌊s/2⌋) (mod p) if s ≤ q−2.

In particular S_q(u,k) ≠ 0 whenever s ≠ q−1 and both binomials are nonzero mod p. By Lucas' theorem, that means the base-p digits of ⌊Q/2⌋ are dominated by those of u_q − 1, and the base-p digits of ⌊s/2⌋ are dominated by those of (q−3)/2.

*Proof.* J = u − 1 − c = q(u_q − 1) + c, since q − 1 − c = c. Over F_p we have (1−x)^q = 1 − x^q and (1−x²)^q = 1 − x^{2q}. Hence, mod p,

  (1−x)^{q−1}(1−x²)^J = (1−x)^q · F_q(x) · (1−x²)^{q(u_q−1)} ≡ (1 − x^q)(1 − x^{2q})^{u_q − 1} F_q(x),

where F_q(x) = (1+x)(1−x²)^{c−1} = (1−x²)^c/(1−x) is an integer polynomial of degree q−2 with [x^{2i}]F_q = [x^{2i+1}]F_q = (−1)^i C(c−1,i). The factor (1−x^q)(1−x^{2q})^{u_q−1} has support in qZ, and its coefficient at x^{qQ} is ±C(u_q−1, ⌊Q/2⌋). Since F_q has degree q−2, only the multiple qQ contributes, and only when s ≤ q−2. ∎

For b = 1 this is the earlier criterion (M_p). For b ≥ 2 it is new, though the proof is the same.

## 3. Item 4: the constants. PROVED.

From now on p is an odd prime with p | u. Write u = p·u₁, with u₁ odd, M = u₁ − 1 (even), c = (p−1)/2, F(x) = (1+x)(1−x²)^{c−1} (degree p−2), and

  g(x) = ((1−x)^p − 1 + x^p)/p ∈ Z[x],  g_i = (−1)^i C(p,i)/p for 1 ≤ i ≤ p−1,  g_0 = 0.

Since C(p,i)/p = C(p−1,i−1)/i ≡ (−1)^{i−1}/i, we get **g_i ≡ −1/i (mod p)** for 1 ≤ i ≤ p−1.

Define G(y) = g(y)(1−y)^{c−1}, V(y) = g(y)²(1−y)^{c−1}, and W(x) = g(x)g(x²)F(x). Put

  Δ_p = G_{p−1} − G_c,  R_p = R_{p−1} − R_c with R_m = [y^m]V(y),  R′_p = R_{3c+1} − R_{2p−1}.

**Lemma 4.**
(a) S_p(u,k) = [x^e] (1−x)^p (1−x²)^{pM} F(x).
(b) Δ_p = (1 − (−1)^c) C(p+c−1, c)/p. So Δ_p = 0 if p ≡ 1 (mod 4), and Δ_p ≡ −4 (mod p) if p ≡ 3 (mod 4).
(c) If p ≡ 1 (mod 4), then R′_p = −R_p and R_p ≡ 4H_c ≡ −8 q_p(2) (mod p), where H_c = Σ_{j=1}^{c} 1/j and q_p(2) = (2^{p−1} − 1)/p is the Fermat quotient.
(d) If p ≡ 1 (mod 4), then [x^{2p−1}] W ≡ 0 (mod p).

*Proof.* (a) J = u − 1 − c = pM + p − 1 − c = pM + c. Also (1−x)^{p−1}(1−x²)^c = (1−x)^{p+c−1}(1+x)^c = (1−x)^p · (1−x)^{c−1}(1+x)^c = (1−x)^p F(x).

(b) pG(y) = ((1−y)^p − 1 + y^p)(1−y)^{c−1}. At m ∈ {c, p−1}, the parts −(1−y)^{c−1} (degree c−1 < c) and y^p(1−y)^{c−1} (support ≥ p) contribute nothing. So pG_m = [y^m](1−y)^{p+c−1} = (−1)^m C(p+c−1, m). With m = p−1 (even) and C(p+c−1,p−1) = C(p+c−1,c), we get pΔ_p = (1 − (−1)^c) C(p+c−1,c). Next, C(p+c−1,c)/p = (p+1)(p+2)···(p+c−1)/c! ≡ (c−1)!/c! = 1/c (mod p). Since 2c = p−1 ≡ −1, we have 1/c ≡ −2, so for odd c, Δ_p ≡ 2/c ≡ −4 (mod p).

(c) Let c be even. Expand p²V(y) = ((1−y)^p − 1 + y^p)²(1−y)^{c−1}, that is,

  p²V = (1−y)^{2p+c−1} + (1−y)^{c−1} + y^{2p}(1−y)^{c−1} − 2(1−y)^{p+c−1} + 2y^p(1−y)^{p+c−1} − 2y^p(1−y)^{c−1}.

For m ∈ {c, p−1, 3c+1, 2p−1}, the second, third and last parts vanish: they are supported in [0, c−1], in [2p, ∞) and in [p, 3c] respectively, using p + c − 1 = 3c. Hence

  p²R_m = (−1)^m [C(2p+c−1, m) − 2C(p+c−1, m)] + 2(−1)^{m−p} C(p+c−1, m−p).

Put X = C(2p+c−1, c) and Y = C(2p+c−1, p−1) = C(2p+c−1, 3c+1), the last equality because 2p+c−1−(3c+1) = p−1. Evaluating the four values gives p²R_{p−1} = Y − 2C(p+c−1,c), p²R_c = X − 2C(p+c−1,c), p²R_{3c+1} = −Y + 2C(p+c−1,c) and p²R_{2p−1} = −X + 2C(p+c−1,c). Here we use C(p+c−1, 3c+1) = C(p+c−1, 2p−1) = 0, c even, and p odd. So p²R_p = Y − X = −p²R′_p.

Now X = (2p)(2p+1)···(2p+c−1)/c! = (2p/c)Π_{j=1}^{c−1}(1 + 2p/j) ≡ (2p/c)(1 + 2pH_{c−1}) (mod p³). Also Y = (p+c+1)···(2p+c−1)/(p−1)!. Its factors are p + j for c < j ≤ p−1, then 2p, then 2p + j for 1 ≤ j ≤ c−1, so

  Y = (2p/c) Π_{j=c+1}^{p−1}(1 + p/j) Π_{j=1}^{c−1}(1 + 2p/j) ≡ (2p/c)(1 + p(H_{p−1} − H_c) + 2pH_{c−1}) (mod p³).

Hence p²R_p ≡ (2p²/c)(H_{p−1} − H_c) (mod p³). Pairing j with p − j gives H_{p−1} ≡ 0 (mod p). So R_p ≡ −2H_c/c ≡ 4H_c (mod p). Finally, H_{(p−1)/2} ≡ −2q_p(2) (mod p). This is KNOWN: Eisenstein (1850); see E. Lehmer, *On congruences involving Bernoulli numbers and the quotients of Fermat and Wilson*, Ann. of Math. 39 (1938), 350–360. So R_p ≡ −8q_p(2).

(d) Over F_p, g(x) ≡ −L(x) with L(x) = Σ_{i=1}^{p−1} x^i/i, so W ≡ L(x)L(x²)F(x). Substituting i ↦ p − i shows x^p L(1/x) ≡ −L(x), and likewise x^{2p}L(1/x²) ≡ −L(x²). A direct computation gives x^{p−2}F(1/x) = (−1)^{c−1}F(x). Multiplying, x^{4p−2}W(1/x) ≡ (−1)^{c−1}W(x), so [x^m]W ≡ (−1)^{c−1}[x^{4p−2−m}]W. At m = 2p−1 this gives [x^{2p−1}]W ≡ −[x^{2p−1}]W when c is even, so it is ≡ 0 (mod p). ∎

## 4. Item 5: the case p | k. PROVED.

**Theorem 5.** Let p be an odd prime with p | u, u₁ = u/p ≥ 3 and M = u₁ − 1. Let p | k with 1 ≤ k ≤ u−1, and put t₀ = k/p − 1, so 0 ≤ t₀ ≤ M−1.
(i) If p ≡ 3 (mod 4): S_p(u,k) ≡ −4p(−1)^{t₀} M C(M−1, t₀) (mod p²).
(ii) If p ≡ 1 (mod 4): S_p(u,k) ≡ p²(−1)^{t₀} C(M,2) R_p [C(M−2,t₀) − C(M−2,t₀−1)] (mod p³), with R_p ≡ −8q_p(2) (mod p).

*Proof.* Write e = 2k−1 = pQ + (p−1). Then Q + 1 = 2k/p is even, so Q is odd and Q = 2t₀ + 1. Put α = (1−x)^p = (1−x^p) + p g(x) and β = (1−x²)^p = (1−x^{2p}) + p g(x²). By Lemma 4(a),

  S_p(u,k) = [x^e] α β^M F = Σ_{a∈{0,1}} Σ_{r=0}^{M} p^{a+r} C(M,r) [x^e] g(x)^a (1−x^p)^{1−a} g(x²)^r (1−x^{2p})^{M−r} F(x).

Terms with a + r ≥ 3 are ≡ 0 (mod p³). We use the following support principle. If Π is a polynomial and Σ_r b_r x^{pr} has support in pZ, then [x^e](Π · Σ b_r x^{pr}) = Σ_r b_r Π_{e−pr}, and since e ≡ −1 (mod p), only coefficients Π_m with m ≡ −1 (mod p) occur. We also use the following expansions: in (1−x^{2p})^N the coefficient of x^{2pt} is (−1)^t C(N,t); in (1−x^p)(1−x^{2p})^N the coefficient of x^{p(2t)} is (−1)^t C(N,t) and that of x^{p(2t+1)} is −(−1)^t C(N,t).

- (a,r) = (0,0): Π = F has degree p−2, and no m ≡ −1 lies in [0, p−2]. Contribution 0.
- (1,0): Π = gF has degree ≤ 2p−3, so only m = p−1, which needs e − (p−1) = pQ ∈ 2pZ. That is impossible since Q is odd. Contribution 0.
- (0,1): Π = H := g(x²)F, of degree ≤ 3p−4, so m ∈ {p−1, 2p−1}, reached with r = Q and r = Q−1. Since H(x) = G(x²)(1+x), we have H_{p−1} = G_c and H_{2p−1} = G_{p−1}. The contribution is pM[(−(−1)^{t₀}C(M−1,t₀))G_c + (−1)^{t₀}C(M−1,t₀)G_{p−1}] = pM(−1)^{t₀}C(M−1,t₀)Δ_p.
- (1,1): Π = W of degree ≤ 4p−5, with the multiplier (1−x^{2p})^{M−1}. We need e − m ∈ 2pZ with m ∈ {p−1, 2p−1, 3p−1}, and only m = 2p−1 works (e − m = 2p·t₀). The contribution is p²M(−1)^{t₀}C(M−1,t₀)W_{2p−1}.
- (0,2): Π = g(x²)²F = V(x²)(1+x), of degree ≤ 5p−6, with the multiplier (1−x^p)(1−x^{2p})^{M−2}. Then m ∈ {p−1, 2p−1, 3p−1, 4p−1}, with Π_m = R_c, R_{p−1}, R_{3c+1}, R_{2p−1} respectively, reached with r = Q, Q−1, Q−2, Q−3. The multiplier coefficients are −(−1)^{t₀}C(M−2,t₀), (−1)^{t₀}C(M−2,t₀), (−1)^{t₀}C(M−2,t₀−1) and −(−1)^{t₀}C(M−2,t₀−1). The contribution is p²C(M,2)(−1)^{t₀}[C(M−2,t₀)R_p + C(M−2,t₀−1)R′_p].

So S_p(u,k) ≡ pM(−1)^{t₀}C(M−1,t₀)Δ_p + p²(−1)^{t₀}[M C(M−1,t₀)W_{2p−1} + C(M,2)(C(M−2,t₀)R_p + C(M−2,t₀−1)R′_p)] (mod p³). For (i), reduce mod p² and use Δ_p ≡ −4 (Lemma 4(b)). For (ii), Δ_p = 0 exactly, W_{2p−1} ≡ 0 (mod p) and R′_p = −R_p (Lemma 4(b), (d), (c)). ∎

**Consequences.** Under the hypotheses of Theorem 5:
(B) if p ≡ 3 (mod 4), p ∤ M and C(M−1, t₀) ≢ 0 (mod p), then v_p(S_p(u,k)) = 1, so S_p(u,k) ≠ 0;
(C) if p ≡ 1 (mod 4), q_p(2) ≢ 0 (mod p) (that is, p is not a base-2 Wieferich prime), C(M,2) ≢ 0 and C(M−2,t₀) ≢ C(M−2,t₀−1) (mod p), then v_p(S_p(u,k)) = 2, so S_p(u,k) ≠ 0.

The base-2 Wieferich primes with p ≡ 1 (mod 4) known today are just 1093. The other known base-2 Wieferich prime, 3511, is ≡ 3 (mod 4).

## 5. Item 6: the main theorem. PROVED.

**Theorem 6.** Let u ≥ 3 be odd, and let p be a prime factor of u with p² ≥ u. If p ≡ 1 (mod 4), assume also that p is not a base-2 Wieferich prime, that is, 2^{p−1} ≢ 1 (mod p²); among known primes this excludes only p = 1093. Then S_p(u,k) ≠ 0 for every 1 ≤ k ≤ u−1.

*Proof.* Write u = pu₁. Then u₁ ≤ p, u₁ is odd, and M = u₁ − 1 ≤ p − 1. If u₁ = 1, then u = p and no k ∈ [1, u−1] is divisible by p. Write e = 2k−1 = pQ + s with 0 ≤ s ≤ p−1. Then s = p−1 exactly when p | 2k, that is, when p | k.

*Case p ∤ k.* Then s ≤ p−2. Since e ≤ 2u−3 < 2pu₁, we have Q ≤ 2u₁ − 1, so ⌊Q/2⌋ ≤ u₁ − 1 = M ≤ p−1. Also ⌊s/2⌋ ≤ (p−3)/2 = c−1 < p. All entries of C(M, ⌊Q/2⌋) and C(c−1, ⌊s/2⌋) lie in [0, p−1] with lower ≤ upper, so neither is divisible by p. By Proposition 3 with q = p, S_p(u,k) ≢ 0 (mod p).

*Case p | k.* Then u₁ ≥ 3, because k ≤ u−1 < u = p when u₁ = 1. Since k is a multiple of p below u, k ≤ u − p, so t₀ = k/p − 1 ∈ [0, u₁ − 2] = [0, M−1], and 2 ≤ M ≤ p−1.
 - p ≡ 3 (mod 4): p ∤ M since 1 ≤ M ≤ p−1. Also C(M−1, t₀) ≢ 0 (mod p), since 0 ≤ t₀ ≤ M−1 < p. By (B), S_p(u,k) ≠ 0.
 - p ≡ 1 (mod 4): by hypothesis q_p(2) ≢ 0 (mod p), so R_p ≢ 0 (mod p) (Lemma 4(c)). Next, C(M,2) = M(M−1)/2 with 1 ≤ M−1 < M ≤ p−1, so it is ≢ 0. Finally, using the identity C(m,t) − C(m,t−1) = C(m+1,t)(m+1−2t)/(m+1), with m = M−2 ≥ 0, we get C(M−2,t₀) − C(M−2,t₀−1) = C(M−1,t₀)(M−1−2t₀)/(M−1). Here C(M−1,t₀) ≢ 0 (mod p) as before. The integer M−1−2t₀ is odd, because M is even, so it is nonzero, and |M−1−2t₀| ≤ M−1 < p. Hence the difference is ≢ 0 (mod p). By (C), S_p(u,k) ≠ 0. ∎

**On the hypothesis.** The Wieferich condition is used only when p ≡ 1 (mod 4). The only base-2 Wieferich primes known are 1093 and 3511 (3511 ≡ 3 (mod 4) needs no condition), and extensive computer searches have found no others. So, as far as is known, the theorem excludes only p = 1093.

## 6. Item 7: corollary. PROVED.

**Corollary 7.** Let n = 2u with u odd, and suppose u has a prime factor p with p² ≥ u that is not a base-2 Wieferich prime, when p ≡ 1 (mod 4) (among known primes this excludes only 1093). Then every nontrivial monotone regular-uniform property of graphs on n vertices is evasive. This covers, for example, n = 2pq (p < q primes), n = 2p², and n = 2pm with m ≤ p odd: n = 98, 154, 182, 238, 242, 266, 286, 322, ...

*Proof.* Pass to the increasing version, which has threshold r₀ (item 1). If r₀ is odd, apply the earlier Theorem 3(b). If r₀ = 2k, then 1 ≤ k ≤ u−1, and S_p(u,k) ≠ 0 by Theorem 6. Since p | u, the group Γ_p of item 1 applies, so the property is evasive. ∎

The earlier Theorem 4 covered n = 2u only when 3 | u, when 5 | u, when u is prime, or for each pair (u,k) under a separate binomial condition. Corollary 7 needs no condition on k. Its smallest new cases (u = 49, 77, 91, 119, 121, ...) fell under the earlier note only through its pair-by-pair computation for u ≤ 150001. The corollary also gives infinitely many n beyond that range.

## 7. Items 8–9: what remains. OPEN.

Item 8 is still open. It asks whether, for all odd u and 1 ≤ k ≤ u−1, some prime power I | u has S_I(u,k) ≠ 0. The proved criteria (Propositions 2 and 3 and the consequences (B), (C) of Theorem 5) settle every pair (u,k) for all odd u ≤ 20001 except those with u in a set of 484 values. The smallest are 343, 539, 637, 833, 847, 931, 1001, 1127, 1183, 1309, 1331. Each of these has no prime factor ≥ √u, and the failures come from Lucas obstructions in the mod-p and mod-p² criteria. (For these u the earlier modular computation still gives the finite statement up to u ≤ 150001.)

**Conjecture 9.** For u = p^a (a ≥ 1) and every 1 ≤ k ≤ u−1, v_p(S_p(u,k)) = v_p(k) if p ≡ 3 (mod 4) and v_p(S_p(u,k)) = 2v_p(k) if p ≡ 1 (mod 4). (Theorem 5 proves this when v_p(k) ≤ 1, apart from the Wieferich condition.) Conjecture 9 would settle item 8, and hence the regular-uniform class, for every n = 2p^a.

**Conjecture 9′ (stronger than item 8).** S_p(u,k) ≠ 0 for every prime p | u and every k.

---

## Enumeration-only data

These are checks, not proofs. All programs are C++17 (g++ −O2) and sit beside this report. Each finishes in under a minute at the stated sizes.

- `verify_formulas.cpp`: checks both congruences of Theorem 5, with exact signs, for p ∈ {7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43} and all odd u₁ with 3 ≤ u₁ ≤ 3p+2 and pu₁ ≤ 1500, so including u₁ > p. S_p(u,k) is computed modulo p³ by polynomial multiplication. Result: 5646 checks, 0 mismatches.
- `theoremD.cpp`: re-runs the case analysis of Theorem 6 numerically (criteria A, B, C with I = p) for every odd u ≤ 10001 with a prime factor p ≥ √u, p ≠ 1093: 0 failures. 4087 of the 5000 odd u ≤ 10001 satisfy the hypothesis of Theorem 6, and 4791 satisfy it or have 3 | u or 5 | u.
- `everyprime.cpp`: for every odd u ≤ 4001, every prime p | u (including 3 and 5) and every k, finds S_p(u,k) nonzero modulo both 10⁹+7 and 998244353: 7,895,340 tests, no zero. This supports Conjecture 9′. It also tests Conjecture 9 exactly (arithmetic mod p^E) for every prime power p^a ≤ 3000 with a ≥ 2: 23,534 values of k, no mismatch.
- `coverage.cpp`: for odd u ≤ 20001 (10⁸ pairs), counts pairs settled by the earlier criteria (3 | u, 5 | u, u prime), by Proposition 3, by (B), by (C) and by Proposition 2. 1,211,806 pairs in 484 values of u remain unsettled by the hand criteria. For u ≤ 3001 it is 16,000 pairs in 40 values of u.
- `delta.cpp`, `consts.cpp`: the constants of Lemma 4 mod p for small p. Δ_p ≡ ∓4 or 0 according to p mod 4; R_p + R′_p ≡ 0 and W_{2p−1} ≡ 0 for p ≡ 1 (mod 4); R_p ≡ −8q_p(2). These are the values that led to Lemma 4, which is proved by hand above.
- `vpall.cpp`: histograms of v_p(S_p(u,k)) over k for chosen (p, u). Valuations stay ≤ 4 for 7 ≤ p ≤ 13 and u ≤ 2401.

**Small n.** Theorem 6 is first new at n = 98. Exhaustive decision-tree computation is infeasible there (C(98,2) = 4753 variables). The exhaustive check in the earlier note (all 3^15 partial assignments for n = 6) remains the only direct decision-tree verification. The statements here concern the integer S_p(u,k), and that integer is checked directly as listed.

## Precise open questions

1. Item 8 for the 484 values of u ≤ 20001 listed by `coverage.cpp`, and in general: extend Theorem 5 to the Lucas-failure case. That case is p | C(u₁−1, ⌊Q/2⌋) with p ∤ k, where S_p ≡ 0 (mod p) for a different reason.
2. Conjecture 9 (the valuation law for u = p^a), which would give evasiveness of the regular-uniform class for all n = 2p^a.
3. Remove the Wieferich hypothesis for p ≡ 1 (mod 4) by going to order p⁴ when q_p(2) ≡ 0.
4. For general monotone properties, n = 10 is still open. Nothing here reaches beyond the regular-uniform class, because the quotient complex is a weight-threshold complex only for that class.

## Relation to earlier work

The method is that of Kahn, Saks and Sturtevant (*A topological approach to evasiveness*, Combinatorica 4 (1984)): a nonevasive monotone property has a collapsible complex, and by Oliver's theorem (*Fixed-point actions of finite groups on contractible complexes*, Comment. Math. Helv. 50 (1975)) a group with a normal p-subgroup and cyclic quotient then has a fixed-point complex of Euler characteristic 1. We cite both in the form of Miller (arXiv 1306.0110, Theorems 2.1 and 4.11). That method proves the conjecture for prime-power n and for n = 6. The general case, including n = 10 (Angel and Borja, *The evasiveness conjecture and graphs on 2p vertices*, arXiv 1603.04412, J. Graph Theory 2019), is open. The earlier note in this repository introduced the regular-uniform class and reduced it, for n ≡ 2 (mod 4), to the nonvanishing of the single coefficient S_I(u,k), which is a binary Krawtchouk value. It settled this when 3 | u, when 5 | u, when u is prime, under per-pair binomial criteria, and by computation for u ≤ 150001. The present report adds a 2-adic criterion valid for all I, a mod-p criterion for all prime powers, and, as the main new ingredient, exact second- and third-order p-adic expansions of S_p(u,k) in the case p | k. That case is exactly where all earlier criteria failed. They yield Theorem 6, which settles the regular-uniform class for every n = 2u with u having a prime factor at least √u, with no condition on the threshold. We did not find these p-adic Krawtchouk congruences in the literature we checked. The constants that appear, −4 and −8q_p(2), come from Eisenstein's congruence for H_{(p−1)/2}.
