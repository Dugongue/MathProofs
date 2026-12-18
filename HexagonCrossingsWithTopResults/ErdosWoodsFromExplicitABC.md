# Erdős–Woods for seven shifts and other consequences of c < rad(abc)^3

## Headline

If the inequality c < rad(abc)^3 holds for every coprime triple a + b = c (Q. Ju, "The inequality c < rad(abc)^3 for all abc-triples", Hexagon preprint 2612.03879, Theorem 1.1), then the **Erdős–Woods conjecture holds with k = 7**: two positive integers x, y with rad(x+i) = rad(y+i) for i = 0, …, 6 are equal (Theorem 6). The proof is two pages of hand work. It uses a degree-4 three-term identity among the shifts y, y+2, y+3, y+4, y+6. The identity turns the cubic inequality into y < 384, and a 7-smooth argument then disposes of every y < 384. The same exponent-3 input gives polynomial (rather than tower or exponential) bounds for S-unit equations, for Fermat–Catalan equations with S-unit coefficients when 1/p+1/q+1/r < 1/3, for Pillai's equation when 1/p+1/q < 1/3, and for n! + A = y^m when m ≥ 4. It also gives an exact exponent table, which shows which consequences of abc exponent 3 reaches and which it does not reach.


Throughout, **(J)** denotes Ju's Theorem 1.1: *every triple of coprime positive integers with a + b = c satisfies c < rad(abc)^3.* (The statement has no constant. We checked it against the preprint's Theorem 1.1 and abstract.) "PROVED" below means proved from (J) together with the inputs that are cited. No other form of abc is used anywhere unless it is named.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | S-full form of (J): if a+b=c is primitive and the S-free parts of a, b, c are k_a-, k_b-, k_c-full with s = Σ1/k < 1/3, then c < P_S^{3/(1−3s)}. If S = ∅ and s ≤ 1/3, no such triple exists | PROVED (from J) |
| 2 | S-unit equation: coprime S-units u + v = w satisfy max < P_S^3. With coefficients, a u + b v = c has all solutions below \|c\|·(rad(abc)P_S)^3, so solvability is in NP | PROVED (from J) |
| 3 | Fermat–Catalan with S-unit coefficients: primitive A x^p + B y^q = C z^r with s < 1/3 has max term < rad(ABC)^{3/(1−3s)} ≤ rad(ABC)^{24492}, uniformly over all such signatures; with A, B, C = ±1 and s ≤ 1/3 there are no primitive solutions | PROVED (from J) |
| 4 | Pillai region: x^p − y^q = k ≠ 0 with 1/p+1/q < 1/3 implies max(x^p, y^q) < \|k\|·rad(k)^{3/(1−3s)} ≤ \|k\|·rad(k)^{156}. Gap principle \|x^p − y^q\| > max^{(1−3s)/(4−3s)} ≥ max^{1/157} | PROVED (from J) |
| 5 | n! + A = y^m with m ≥ 4 implies n < max(1.5·10^6, 13 log\|A\|) | PROVED (from J) |
| 6 | Erdős–Woods with k = 7: rad(x+i) = rad(y+i) for 0 ≤ i ≤ 6 implies x = y. Also: rad(x+i) = rad(y+i) for i ∈ {0,2,3,4,6} with x < y implies y < 384 | PROVED (from J); the five-position version is a PROVED bound, and its emptiness is enumeration-only |
| 7 | Exponent-λ Belyi criterion: λ-abc bounds the points of (X, D) through a Q-Belyi map f exactly when #(f^{-1}{0,1,∞} ∖ D) < −χ(X∖D)/(λ−1). Barriers: projective curves need g > (3λ−1)/2 (so g ≥ 5 at λ = 3); Thue equations with irreducible form of degree d need d > 2λ (so d ≥ 7 at λ = 3) | PROVED |
| 8 | Exponent table: the threshold λ* below which the standard abc deduction works, row by row; which rows of the repository's abc tables become unconditional at exponent 3 | PROVED ("works for λ < λ*"); the thresholds are method thresholds |
| 9 | Decision barrier: systems of the two shapes x·y = z and x + 1 = y (each an abc triple of S-unit type) are undecidable over ℕ, and over ℚ given that ℤ is Diophantine in ℚ. No true form of abc, (J) included, decides them | PROVED |

---

### 1. The S-full form of (J)

**Definitions.** S is a finite set of primes and P = P_S = ∏_{p∈S} p, with P = 1 when S = ∅. For a nonzero integer n, its *S-free part* n' is the largest divisor of |n| that is coprime to every prime in S. For k ∈ {1, 2, …} ∪ {∞}, an integer m ≥ 1 is *k-full* if every prime dividing m divides it to order ≥ k, and "∞-full" means m = 1. A triple of nonzero integers (a, b, c) with a + b = c is *primitive* if gcd(a, b) = 1. (For a sum, gcd(a, b) = gcd(a, c) = gcd(b, c).)

**Theorem 1.** Let a + b = c be primitive, M = max(|a|, |b|, |c|), and suppose a', b', c' are k_a-, k_b-, k_c-full respectively. Put s = 1/k_a + 1/k_b + 1/k_c. Then M < P^3 · M^{3s}. Hence:
(i) if s < 1/3, then M < P^{3/(1−3s)};
(ii) if S = ∅ and s ≤ 1/3, no such triple exists.

*Proof.* After changing signs and order we may assume the triple is a + b = c with a, b, c positive and coprime, and M = c. For a k-full m we have rad(m)^k ≤ m, so rad(m) ≤ m^{1/k}; for k = ∞ this reads rad(1) = 1. Every prime of abc either lies in S or divides a'b'c'. Therefore
rad(abc) ≤ P · rad(a') rad(b') rad(c') ≤ P · a'^{1/k_a} b'^{1/k_b} c'^{1/k_c} ≤ P · c^{s},
using a', b', c' ≤ c. By (J), c < rad(abc)^3 ≤ P^3 c^{3s}. For (i), divide by c^{3s} and take the (1−3s)-th root. For (ii), P = 1 and 3s ≤ 1 give c < c^{3s} ≤ c, which is a contradiction. ∎

**Lemma 1.1 (largest admissible weight).** Among 1/p + 1/q + 1/r with p, q, r ∈ {2, 3, …} ∪ {∞}, the largest value strictly below 1/3 is s* = 2721/8164 = 1/3 − 1/24492, attained at (4, 13, 157). Among 1/p + 1/q, the largest value below 1/3 is 17/52, attained at (4, 13). Consequently 3/(1 − 3s) ≤ 24492 for three weights, and ≤ 156 for two.

*Proof.* Order p ≤ q ≤ r. If p ≤ 3 then s ≥ 1/3. If p ≥ 9 then s ≤ 1/9 + 1/9 + 1/10 = 29/90 < s*, because (9,9,9) gives exactly 1/3. If 4 ≤ p ≤ 8 and q ≥ 25, then s ≤ 1/4 + 2/25 = 33/100 < s*. Values with q = ∞ or r = ∞ are at most 17/52 < s*. This leaves the finitely many pairs 4 ≤ p ≤ 8, p ≤ q ≤ 24. For each pair the best r is the least integer r > 1/(1/3 − 1/p − 1/q), whenever that difference is positive. Running through this table by hand (or with the exact-rational check sigstar.cpp beside this report) gives the stated maxima. The runner-up gaps are 1/14520 at (5,8,121) and 1/7140 at (4,14,85). ∎

### 2. S-unit equations with a polynomial bound

**Corollary 2.** (a) If u, v, w are nonzero integers composed only of primes in S, with u + v = w and gcd(u, v) = 1, then max(|u|, |v|, |w|) < P^3.
(b) Let a, b, c be nonzero integers. Every pair of positive S-integers u, v (meaning only primes of S divide them) with a u + b v = c satisfies max(|au|, |bv|) < |c| · (rad(abc) P)^3.
(c) Consequently, "given S, a, b, c, is a u + b v = c solvable in S-integers u, v ≥ 1?" is in NP. A witness has bit length O(log|abc| + log P), and checking it is polynomial.

*Proof.* (a) is Theorem 1 with all three k = ∞ (s = 0). For (b), let g = gcd(au, bv). Then g divides c, and the triple au/g + bv/g = c/g is primitive. Every prime of its product lies in S or divides abc. So Theorem 1, with S enlarged by the primes of abc and s = 0, gives max/g < (rad(abc)P)^3. (c) follows from (b). ∎

*Comparison.* Unconditionally, the best known bounds for S-unit equations are exponential in P: by Stewart–Yu, log w ≪ P^{1/3+ε}. Under the tower-effective abc of the OpenAI preprint cited by Ju, the bound is a tower. In this repository, EffectiveABCPutsHyperbolicThreeTermFamiliesInNP put SUNIT in NP *under effective abc*. Given (J), that row is unconditional. The exponent 3 cannot drop below 1.6299…: the triple 2 + 3^{10}·109 = 23^5 with S = {2, 3, 23, 109} has w = P^{1.6299…}.

### 3. Fermat–Catalan with S-unit coefficients

**Corollary 3.** Let A, B, C be nonzero integers and P = rad(ABC). Let x, y, z be nonzero integers and p, q, r ≥ 2 integers with A x^p + B y^q = C z^r, where the three terms are pairwise coprime. Put s = 1/p + 1/q + 1/r and M = max(|Ax^p|, |By^q|, |Cz^r|).
(i) If s < 1/3, then M < P^{3/(1−3s)} ≤ P^{24492}. Hence, for fixed (A, B, C), the set of value-triples (Ax^p, By^q, Cz^r) over *all* signatures with s < 1/3 is finite and explicitly bounded. Exponents attached to bases of absolute value ≥ 2 are at most log₂ M.
(ii) If A, B, C ∈ {±1} and s ≤ 1/3, there is no solution.

*Proof.* Take S as the set of primes of ABC. The S-free part of A x^p is (x')^p, which is p-full, and similarly for the other two terms. Apply Theorem 1 and Lemma 1.1. ∎

*Relation to the sources.* With unit coefficients, (ii) is contained in the Beal theorem claimed in OpenAI's "Beal's conjecture and primes of order three" (14 Dec 2026, Theorem 1.1): s ≤ 1/3 forces every exponent to be ≥ 4. Our proof is an independent three-line derivation from a different claimed theorem. The S-unit-coefficient bound (i), polynomial in rad(ABC) and uniform over signatures, is not in that paper. Our repository notes ThreeTermPowerRelationsUnderAbc and ABCLogicalStrengthAndDecisionBarrier (Theorem 4.2) obtained (i) only under explicit or effective abc with exponent 1 + ε.

### 4. Pillai's equation in the region 1/p + 1/q < 1/3

**Corollary 4.** Let x, y ≥ 1 and p, q ≥ 2 be integers with s = 1/p + 1/q < 1/3, and suppose k = x^p − y^q ≠ 0. Put M = max(x^p, y^q). Then
(i) M < |k| · rad(k)^{3/(1−3s)} ≤ |k| · rad(k)^{156};
(ii) |k| > M^{(1−3s)/(4−3s)} ≥ M^{1/157};
(iii) if gcd(x, y) = 1 and k = ±u with u composed of primes in S, then M < P_S^{3/(1−3s)} ≤ P_S^{156};
(iv) for k = ±1 there is no solution in this region.

*Proof.* Let g = gcd(x^p, y^q); it divides k. Take S as the set of primes of k, so P = rad(k). The primitive triple consists of y^q/g, |k|/g and x^p/g, ordered by sign. Its S-free parts are p-full, q-full and 1. Theorem 1 gives M/g < rad(k)^{3/(1−3s)}, and g ≤ |k| gives (i). Bounding rad(k) ≤ |k| in (i) and solving for |k| gives (ii). For (iii), g = 1. For (iv), rad(±1) = 1 contradicts (i). The constant 156 comes from Lemma 1.1. ∎

Pillai's conjecture (finitely many solutions for each k ≠ 0, over all exponent pairs other than (2,2)) is open unconditionally. The OpenAI Beal preprint settles only k = ±1. Corollary 4 proves the conjecture on the region 1/p + 1/q < 1/3 with a bound polynomial in k. Part (ii) is an exponent-3 analogue of the Hall–Pillai lower bound |x^p − y^q| ≫ M^{1−1/p−1/q−ε}.

### 5. Factorials plus a constant

**Corollary 5.** Let A ≠ 0, n ≥ 1, y ≥ 1 and m ≥ 4 be integers with n! + A = y^m. Then n < max(e^{14.2}, 13 log|A|) < max(1.5·10^6, 13 log|A|), and y^m < |A|^{13} e^{12.2n}.

*Proof.* Take S as the set of primes ≤ n together with the primes of A, so P ≤ e^{θ(n)} rad(A) < e^{1.01624n}|A|, where θ(n) < 1.01624n is the Rosser–Schoenfeld bound for the Chebyshev function. Let g = gcd(n!, A) ≤ |A|. In the primitive triple, n!/g and A/g are S-units and the S-free part of y^m/g is m-full, so s = 1/m and 3/(1−3s) = 3m/(m−3) ≤ 12. Theorem 1 gives max(n!, y^m) < |A| P^{12} < |A|^{13} e^{12.2n}, since 12 × 1.01624 < 12.2. In either sign case the maximum is ≥ n! ≥ (n/e)^n, so n(log n − 13.2) < 13 log|A|. If n ≥ e^{14.2}, the left side is ≥ n, and so n < 13 log|A|. ∎

So {A : n! + A = y^m is solvable with m ≥ 4} is decidable in time polynomial in log|A|, and the repository's row "n! + A = y^m is in P under effective abc" (EffectiveABCPutsHyperbolicThreeTermFamiliesInNP) becomes unconditional for m ≥ 4. The cases m = 2 (Brocard–Ramanujan) and m = 3 need exponent < 2 and < 3 respectively (Table 8).

### 6. The Erdős–Woods conjecture with k = 7

**Erdős–Woods conjecture (Woods 1981; Erdős).** There is k such that, for positive integers x and y, rad(x+i) = rad(y+i) for all 0 ≤ i < k implies x = y. For k = 2 there are infinitely many counterexamples, for instance x = 2^n − 2 and y = 2^n(2^n − 2). Under abc with exponent 1 + ε, k = 3 suffices for all large x (Langevin's argument via (y+1)^2 − y(y+2) = 1).

**Lemma 6.1 (identity).** For every y,
(y+2)^3 (y+6) = y (y+4)^3 + 16 (y+3).
Equivalently, with z = y + 3, (z−1)^3(z+3) − (z−3)(z+1)^3 = 16z.

*Proof.* Both sides equal y^4 + 12y^3 + 48y^2 + 80y + 48. ∎

**Theorem 6.** Assume (J).
(a) If 1 ≤ x < y and rad(x+i) = rad(y+i) for i ∈ {0, 2, 3, 4, 6}, then y < 384.
(b) If x, y ≥ 1 and rad(x+i) = rad(y+i) for i = 0, 1, …, 6, then x = y.

*Proof.* Put D = y − x > 0. If i is one of the indices assumed and the prime p divides y + i, then p divides rad(y+i) = rad(x+i), hence p divides x + i, hence p divides D. Thus every prime dividing y + i, for an index i assumed, divides D.

(a) Put U = y(y+4)^3, V = 16(y+3) and W = (y+2)^3(y+6). These are positive, and U + V = W by Lemma 6.1. Let g = gcd(U, V). An odd prime dividing g divides y + 3 and y(y+4). Since gcd(y+3, y) divides 3 and gcd(y+3, y+4) = 1, that prime is 3, and v_3(g) ≤ v_3(gcd(y, y+3)) ≤ 1. If y is odd then U is odd. If y is even then v_2(g) ≤ v_2(16(y+3)) = 4. Hence g | 48. The triple (U/g, V/g, W/g) is coprime. Every prime of UVW is 2 or divides one of y, y+2, y+3, y+4, y+6, and so divides D. Therefore rad(UVW) ≤ 2 rad(D) ≤ 2D < 2y. By (J),
y^4 < W ≤ 48 · W/g < 48 · rad(UVW)^3 < 48 · 8 · y^3,
so y < 384.

(b) Suppose x ≠ y, and by symmetry x < y. Part (a) applies, so D < y < 384. The seven numbers x, …, x+6 include multiples of 2, 3, 5 and 7. By the first paragraph applied to all seven indices, 210 divides D. Since 0 < D < 384, D = 210. Again by the first paragraph, every prime of every x + i (0 ≤ i ≤ 6) divides 210, so x, x+1, …, x+6 are all 7-smooth.

Write Π = ∏_{i=0}^{6}(x+i) = 7! · C(x+6, 7). For each prime p, p^{v_p(C(x+6,7))} ≤ x+6 (Kummer). So the 7-smooth part of Π is at most 7!·(x+6)^4. If all seven factors are 7-smooth, then x^7 ≤ Π ≤ 5040 (x+6)^4. This fails at x = 24 (24^7 ≈ 4.59·10^9 > 5040·30^4 ≈ 4.08·10^9), and the ratio x^7/(x+6)^4 increases, so x ≤ 23. For 5 ≤ x ≤ 23, the window x, …, x+6 contains one of the primes 11, 13, 17, 19, 23: the ranges [5,11], [12,13], [14,17], [18,19] and [20,23] contain 11, 13, 17, 19 and 23 respectively. So x ≤ 4 and y = x + 210 ∈ {211, 212, 213, 214}. But rad(211) = 211 ≠ rad(1), rad(212) = 106 ≠ rad(2), rad(213) = 213 ≠ rad(3) and rad(214) = 214 ≠ rad(4). This contradicts i = 0. ∎

*Remarks.* (1) The proof needs only exponent λ < 4 with an explicit constant K: in general y < (48 · 2^λ · K)^{1/(4−λ)}. So Baker's explicit abc, which by Laishram–Shorey implies c < rad^{7/4}, would also give k = 7. Ju's (J) is the first claimed *theorem* strong enough. (2) The window cannot be shortened by this method with exponent 3. An exact search (ew_identity.cpp) over all three-term identities α∏(y+i)^{e_i} + β∏(y+j)^{f_j} = γ∏(y+l)^{g_l}, with pairwise disjoint index sets in a window [0, K), exponents ≤ 6 and degree 4…12, finds none for K ≤ 6. For K = 7 it finds twelve, including the one above and (y+2)(y+6)^3 − y^3(y+4) = 16(y+3)^3. (Mason–Stothers alone would permit K = 5.) (3) Woods's motivation was the definability of addition and multiplication from successor and coprimality on ℕ. We do not restate his exact reduction here.

### 7. The exponent-λ Belyi criterion and its barriers

**Setting.** λ ≥ 1 and K > 0, and **(abc_{λ,K})** means c ≤ K·rad(abc)^λ for all coprime triples; (J) is abc_{3,1}. X is a smooth projective geometrically connected curve over ℚ of genus g. D ⊂ X(ℚ̄) is a finite Galois-stable set with #D = s, and S is a finite set of primes. f : X → ℙ¹ is a Belyi map defined over ℚ of degree n with D ⊆ R := f^{-1}{0, 1, ∞}. We consider ℚ-points of X if D = ∅, and (D, S)-integral points otherwise. By Riemann–Hurwitz, #R = n + 2 − 2g.

**Theorem 7.** (a) If n > λ·#(R ∖ D), equivalently #(R ∖ D) < (2g − 2 + s)/(λ − 1), then abc_{λ,K} bounds the height of the points considered by an effectively computable constant. Under (J) this bound is unconditional.
(b) For projective curves (D = ∅), condition (a) can hold for some f only if g > (3λ − 1)/2. At λ = 3 this means g ≥ 5, and the map must have #R < g − 1. No Belyi map reaches a curve of genus 2, 3 or 4 through (J).
(c) Thue equations: let F ∈ ℤ[X, Y] be an irreducible binary form of degree d ≥ 3, viewed as integral points on ℙ¹ ∖ D with D the d roots. Condition (a) can hold for some f only if d > 2λ. At λ = 3 this means d ≥ 7, and the condition is met by the forms α L₁^d − β L₂^d (L₁, L₂ linear forms over ℚ, d ≥ 7).

*Proof.* (a) This is Elkies's argument ("ABC implies Mordell", 1991) with the exponent kept explicit. Let P be a point considered, outside R, and write t = f(P) = a/c with 1 − t = b/c, where a + b = c is coprime. Then log max(|a|, |b|, |c|) = h(t) = n·h_X(P) + O(√h_X(P) + 1), where h_X is a height of degree one. Outside a finite set of primes depending on f, a prime p divides abc only if P reduces to a point of R. The sum of log p over the primes where P meets Q ∈ R is at most the height h_{(Q)}(P) + O(1), and h_{(Q)} = h_X + O(√h_X + 1). For Q ∈ D, (D, S)-integrality makes this contribution O(1). Hence log rad(abc) ≤ #(R ∖ D)·h_X(P) + O(√h_X + 1). Inserting this into abc_{λ,K} gives (n − λ·#(R∖D))·h_X(P) ≤ O(√h_X(P) + 1) + log K, which bounds h_X(P) when n > λ#(R∖D). Elkies's constants are effective. The equivalence of the two forms of the condition is Riemann–Hurwitz.
(b) With D = ∅ and #R ≥ 3, the condition #R < (2g−2)/(λ−1) forces 3 < (2g−2)/(λ−1).
(c) Each of the three fibres f^{-1}(0), f^{-1}(1), f^{-1}(∞) is Galois-stable and nonempty. D is a single Galois orbit, so it lies inside one fibre, and the other two fibres contribute at least 2 points to R ∖ D. Here g = 0 and s = d, so the condition reads 2 ≤ #(R∖D) < (d−2)/(λ−1), which forces d > 2λ. For F = αL₁^d − βL₂^d, take f = αL₁^d/(βL₂^d) after a change of variables. Then f has degree d, R = D ∪ {L₁ = 0} ∪ {L₂ = 0}, and #(R∖D) = 2 < (d−2)/2 when d ≥ 7. ∎

At λ = 1 + ε, (a) is the slack law −χ(X ∖ D) > 0 of the repository note UniformABCCurvesNumberFieldsAndTowers (Theorem B). Theorem 7 measures how much of that law survives at a fixed exponent. A three-point Belyi map (totally ramified over 0, 1, ∞) gives the largest possible ratio, n/#R = (2g+1)/3.

### 8. Exponent table

For each row, λ* is the threshold below which the standard abc deduction (with an explicit constant) gives an explicit bound. "At 3" says whether (J) settles the row. Every row is derived the same way as in §§1–7: write the radical in terms of the height and compare.

| Row (repository source) | Deduction used | λ* | At 3 (J) |
|---|---|---|---|
| S-unit equation u + v = w, SUNIT ∈ NP (EffectiveABCPutsHyperbolicThreeTermFamiliesInNP) | rad ≤ P | ∞ | yes: max < P^3 (Cor. 2) |
| Fermat–Catalan at signature with weight s (ThreeTermPowerRelationsUnderAbc; ABCLogicalStrengthAndDecisionBarrier Thm 4.2) | rad ≤ P·M^s | 1/s (≤ for unit coefficients) | yes iff s < 1/3; also s = 1/3 for unit coefficients (Cor. 3) |
| Fermat–Catalan over all hyperbolic signatures | max s = 41/42 | 42/41 | no |
| Pillai at (p, q); perfect-power differences in NP | rad ≤ rad(k)·M^{1/p+1/q} | 1/(1/p+1/q) | yes iff 1/p+1/q < 1/3 (Cor. 4) |
| Pillai over all (p, q) ≠ (2, 2) | max 5/6 | 6/5 | no |
| Mordell curves y² = x³ + k, Hall, ELLCOND, Szpiro (ExplicitABCCertificateBounds: "6/5 barrier") | c₄³ − c₆² = 1728Δ | 6/5 | no |
| n! + A = y^m (Brocard family) | rad(n!) = e^{O(n)} | m | yes for m ≥ 4 (Cor. 5); m = 2, 3 no |
| Erdős–Woods, length 3 | (y+1)² − y(y+2) = 1 | 2 | no |
| Erdős–Woods, length 7 | Lemma 6.1, degree 4 | 4 | yes (Thm 6) |
| Erdős–Woods, any pattern supporting a degree-d three-term identity | same | d | yes iff d ≥ 4 |
| Infinitely many non-Wieferich primes (Silverman) | 2^n − 1 = u_n v_n | 2 | no |
| Three consecutive powerful numbers | n² − 1 = (n−1)(n+1) | 4/3 | no (claimed separately by OpenAI) |
| Primitive sums of three k-full numbers | rad ≤ c^{3/k} | k/3 | yes for k ≥ 9 (and mixed k's with Σ1/k ≤ 1/3) |
| Rational points via a Q-Belyi map (Elkies; curves over ℤ) | Thm 7 | n/#(R∖D) | only g ≥ 5 with #R < g − 1 (Thm 7b) |
| Cubic Thue, THUE_d, cubic branch of BLIN₂ | Thm 7c | d/2 | no for d ≤ 6; binomial forms for d ≥ 7 |
| Perfect cuboid with a given face (genus-5 Humbert curve) | Thm 7 | needs a Q-Belyi map with #R = 3 | OPEN whether such a map exists |
| Any problem ≥_T H10(ℤ); H10(ℚ) given Z Diophantine in Q | soundness | none | never (Prop. 9) |

Two of the derivations not written out above:
- Silverman. Write 2^n − 1 = u v with u squarefree and v powerful. Then 2^n ≤ K(2u√v)^λ, and with u√v = √(u·2^n) this gives u ≫ 2^{n(2/λ − 1)}, which is useful only for λ < 2.
- Three consecutive powerful numbers. If n−1, n and n+1 are powerful, the triple 1 + (n²−1) = n² has rad = rad(n)rad(n−1)rad(n+1) ≤ (n(n−1)(n+1))^{1/2} < n^{3/2}, so n² ≤ K n^{3λ/2}, which needs λ < 4/3.

"λ*" is the exact threshold of the named deduction. These are method thresholds. We do not claim that the deduction cannot be replaced by a better one, except in Theorem 7, where the barrier is proved for every Q-Belyi map.

### 9. Decision barrier

**Proposition 9.** (a) Let SYS(R) be the problem of deciding whether a finite system of equations, each of the form x·y = z or x + 1 = y (with variables or the constants 0, 1 in each slot), has a solution in R. Then SYS(ℕ) is undecidable. If ℤ is Diophantine in ℚ (Bhargava–Burungale, arXiv 2611.16130, treated as established), then SYS(ℚ) is undecidable.
(b) Each equation x + 1 = y is the primitive triple (x, 1, x+1), and (J) applies to it, as does every form of abc. But no true statement, (J) included, can make SYS(ℕ) or SYS(ℚ) decidable. In particular, any r.e. theory T ⊇ EA that proves (J) and proves "SYS(ℕ) is decidable" proves its own inconsistency.

*Proof.* (a) Over ℕ: x + y = z holds iff either z = 0 and x = y = 0, or z = w + 1 for some w and (1 + xz)(1 + yz) = 1 + z²(1 + xy). Expanding, the last equation says z(x + y − z) = 0. Both sides of it unfold into the two shapes using auxiliary variables. So every Diophantine system over ℕ becomes a finite disjunction of SYS-instances, which is a disjunctive truth-table reduction from H10(ℕ), and H10(ℕ) is undecidable (MRDP). Over ℚ, use z ≠ 0 ⟺ ∃w (zw = 1), and handle z = 0 via x = m·y with m + 1 = 0. This reduces H10(ℚ), which is undecidable given the cited result, to SYS(ℚ).
(b) (J) is a Π⁰₁ sentence. If it is true and T is sound, T cannot prove that an undecidable set is decidable. The formal version is Theorem 3.1 of the repository note ABCLogicalStrengthAndDecisionBarrier: T + A ⊢ "S decidable" with T ⊢ "S ≥_T H10" gives T ⊢ ¬A. ∎

What this shows is where the line falls. (J) bounds a single primitive triple when its radical is small compared with its height (rows of §8 marked "yes"). A system in which the triples (x, 1, x+1) are coupled multiplicatively has no such radical control, and that alone gives Σ⁰₁-hardness. In characteristic p the comparison model is useless as a test: t^{p^N} + 1 = (t+1)^{p^N} violates every exponent there, while H10 over k(t) is undecidable (priority Fehm, arXiv 2612.11560, Cor. 1.6; see also the repository note ArtinSchreierH10).

## What is new relative to the sources

1. Theorem 1: the S-full packaging of (J) with s ≤ 1/3 and the explicit exponent 3/(1−3s). Neither Ju's preprint nor our notes contain it.
2. Corollary 2: S-unit bounds polynomial in P, and SUNIT ∈ NP without an abc hypothesis (previously exponential unconditionally, or conditional in our notes).
3. Corollary 3: the S-unit-coefficient Fermat–Catalan bound rad(ABC)^{24492}, uniform over signatures with s < 1/3, including the computation of s*. The unit-coefficient case is subsumed by OpenAI's claimed Beal theorem.
4. Corollary 4: Pillai's conjecture on 1/p + 1/q < 1/3 with bound |k| rad(k)^{156}, and the gap exponent (1−3s)/(4−3s).
5. Corollary 5: n! + A = y^m for m ≥ 4 with n < max(1.5·10^6, 13 log|A|), uniform in A.
6. Theorem 6: the Erdős–Woods conjecture with k = 7 via the degree-4 identity of Lemma 6.1. We found neither the identity nor the result in the supplied sources.
7. Theorem 7: the exponent-λ Belyi criterion #(R∖D) < −χ/(λ−1), and the barriers g > (3λ−1)/2 and d > 2λ.
8. Table 8: row-by-row thresholds λ*, and which repository rows become unconditional at exponent 3.
9. Proposition 9: an abc-shaped Σ⁰₁-complete class built from triples of S-unit type. Folklore-level; included for completeness.

## Enumeration-only data

All programs are C++ (g++ -O2 -std=c++17), and each runs in under a minute.
- sigstar.cpp confirms Lemma 1.1 by exact rational search: max 1/p+1/q+1/r < 1/3 is 2721/8164 at (4,13,157), and max 1/p+1/q < 1/3 is 17/52 at (4,13).
- ew_identity.cpp searches three-term identities among products of shifts (disjoint index sets, exponents ≤ 6, degree 4 to 12). It finds none in windows K ≤ 6 and twelve in K = 7 (exponents ≤ 3).
- erdos_woods.cpp checks Lemma 6.1 exactly for 1 ≤ y ≤ 10^5. Up to 3·10^6 it finds 10 pairs with equal radicals at shifts 0, 1 (the first at x = 1022). It finds 0 pairs at shifts 0, 1, 2, 0 pairs for the pattern {0,2,3,4,6} (which covers the y < 384 range of Theorem 6(a)), and 0 for shifts 0…6.
- pillai_gap.cpp lists the perfect powers ≤ 2^62 with exponent ≥ 4. Among the 3174 pairs in the region 1/p+1/q < 1/3 with 0 < |x^p − y^q| ≤ 10^7, the observed log|k|/log M always exceeds the proved exponent (1−3s)/(4−3s) by at least 0.45.

## Open questions

1. Does (J) give the Erdős–Woods conjecture with some k ∈ {3, 4, 5, 6}? Exponent 3 needs a different argument there: windows of length ≤ 6 support no degree-4 identity with exponents ≤ 6 and degree ≤ 12 (searched); a proof that none exists at any degree is also open.
2. Is the five-position pattern {0,2,3,4,6} free of solutions? Theorem 6(a) gives y < 384, and the enumeration finds none. A hand proof would make the pattern version a theorem.
3. Is there a Q-Belyi map with #R = 3 on the genus-5 Humbert curve attached to a perfect-cuboid face? Equivalently: does (J) decide some face of the perfect-cuboid problem?
4. For n! + A = y^3 and y² = x³ + k, which need exponent < 3 and < 6/5 respectively, does Ju's large-height slope 2.94385 (stated only as a heuristic in his Remark 1.2) yield anything after the fixed terms are absorbed?
5. For which finite sets I ⊂ ℕ is {(x, y) : x < y, rad(x+i) = rad(y+i) for all i ∈ I} finite? (J) settles every I that contains a translate of {0, 2, 3, 4, 6}, and I = {0, 1} gives an infinite set.
