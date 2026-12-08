# Perfect-cuboid faces: twist pairs, torsion, forced rank and root numbers

**Status: Theorems 1–6 are unconditional. Theorem 7 states, per hypothesis, which faces are decided: unconditional, parity conjecture, weak BSD or finiteness of Sha, effective abc over Q, Bombieri–Lang for the cuboid surface. The density remarks in §8 are heuristic and labelled so. Informal, not independently audited.**

The companion package PerfectCuboidFacesAndGeneralizedHumbertCurvesUnderABC (`16a61e1`) showed the following. Perfect cuboids with a prescribed Pythagorean face are the non-trivial rational points of a genus-5 Humbert curve H whose Jacobian splits into five elliptic curves. A face is decided unconditionally when one of the five has L(E, 1) ≠ 0, and every face is decided under effective abc. Here we identify the five curves exactly and find that one of them always has positive rank, so the unconditional criterion can only ever use four of them. We also show that the Euler-brick face problem is exactly positivity of rank, and that the remaining quotient is the universal family of elliptic curves with torsion Z/2 × Z/8. Finally we compute the root numbers and state, hypothesis by hypothesis, which faces are decided.

## Results

| # | Statement | Hypothesis | Status |
|---|---|---|---|
| 1 | The five quotients of H are EB(a,b), its −1 twist, EB(b,d), its −1 twist (≅ EB(a,d)), and F(a⁴, b⁴), where EB(u,v): y² = x(x + u²)(x + v²) and F(u,v): y² = x(x + u)(x + v). So J(H) ~ Res_{Q(i)/Q} EB(a,b) × Res_{Q(i)/Q} EB(b,d) × F(a⁴, b⁴) | none | proved |
| 2 | EB(a,b), EB(a,d), EB(b,d) have torsion exactly Z/2 × Z/4, and no torsion point has a nonzero square x-coordinate | none | proved |
| 3 | The −1 twist of EB(a,b) has rank ≥ 1 for every face: the image (d², abd) of a trivial cuboid point has infinite order. So L = 0 for that quotient always, the criterion of `16a61e1` never applies to it, and every Pythagorean face extends to infinitely many Euler bricks over Q(i) | none | proved |
| 4 | A face extends to an Euler brick ⟺ rank EB(a,b)(Q) ≥ 1, and then to infinitely many. A perfect cuboid on the face forces rank ≥ 1 on all three of EB(a,b), EB(a,d), EB(b,d) | none | proved |
| 5 | The quotient F(a⁴, b⁴) has torsion Z/2 × Z/8, and every elliptic curve over Q with torsion Z/2 × Z/8 is F(a⁴, b⁴) for some Pythagorean triple | none | proved |
| 6 | Root numbers of the three semistable quotients in terms of the prime factors of a, b, d and a² − b² | none | proved (standard local computations) |
| 7 | Decision ladder for faces | per row | proved conditionally as labelled |

## 0. Setting

A primitive face is a Pythagorean triple a = m² − n², b = 2mn, d = m² + n² with m > n > 0 coprime and of opposite parity, so a and d are odd and 4 | b. The face curve (`16a61e1`, Theorem 1) is

H: y₁² = c² + b²t², y₂² = c² + a²t², y₃² = c² + d²t² in P⁴ (c : t : y₁ : y₂ : y₃),

a smooth genus-5 curve whose points with ct ≠ 0 are the perfect cuboids with face a : b, up to similarity. It has 16 trivial points with ct = 0. For a coordinate x_k let E_k = H/⟨σ_k⟩ be the quotient by its sign change. It is the genus-one curve obtained by forgetting x_k, and every E_k contains the image of a trivial point.

**Lemma 0.** The curve C(e₁, e₂): w₁² = X² + e₁T², w₂² = X² + e₂T² in P³ (e₁ ≠ e₂, e₁e₂ ≠ 0) is isomorphic over Q to F(e₁, e₂): y² = x(x + e₁)(x + e₂).

*Proof.* The map (X : T : w₁ : w₂) ↦ (x, y) = (X²/T², Xw₁w₂/T³) lands on F(e₁, e₂). It is the quotient by the three sign changes that flip two of X, w₁, w₂. These have no fixed points on C, so they are translations by the three points of order 2. Hence it is the quotient of C ≅ Jac(C) by its full 2-torsion, and E/E[2] ≅ E over Q via multiplication by 2. C has the rational point (1 : 0 : 1 : 1). ∎

Isomorphism types of F are unchanged by translating x, which permutes and shifts the three roots, and by scaling (u, v) ↦ (λ²u, λ²v).

## 1. The five quotients

**Theorem 1.**
- E_{y₃} (forget y₃) ≅ F(b², a²) = EB(a, b), the Euler-brick curve of the face.
- E_{y₂} ≅ F(b², d²) = EB(b, d) ≅ y² = x(x + a²)(x − b²).
- E_{y₁} ≅ F(a², d²) = EB(a, d) ≅ y² = x(x − a²)(x + b²), the −1 twist of EB(b, d).
- E_c ≅ y² = x(x − a²)(x − b²), the −1 twist of EB(a, b).
- E_t ≅ F(a⁴, b⁴): y² = x(x + a⁴)(x + b⁴).

*Proof.* The first three follow from Lemma 0 with X = c, T = t. For E_{y₂}, translate x by b²; the roots {0, −b², −d²} become {b², 0, −a²}. For E_{y₁}, translate by a². The −1 twist of y² = x³ + Ax² + Bx is y² = x³ − Ax² + Bx, which sends root sets R to −R; {0, −a², b²} and {0, a², −b²} are negatives of each other. For E_c: eliminating c gives y₂² = y₁² + (a² − b²)t² and y₃² = y₁² + a²t², i.e. F(a² − b², a²) with roots {0, b² − a², −a²}. Translating by a² gives roots {a², b², 0}, and this is the −1 twist of EB(a, b). For E_t: eliminating t gives b²y₂² = a²y₁² + (b² − a²)c² and b²y₃² = d²y₁² − a²c². Rescale y₂′ = by₂/a and y₃′ = by₃/d, then apply Lemma 0 with X = y₁, T = c, (e₁, e₂) = ((b² − a²)/a², −a²/d²). Scaling by (ad)² gives roots {0, −(b² − a²)d², a⁴}. Translating by −a⁴ gives {−a⁴, −b⁴, 0}, using (b² − a²)d² + a⁴ = b⁴. ∎

The quotient E_k ↔ "edges with integral diagonals" dictionary: E_{y₃} is "c with c² + a², c² + b² square", E_{y₁} is "c with c² + a², c² + d² square", E_{y₂} is "c with c² + b², c² + d² square". Since Res_{Q(i)/Q}E is isogenous to E × E^(−1), the isogeny decomposition of `16a61e1` Theorem 2 becomes the one stated in the table.

## 2. Torsion

**Theorem 2.** For (u, v) ∈ {(a, b), (a, d), (b, d)}, EB(u, v)(Q)_tors ≅ Z/2 × Z/4. Its x-coordinates are ∞, 0, −u², −v², ±uv, and none of them is a nonzero rational square.

*Proof.* We use the halving criterion: on y² = (x − e₁)(x − e₂)(x − e₃) with rational eᵢ, a point lies in 2E(Q) iff all x − eᵢ are squares (read as eᵢ − e_j and eᵢ − e_k for a 2-torsion point (eᵢ, 0)). Here (0, 0) is halvable since u², v² are squares, with halves at x = ±uv. (−u², 0) and (−v², 0) are not, since −u² and −v² are negative. A half of (0, 0) is halvable again only if ±uv is a square. −uv < 0. uv = □ is impossible: ab = □ gives a = kα², b = kβ², hence α⁴ + β⁴ = □; ad = □ or bd = □ gives δ⁴ − α⁴ = □. Both are excluded by Fermat's theorem (x⁴ ± y⁴ = z² has only trivial solutions). So the 2-primary torsion is Z/2 × Z/4, and Mazur excludes Z/2 × Z/12, so there is no 3-torsion. ∎

## 3. One quotient always has positive rank

**Theorem 3.** For every primitive face, the point R = (d², abd) on E_c: y² = x(x − a²)(x − b²) has infinite order. Hence rank E_c(Q) ≥ 1, L(E_c, 1) = 0 (Kolyvagin), and rank J(H)(Q) ≥ 1.

*Proof.* d²(d² − a²)(d² − b²) = d²b²a². R is the image of the trivial points (0 : 1 : ±b : ±a : ±d) of H, by Lemma 0 and the translation in Theorem 1. The values d² − 0, d² − a² = b², d² − b² = a² are squares, so R = 2S with S ∈ E_c(Q). If R were torsion, S would be torsion and R ∈ 2E_c(Q)_tors. E_c has full 2-torsion, so its torsion is Z/2 × Z/2n with n ≤ 4, and 2·(Z/2 × Z/2n) ≅ Z/n. R is not 2-torsion (abd ≠ 0), so R would have order 3 or 4.
*Order 4:* the x-coordinates of points of order 4 are ±ab (halves of (0, 0)) or a² ± a√(a² − b²), b² ± b√(b² − a²). Now d² = a² + b² > |ab|, and d² = a² ± a√(a² − b²) forces b⁴ = a²(a² − b²), i.e. (a/b)² = (1 + √5)/2, which is irrational. The third case is symmetric.
*Order 3:* then x(2R) = x(R). On y² = x³ + Ax² + Bx with A = −d², B = a²b², the duplication formula x(2P) = (x² − B)²/(4y²) gives (d⁴ − a²b²)² = 4a²b²d⁴, so d² = ab(1 ± √2), which is irrational. ∎

**Corollary 3.1 (Gaussian Euler bricks).** Over Q(i), EB(a, b) has rank ≥ 1, because rank EB(a,b)(Q(i)) = rank EB(a,b)(Q) + rank E_c(Q). So every Pythagorean face extends to infinitely many Euler bricks with third edge c ∈ Q(i): c² + a² and c² + b² are squares in Q(i). The seed is c = id, the image of R, and its multiples are genuinely new.

**Correction to `16a61e1`.** There the criterion "some quotient has L(E, 1) ≠ 0" was applied to five quotients, with a heuristic undecided fraction 1/32. E_c can never satisfy it. At most four quotients are usable, and the heuristic of §8 starts from 1/16.

## 4. Euler-brick faces are positivity of rank

**Theorem 4.** (i) The face (a, b) extends to an Euler brick (rational c ≠ 0 with c² + a², c² + b² squares) iff rank EB(a, b)(Q) ≥ 1. In that case it extends to infinitely many. The same holds for the pairs (a, d) and (b, d) with EB(a, d) and EB(b, d).
(ii) If a perfect cuboid has face (a, b), then EB(a, b), EB(a, d) and EB(b, d) all have rank ≥ 1.

*Proof.* (i) C_{y₃} ≅ EB(a, b) has a rational point. A brick c gives the point (c², c·y₁·y₂) with x = c² a nonzero square. By Theorem 2 that point is not torsion. Conversely, if the rank is positive, C_{y₃}(Q) is infinite, and only finitely many of its points have ct = 0. (ii) A perfect cuboid gives c with c² + a², c² + b², c² + d² (the space diagonal squared) all squares, so each of the three pairs has a brick. ∎

So the Euler-brick face problem is POSRANK on the family EB(a, b), a sub-problem of the genus-one layer (companion package GenusOneLayerTuringEquivalencesAndHypothesisLadder). The perfect-cuboid face problem lies over the intersection of three such positivity conditions.

## 5. The fifth quotient is the universal Z/2 × Z/8 family

**Theorem 5.** (i) For every face, E_t = F(a⁴, b⁴) has torsion Z/2 × Z/8. (ii) Conversely, every elliptic curve over Q with torsion Z/2 × Z/8 is isomorphic to F(α⁴, β⁴) for a Pythagorean triple α² + β² = γ² with αβ ≠ 0 and α ≠ ±β, i.e. to E_t of a face.

*Proof.* (i) P = (a²b², a²b²d²) lies on F(a⁴, b⁴): a²b² · a²d² · b²d² = (a²b²d²)². P is a half of (0, 0), since x(P)² = a⁴b⁴. P is itself halvable, since x(P) − 0, x(P) + a⁴ = a²d² and x(P) + b⁴ = b²d² are all squares. So there is a point of order 8, and Mazur gives exactly Z/2 × Z/8. (ii) Let Q have order 8 and move T = 4Q to (0, 0): y² = x(x + r)(x + s). T ∈ 2E(Q) forces r = u², s = v². The halves of T have x = ±uv, and P = 2Q is one of them. If x(P) = uv, halvability of P needs uv = □ and u(u + v) = □. Writing u = kα², v = kβ² this gives α² + β² = □ and (r, s) = (k²α⁴, k²β⁴), hence E ≅ F(α⁴, β⁴). If x(P) = −uv, the same computation with v = −kβ² gives the same conclusion, since s = v². Non-degeneracy gives αβ ≠ 0 and α⁴ ≠ β⁴. ∎

So faces decided through E_t are exactly the faces whose Z/2 × Z/8 curve has rank 0. Example: the (3, 4, 5) face gives a curve of conductor 2 · 3 · 5 · 7 = 210, the smallest conductor with this torsion (consistent with Theorem 6).

## 6. Root numbers

Let ω_o(N) be the number of distinct odd primes dividing N, ω₁(N) the number of distinct primes p ≡ 1 (mod 8) dividing N, and ω₁,₄(N) the number of distinct primes p ≡ 1 (mod 4) dividing N. Put ε = +1 if 4 ∥ b and ε = −1 if 8 | b.

**Theorem 6.** (i) EB(a, b), EB(b, d) and F(a⁴, b⁴) are semistable. At 2 they have good reduction (EB, when 4 ∥ b) or split multiplicative reduction (EB, when 8 | b; F(a⁴, b⁴) always).
(ii) w(EB(a, b)) = −ε · (−1)^{ω_o(ab) + ω₁(a² − b²)}.
(iii) w(EB(b, d)) = −ε · (−1)^{ω_o(b) + ω_o(d) + ω₁,₄(a)}.
(iv) w(F(a⁴, b⁴)) = (−1)^{ω_o(ab) + ω_o(d) + ω₁(a² − b²)}.
(v) Every odd prime dividing a² − b² is ≡ ±1 (mod 8), and every prime dividing d is ≡ 1 (mod 4).

*Proof.* (v) a ± b = (m ± n)² − 2n², with p ∤ n, so 2 is a square mod p. d is a sum of two coprime squares. (i), (ii)–(iv): on y² = x(x + u²)(x + v²) with gcd(u, v) = 1, an odd p | uv gives reduction x²(x + v²) with tangent cone y² = v²x², which is split multiplicative (w_p = −1). An odd p | u² − v² with p ∤ uv gives a node at x = −u² with tangent cone y² = −u²s², which is split iff −1 is a square mod p. In both cases c₄ = 16(u⁴ − u²v² + v⁴) is a p-unit, so the model is minimal and the reduction multiplicative. For EB(b, d) the relevant primes are p | b² − d² = −a². For F(a⁴, b⁴) they are p | a⁴ − b⁴ = (a² − b²)d², with (v). At 2, write each curve as y² = x(x − A)(x + B) with A ≡ −1 (mod 4) and 16 | B: A = −a², B = b² for EB(a, b); A = −a², B = −b² for EB(b, d) (Theorem 1); A = −a⁴, B = b⁴ for F(a⁴, b⁴). The substitution x = 4X, y = 8Y + 4X gives the integral model Y² + XY = X³ + ((B − A − 1)/4)X² − (AB/16)X. Its minimal discriminant has 2-adic valuation 2v₂(B) − 8: zero (good reduction) if v₂(B) = 4, positive (multiplicative) if v₂(B) ≥ 5. The node is split iff (B − A − 1)/4 is even, which holds since A ≡ −1 (mod 8) and 32 | B in the multiplicative cases. Multiply w_∞ = −1 with the local signs. ∎

*Consistency check.* For the (3, 4, 5) face, 4 ∥ b, so EB(3, 4) has conductor 3 · 7 = 21 and EB(4, 5) has conductor 3 · 5 = 15. Both formulas give w = +1, and the conductor-21 and conductor-15 isogeny classes have rank 0 and contain curves with torsion Z/2 × Z/4 (Cremona's tables). F(81, 256) has conductor 210 and w = +1. So the (3, 4, 5) face carries no Euler brick, and hence no perfect cuboid. This is an illustration only: the rank values are quoted from tables, not proved here.

## 7. Decision ladder for faces

**Theorem 7.** For the problem "does the face (a, b) carry a perfect cuboid?":

| Hypothesis | Faces decided |
|---|---|
| none | every face where one of EB(a, b), EB(a, d), EB(b, d), F(a⁴, b⁴) has provable rank 0 (analytic rank 0 by Kolyvagin, or a Selmer bound). E_c never contributes (Theorem 3). For the Euler-brick face problem: every face with analytic rank of EB(a, b) ≤ 1 |
| none, sign information | if w(EB(a, b)) = −1 then L(EB(a, b), 1) = 0, so that quotient cannot certify; by p-parity (Dokchitser–Dokchitser) its 2^∞-Selmer corank is odd |
| parity conjecture | every face with w(EB(a, b)) = −1 extends to infinitely many Euler bricks (Theorem 4) |
| weak BSD, or Sha finite | the Euler-brick face problem is decided for every face. The perfect-cuboid face problem is decided whenever one of the four usable quotients has rank 0, and this is now a decidable test |
| effective abc over Q | every face (`16a61e1`, Theorem 5: genus 5, Elkies) |
| effective abc + BSD | every face, with polynomial height bounds on Mordell–Weil generators of the quotients (`b358e25`) |
| Bombieri–Lang for the cuboid surface + effective abc | existence of a perfect cuboid becomes a finite computation, modulo the genus-one curves of the exceptional set (`16a61e1`, §6) |

*Proof.* Rows 1–2: Theorem 4 of `16a61e1` with Theorems 3 and 4 here. Rank 0 of E_k makes E_k(Q) finite, and H(Q) lies in the finite preimage. Row 3: Theorem 4. Row 4: ranks are computable (companion package, Theorem 3). POSRANK then decides Euler bricks, and rank 0 of a usable quotient decides the cuboid face. Rows 5–7: as cited. ∎

Under Sha finiteness alone, the faces left open are those where all four usable quotients have positive rank. Effective abc closes those too, so on this problem abc is strictly stronger than Sha finiteness. On the Euler-brick face problem it is the other way round: abc is inert, since the curve has genus one, and Sha finiteness decides everything.

## 8. Heuristic density (labelled heuristic)

If the root numbers of the four usable quotients behaved like independent fair signs, and rank were 0 exactly when the sign is +1 (the minimalist conjecture applied to these one-parameter families), then 1/16 of faces would be undecided by the rank-0 criterion. Theorem 6 shows that the signs are not independent:

w(F(a⁴, b⁴)) · w(EB(a, b)) = −ε · (−1)^{ω_o(d)},

which depends only on the 2-adic valuation of b and on the parity of the number of prime factors of d. Equidistribution of each sign along (m, n) is a Chowla-type statement for the binary forms mn, m² − n², m² + n², m⁴ − 6m²n² + n⁴. This is known only in restricted ranges (Helfgott's work on root numbers in families). The undecided fraction under the joint heuristic is therefore 1/16 up to these correlations, and proving that any positive proportion of faces is decided remains open.

## 9. Open questions

1. Prove that infinitely many faces are decided unconditionally, for example an infinite congruence-defined family on which EB(a, b) has 2-Selmer rank equal to its torsion contribution. The 2-isogeny descent with kernel (0, 0) has image containing {±1, ±ab} from torsion, so rank 0 means exactly that these four classes fill the image and the dual image is trivial.
2. Is the root number of EB(a, b) equidistributed along primitive faces? What are the correlations among the four usable signs?
3. Generic ranks: what are the ranks of EB(a, b), EB(b, d) and F(a⁴, b⁴) over Q(m/n)? Positive generic rank of one of them would remove it from the criterion entirely, as happens for E_c (whose trivial-point section has infinite order generically, by Theorem 3).
4. Does Corollary 3.1 extend to a perfect-cuboid statement over Q(i)? That would need a non-trivial point of H over Q(i), not only of its quotients.

## 10. Credits

Euler and Saunderson (Euler bricks); Fermat (x⁴ ± y⁴ = z²); Humbert, Accola, Kani–Rosen (splitting of Humbert Jacobians); Kubert and Mazur (torsion); Gross–Zagier and Kolyvagin; Dokchitser and Dokchitser (p-parity); Helfgott (root numbers in families); Cremona (tables); van Luijk, Beukers–van Geemen, Stoll–Testa (the cuboid surface). Repository packages cited by commit are earlier informal, unaudited work. What is new here is the identification of the five quotients as two twist pairs plus the universal Z/2 × Z/8 curve, the forced positive rank of E_c (and the Gaussian Euler bricks), the exact Euler-brick ⟺ positive-rank criterion with its three-curve consequence for cuboids, the root-number formulas, and the per-hypothesis decision table.
