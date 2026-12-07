# A window with no long solutions, in S¹₂

> **Status.** Informal written proofs, self-checked, for review. Part of [Bounded arithmetic proves NP = D](README.md).

Nothing about elliptic curves is cited. The curve is t² = s⁴ − 2d⁴, another form of y² = x³ + 8x. Its group law has no exceptional cases, and the descent is the classical one for x⁴ − 2y⁴ = z² (Lagrange; from memory).

|x| is binary length (|0| = 0, so 2^{|x|−1} ≤ x < 2^{|x|} for x ≥ 1).

## 1. The theorem

For naturals V ≥ 1 and s, d, t, s′, d′, α, β, α′, β′, k, l let **D** be the system

- (D1) s⁴ = t² + 2d⁴
- (D2) αs = βd + 1
- (D3) X⁴ + Y⁴ + Z⁴ = 2(X²Y² + Y²Z² + Z²X²), where X = 7dss′, Y = 6ts′, Z = d′(9s² + 8d²)
- (D4) α′s′ = β′d′ + 1
- (D5) Vs + k = s′ and s′ + l = 15Vs

Write **W = s**, and D(V,W,r) with r the other unknowns. The equations p_i = q_i have natural coefficients, so D is the single equation Σ(p_i² + q_i²) = Σ 2p_iq_i over N. There are no four squares.

**Theorem.** S¹₂ proves, for all V ≥ 1:
1. (existence) there are W, r with D(V,W,r);
2. (both bounds, for every solution of any size) if D(V,W,r) then **|V|²/32 ≤ |W| ≤ (|V|+2)²**.

**Corollary.** S¹₂ proves: if V ≥ 256, D(V,W,r), A ≥ V, and (u, t₁) is a Pell pair at A of index j with t₁ ≤ W, then j < A − 2.

*Proof.* t₁ ≥ (A−1)^j ≥ 2^j, so j < |t₁| ≤ |W| ≤ (|V|+2)². With k = |V| ≥ 9, (k+2)² < 2^{k−1} − 2 ≤ V − 2 (for k = 9: 121 < 254; from k to k+1 the left side grows by 2k+5 and the right side by 2^{k−1}; this is an induction on a length). ∎ (That j exists, with t₁ ≥ (A−1)^j, is Lemma 2.1 of [Core.md](Core.md).)

## 2. Conventions in S¹₂

We use S¹₂ with symbols for polynomial-time functions (PV functions) and their defining equations. This is a conservative extension with LIND for Σᵇ₁ formulas in the new language: induction up to |v|, hence also up to any fixed polynomial in |v|. Standard facts:

- **(gcd)** The extended Euclidean algorithm is a PV function and S¹₂ proves it correct: gcd(a,b) = xa + yb with integers x, y. Hence: c | ab, gcd(c,a) = 1 ⇒ c | b; numbers coprime to c are closed under product; gcd(x²,y²) = gcd(x,y)² (divide by g = gcd(x,y); x/g and y/g are coprime, hence so are their squares); every fraction has a unique lowest form; a rational whose square is an integer is an integer.
- **(sq)** If α, β > 0 are coprime and αβ = e², then α = gcd(α,e)². *Proof.* gcd(α,e)² = gcd(α²,e²) = gcd(α²,αβ) = α·gcd(α,β) = α. Consequently, **(4th)** if αβ = e⁴, α, β > 0 coprime, then α = a⁴, β = b⁴, ab = e. (By (sq) α = a₁², β = b₁² with a₁b₁ = e², a₁, b₁ coprime; repeat.) The roots are gcds, so they are PV functions.
- No prime factorization is used. "3 ∣ x", "7 ∣ x" and residues mod 16 concern fixed numerals.

For a model M of S¹₂ let K be the fraction field of its integers: an ordered field. "Rational" means element of K.

## 3. The group

J(K) = {(z,w) ∈ K² : w² = 1 − 2z⁴}. Put

(z₁,w₁) + (z₂,w₂) = ( (z₁w₂ + z₂w₁)/Δ , [(1 − 2z₁²z₂²)w₁w₂ − 4z₁z₂(z₁² + z₂²)]/Δ² ), Δ = 1 + 2z₁²z₂² ≥ 1.

**Lemma 1.** S¹₂ proves that this is an abelian group with zero O = (0,1) and −(z,w) = (−z,w). Put T = (0,−1). Then (z,w) + T = (−z,−w), 2T = O, and if two points have the same z, they are S and one of S, T − S.

*Proof.* Closure, commutativity and associativity become, after clearing the positive denominators, one fixed universal sentence in the language of ordered rings. If it holds in R, it holds in all real closed fields (Tarski), so in all ordered fields (each lies in its real closure), so by completeness it is provable from the ordered-field axioms, and so S¹₂ proves it for K. The same goes for the inverse: (1−2z⁴)w² + 8z⁴ = (1−2z⁴)² + 8z⁴ = (1+2z⁴)². The statements about T are immediate; the last holds because w is determined by z up to sign and T − (z,w) = (z,−w).

*The sentence holds in R.* Let f solve f″ = −4f³, f(0) = 0, f′(0) = 1. Then f′² + 2f⁴ = 1, so f exists on all of R. The oval w² + 2z⁴ = 1 is compact and connected, and the vector field (w, −4z³) has no zero on it; so u ↦ (f(u), f′(u)) maps R onto J(R). It is enough to see that f(u+v), f′(u+v) are given by the formulas: then J(R) is R modulo the periods.

Fix c = u+v and let u vary; z₁ = f(u), w₁ = f′(u), z₂ = f(c−u), w₂ = f′(c−u). Let N₀ = z₁w₂ + z₂w₁. Then z₁˙ = w₁, w₁˙ = −4z₁³, z₂˙ = −w₂, w₂˙ = 4z₂³, so N₀˙ = 4z₁z₂(z₂² − z₁²) and Δ˙ = 4z₁z₂(z₂w₁ − z₁w₂). Hence
N₀˙Δ − N₀Δ˙ = 4z₁z₂[(z₂² − z₁²)(1 + 2z₁²z₂²) − (z₂²w₁² − z₁²w₂²)] = 0,
since z₂²w₁² − z₁²w₂² = z₂² − z₁² − 2z₁⁴z₂² + 2z₁²z₂⁴ = (z₂² − z₁²)(1 + 2z₁²z₂²). So N₀/Δ is constant, equal to its value f(c) at u = 0. For f′(u+v), differentiate N₀/Δ in u with v fixed: the numerator over Δ² is
(w₁w₂ − 4z₁³z₂)(1 + 2z₁²z₂²) − (z₁w₂ + z₂w₁)·4z₁z₂²w₁ = w₁w₂(1 − 2z₁²z₂²) − 4z₁³z₂ − 8z₁⁵z₂³ − 4z₁z₂³w₁²,
and w₁² = 1 − 2z₁⁴ turns this into the stated numerator. ∎

**Triples.** Every S ∈ J(K) is uniquely (d/s, t/s²) with integers s ≥ 1, gcd(s,d) = 1 and t² = s⁴ − 2d⁴ (t = ws² is an integer, because its square is). Write S = (s,d,t) and s(S) = s. Put S ≈ S′ if S′ ∈ {±S, ±S+T}, that is, if s = s′ and |d| = |d′|. In particular s(·) respects ≈. Let **G = (3,2,7)** = (2/3, 7/9).

**Lemma 2.** If (s,d,t) is a triple, then s and t are odd, d is even, gcd(s,t) = gcd(d,t) = 1.
*Proof.* If s is even, d is odd and t² ≡ −2 mod 16: impossible. So s and t are odd. If d were odd, t² ≡ 1 − 2 = −1 mod 16: impossible. A common divisor c of s, t is odd, coprime to d, and divides 2d⁴; so c = 1. A common divisor of d, t divides s⁴ and is coprime to s; so it is 1. ∎

## 4. Heights: s(S+G)·s(S−G) against s(S)²

**Lemma 3.** For every triple S = (s,d,t): **3s² ≤ s(S+G)·s(S−G) ≤ 15s².**

*Proof.* Let F = 9s² + 8d² and n± = 7ds ± 6t. By the addition formula z(S±G) = n±/F. So s(S±G) = F/g± with g± = gcd(F, n±). Moreover
n₊n₋ = 49d²s² − 36t² = −36s⁴ + 49s²d² + 72d⁴ = −F(4s² − 9d²).

- *F divides g₊g₋:* write g₊ = xF + yn₊ and g₋ = x′F + y′n₋; mod F the product is yy′n₊n₋ ≡ 0.
- *g₊g₋ divides 3F:* let γ = gcd(g₊,g₋). Both g± divide F, so g₊g₋/γ divides F, and it remains to see γ | 3. γ divides n₊+n₋ = 14ds, n₊−n₋ = 12t, and F. F is odd and gcd(F,s) = gcd(8d²,s) = 1. So γ | 7d and γ | 3t, so γ | gcd(21d, 21t) = 21. And 7 ∤ F: F ≡ 2s² + d² mod 7, and −2 is not a square mod 7, so 7 | F would give 7 | s and 7 | d. So γ | 3.

Hence s(S+G)s(S−G) = F²/(g₊g₋) lies between F/3 and F. Finally F ≥ 9s², and F ≤ 15s² because 64d⁴ ≤ 32s⁴ ≤ 36s⁴, i.e. 8d² ≤ 6s². ∎

**Lemma 4 (multiples).** S¹₂ proves: for every v and all N ≤ |v| the triples NG = (s_N, d_N, t_N) exist (as a PV function of N and v), with s₀ = 1, s₁ = 3 and
(a) 3s_N² ≤ s_{N−1}s_{N+1} ≤ 15s_N² (1 ≤ N < |v|);
(b) 3^{N+1}s_N ≤ s_{N+1} ≤ 3·15^N s_N (0 ≤ N < |v|);
(c) 3^{N(N+1)/2} ≤ s_N ≤ 3^N·15^{N(N−1)/2} < 2^{2N²} for N ≥ 1.
With (−N)G = −(NG), M ↦ MG is additive.

*Proof.* Induction on N ≤ |v| for the Σᵇ₁ statement "there is a code, below a fixed term in v, of triples S₀,…,S_N with S₀ = O, S_{i+1} = S_i + G, and (a), (b), (c) as far as they apply". Step: S_{N+1} = S_N + G and S_N − G = S_{N−1}, so (a) is Lemma 3; dividing (a) by s_{N−1}s_N, s_{N+1}/s_N is between 3 and 15 times s_N/s_{N−1}, which gives (b); multiplying, (c) (and 3·15^{N−1}·… : 3^N15^{N(N−1)/2} < 4^N·16^{N(N−1)/2} = 2^{2N²}). The bound (c) is what keeps the code below 2^{O(|v|³)}, a term in v. Additivity (used only for MG + MG ± G, M in Log): induction on the length parameter, by the group laws. ∎

## 5. Descent: every point is ≈ NG

**Lemma 5 (halving).** There is a PV function S ↦ S° and S¹₂ proves: for every S ∈ J(K) there are δ ∈ {0,1} and X ≈ S° with
S ≈ 2X + δG and s(S°)² ≤ 3s(S).

*Proof.* If d = 0, then s = 1, S ≈ O; take S° = O. Otherwise, replacing S by a point ≈ S, let d, t > 0 (t is odd, so ≠ 0). By Lemma 2 d = 2e.

*First step.* (s²−t)(s²+t) = 2d⁴ = 32e⁴. Both factors are even and positive; their halves have sum s² and difference t, so they are coprime, and one of them is odd as s² is odd. Their product is 8e⁴, so the even one is divisible by 8: the halves are α₁ and 8β₁ with α₁, β₁ coprime and α₁β₁ = e⁴. By (4th) α₁ = m⁴, β₁ = n⁴, mn = e, with m odd. Adding and subtracting: s² = m⁴ + 8n⁴, ±t = m⁴ − 8n⁴.

*Second step.* (s−m²)(s+m²) = 8n⁴ with n > 0; m, s are odd and coprime (a common divisor is odd, coprime to n because it divides m, and divides 8n⁴). So the halves of the factors are positive, coprime, with product 2n⁴ and odd sum s: they are u⁴ and 2v⁴ with u odd, uv = n. So
**s = u⁴ + 2v⁴, m² = ε(u⁴ − 2v⁴) with ε = ±1, d = 2mn = 2uvm.**

*Case ε = 1.* X = (u, v, m) is a triple of J(K), and z(2X) = 2zw/(1+2z⁴) = 2uvm/(u⁴+2v⁴) = d/s. By Lemma 1 2X ∈ {S, T−S}, so S ≈ 2X. Take S° = X, δ = 0; s(X)² = u² ≤ s.

*Case ε = −1.* Write a = u², b = v², p = uv (p² = ab), so m² = 2b² − a², s = a² + 2b², d = 2pm. Put
A = p − m, B = a + 2b, C = 4p(a+b) − (a−2b)m, X = (A/B, C/B²).

(i) *X ∈ J(K)*, i.e. C² = B⁴ − 2A⁴. Both sides equal
(−a⁴ + 20a³b + 30a²b² + 8ab³ + 8b⁴) + 8pm(−a² + ab + 2b²).
[With E = −a²+ab+2b²: A² = E − 2pm, A⁴ = (a⁴ − 6a³b − 3a²b² + 12ab³ + 4b⁴) − 4E·pm, B⁴ = a⁴ + 8a³b + 24a²b² + 32ab³ + 16b⁴.]

(ii) Let t* = a⁴ − 12a²b² + 4b⁴ = m⁴ − 8n⁴ = ±t and S* = (s, d, t*) ≈ S. *Claim: z(2X) = −z(S*+G).* Since z(2X) = 2ABC/(B⁴+2A⁴) and z(S*+G) = (7ds+6t*)/F, this says
2ABC·F = −(7ds + 6t*)(B⁴ + 2A⁴).
Here, using p² = ab and m² = 2b² − a²,
 ABC = (−a⁴ + 4a³b + 18a²b² + 8ab³ − 8b⁴) − pm(5a² + 12ab + 4b²),
 F = 9a⁴ − 32a³b + 36a²b² + 64ab³ + 36b⁴,
 7ds + 6t* = (6a⁴ − 72a²b² + 24b⁴) + 14pm(a² + 2b²),
 B⁴ + 2A⁴ = (3a⁴ − 4a³b + 18a²b² + 56ab³ + 24b⁴) − 8pm·E.
Half of either side has rational part, by coefficients of a⁸, a⁷b, …, b⁸,
 −9, 68, −2, −424, 540, 1840, 872, −224, −288,
and coefficient of pm, by a⁶, a⁵b, …, b⁶,
 −45, 52, 168, −624, −1092, −688, −144.

So 2X and −(S*+G) have the same z; by Lemma 1, 2X = −(S*+G) or 2X = T + S* + G. In the first case S* = −(2X+G). In the second S* = −(2(−X)+G) + T. So S ≈ 2X′ + G with X′ = X or −X. Take S° = X, δ = 1. The reduced denominator s(X) divides B = u²+2v², and (u²+2v²)² ≤ 3(u⁴+2v⁴) = 3s, since the difference is 2(u²−v²)². ∎

*Where (ii) comes from:* over K(i), X is [−i](U − U₀) with U = (v/u, im/u²), U₀ = (1, i), S* = [−i]2U. The proof does not use this. No class is ever excluded by a local argument beyond congruences mod 16.

**Proposition 6.** S¹₂ proves: for every S ∈ J(K) there is N < 4|s(S)| with S ≈ NG.

*Proof.* Let s = s(S), k = ||s||, so |s| < 2^k ≤ 2|s|. Let S₀ = S and S_{i+1} = S_i° for i < k (a PV sequence: s(S_i) ≤ max(3,s) by Lemma 5, so all the numbers are short). Let σ_i = s(S_i). By induction on i ≤ k (an open formula in PV functions; numbers of O(|s|²) bits),
σ_i^{2^i} ≤ 3^{2^i − 1}·s:
indeed σ_{i+1}^{2^{i+1}} ≤ (3σ_i)^{2^i} ≤ 3^{2^i}·3^{2^i−1}·s. At i = k, s < 2^{2^k}, so σ_k^{2^k} < 6^{2^k} and σ_k ≤ 5. As σ_k is odd, it is 1, 3 or 5; with d even, coprime to σ_k, 2d⁴ ≤ σ_k⁴: σ_k = 1 gives d = 0, σ_k = 3 gives |d| = 2, σ_k = 5 gives |d| = 2 or 4 and t² = 593 or 113, impossible. So S_k ≈ M_kG with M_k ∈ {0,1}.

Go back: if S_{i+1} ≈ MG, Lemma 5 gives S_i ≈ 2X + δG with X ≈ MG, so 2X = ±2MG and S_i ≈ (2M ± δ)G; let M_i = 2M + δ or |2M − δ|, whichever works. So M_i is a PV function, "S_i ≈ M_iG" is proved by induction on k − i (an open PV formula), and M_i ≤ 2M_{i+1} + 1. Hence N = M₀ ≤ 2^{k+1} − 1 < 4|s|. (All M_i < 4|s|, so M_iG exists by Lemma 4.) ∎

## 6. Proof of the Theorem

**What (D3) says.** X⁴+Y⁴+Z⁴ − 2(X²Y²+Y²Z²+Z²X²) = −(X+Y+Z)(X+Y−Z)(X−Y+Z)(−X+Y+Z). In D, s, s′ ≥ 1 by (D2), (D4); (s,d,t) is a triple S; t ≥ 1 by Lemma 2; so Y > 0, and (D3) holds iff Z = X+Y or Z = |X−Y|, i.e. iff d′/s′ = |z(S+G)| or |z(S−G)|. By (D4) the fraction is in lowest terms, so **(D3) and (D4) say: s′ = s(S+G) or s′ = s(S−G), with the matching d′.**

**Existence.** Let N ≥ 0 be least with s_{N+1} ≥ V·s_N. It exists and N ≤ |V|, since s_{N+1} ≥ 3^{N+1}s_N (least elements of open PV predicates below |V| come from LIND). Then s_{N+1} ≤ 15V·s_N: for N = 0, 3 ≤ 15V; for N ≥ 1, s_N < V·s_{N−1} by minimality, and s_{N+1} ≤ 15s_N·(s_N/s_{N−1}) < 15V·s_N. Let s = s_N, d = |d_N|, t = |t_N|, s′ = s_{N+1}, d′ = |d_{N+1}|. (NG and the point (s,d,t) are ≈, so (N+1)G is ≈ one of (s,d,t) ± G; this gives (D3).) For (D2): if d = 0, then s = 1, take α = 1, β = 0; if d ≥ 1, take α ∈ [1,d] inverse to s mod d. Likewise (D4).

**Bounds.** Let D hold. By Proposition 6 S ≈ NG with N ≥ 0 in Log. So s = s_N and s′ ∈ {s_{N+1}, s_{|N−1|}}. If N ≥ 1 and s′ = s_{N−1}, then s′ < s ≤ Vs, against (D5). So s′ = s_{N+1} (if N = 0, both are s₁), and
V ≤ s_{N+1}/s_N ≤ 15V.

*Upper.* 3^{N+1} ≤ 15V < 2^{|V|+4} by Lemma 4(b). As 3² > 2³, 3(N+1) < 2(|V|+4), so 3N ≤ 2(|V|+2). If N = 0, W = 1. If N ≥ 1, W < 2^{2N²}, so |W| ≤ 2N² ≤ (8/9)(|V|+2)². In both cases |W| ≤ (|V|+2)².

*Lower.* V ≤ 3·15^N < 2^{4N+2}, so |V| ≤ 4N+2. And W² ≥ 3^{N(N+1)} with 3² > 2³ gives W⁴ ≥ 2^{3N(N+1)}, so |W| ≥ (3/4)N(N+1) ≥ (3/64)(|V|−2)(|V|+2) when |V| ≥ 2. For |V| ≥ 4 this is ≥ |V|²/32 (as 3(|V|²−4) ≥ 2|V|²). For |V| ≤ 4, |W| ≥ 1 > |V|²/32. ∎

**Induction audit.**

| Place | Induction formula | Length |
|---|---|---|
| Euclid (§2) | standard, open in PV | O(\|a\|) |
| Lemma 4 | Σᵇ₁ (∃ code below a term) | ≤ \|v\| |
| Lemma 4, additivity on multiples | open PV | ≤ \|v\| |
| Prop. 6, size | open PV | \|\|s\|\| |
| Prop. 6, going back | open PV | \|\|s\|\| |
| Existence, least N | open PV | \|V\| |
| Corollary | open, small numbers | \|V\| |

Lemmas 1, 2, 3, 5 have no induction except Euclid. Lemma 1 is a theorem of the theory of ordered fields, so S¹₂ proves it outright. No universal quantifier over long numbers occurs inside an induction formula: the descent runs along one computed sequence, and Lemma 5 is proved beforehand for all S.

## 7. Outside this project

**Elementary replacement for Yu's Lemma A.2.** Read in N, the Theorem says: for every V ≥ 1 the fixed system D has solutions, and every solution satisfies (log₂V)²/32 ≤ |W| ≤ (|V|+2)². It uses gcds, the two-step factorization of Lemma 5, and Euler's addition theorem. Mordell–Weil, canonical heights and the curve 37a1 are not needed; the threshold "V ≥ 2^{1024}" of the [short proof of NP = D](../ShortProofNPEqualsD/README.md), §2, becomes V ≥ 256 (or V ≥ 1 for the window alone). So guard (ii) there may be replaced by D, and NP = D with soundness over all of Z becomes self-contained in the same sense as guard (i).

**A by-product.** The positive coprime solutions of s⁴ − 2d⁴ = t² form one sequence (s_N, |d_N|, |t_N|), N ≥ 1, starting (3,2,7), (113,84,7967), (57123,6214,3262580153), and S¹₂ proves this. That is Mordell–Weil for this curve (rank 1, torsion {O,T}), proved in S¹₂. The statement in N is probably classical (Lagrange, from memory); whether the S¹₂ version is new was not searched.

## 8. Checks done

By program:
- all coprime solutions of s⁴ − 2d⁴ = t² with s ≤ 60000: exactly s = 1, 3, 113, 57123;
- identities (i), (ii) and t*² = s⁴ − 2d⁴ for all (u,v,m) mod 101, 251, 499: 324,203 triples, no failure;
- the same three identities, expanded exactly as polynomials;
- associativity of the addition formulas mod 1009: 295,787 random triples, no failure.

By hand: (u,v,m) = (1,13,239) gives s = 57123, X = (−2/3, 7/9) after cancelling 113, and both sides of (ii) equal −84/113.
