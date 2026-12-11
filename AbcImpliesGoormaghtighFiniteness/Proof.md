# Proofs: abc implies that Goormaghtigh's equation has finitely many solutions

**Status: written proof, not independently audited. Every finiteness statement is CONDITIONAL on an abc inequality; Proposition 5 is unconditional.**

## 0. Setting and notation

Goormaghtigh's equation is

  (x^m − 1)/(x − 1) = (y^n − 1)/(y − 1),  with integers y > x ≥ 2, m > n ≥ 3.   (G)

This is the normalisation of Bennett–Garbuz–Marten and of arXiv 2410.03677: the smaller base x carries the longer representation (larger exponent m). (The list of unsolved problems writes the same equation with the roles of x and y exchanged.) If (x^m−1)/(x−1) = (y^n−1)/(y−1) with x, y ≥ 2 and m > n ≥ 3, then automatically y > x, since for y ≤ x the right side would be at most (x^n−1)/(x−1) < (x^m−1)/(x−1). The common value is N. The conjecture is that the only solutions are (x, y, m, n) = (2, 5, 5, 3) and (2, 90, 13, 3), that is, N = 31 and N = 8191.

Write f_k(t) = (t^k − 1)/(t − 1) = 1 + t + … + t^{k−1}, and rad(u) for the product of the distinct primes dividing a positive integer u.

**Hypothesis abc(η, K)** (η ≥ 1, K ≥ 1): for all coprime positive integers a, b with a + b = c,

  c ≤ K · rad(abc)^η.

Remarks. (1) Since rad(abc) ≥ 2, abc(η, K) implies abc(η′, K) for every η′ ≥ η. (2) The abc conjecture of Oesterlé and Masser says that for every η > 1 some K = K(η) makes abc(η, K) true. (3) The announced statement `AbcInequalityRationals` (Alpöge and coauthor, December 2026, a named input used only in Corollary 3) asserts abc(1 + 1/(k+1), K_k) for every k ≥ 0 with K_k = tower(3, 12k + 90) = 2^(2^(2^(12k+90))).

**Lemma 0.** For every solution of (G): y^{n−1} < N < 2x^{m−1}; in particular y < (2x^{m−1})^{1/(n−1)}.

*Proof.* N = f_n(y) = y^{n−1} + (lower positive terms) > y^{n−1}. And N = f_m(x) = (x^m − 1)/(x − 1) < x^m/(x − 1) ≤ 2x^{m−1} because x/(x − 1) ≤ 2 for x ≥ 2. ∎

## 1. The case n = 3 (length three)

**Lemma 1 (completing the square).** If (G) holds with n = 3, put

  A = (x − 1)(2y + 1)²,  B = 3x + 1,  C = 4x^m.

Then A + B = C, A, B ≥ 1, and g := gcd(A, B) divides 4.

*Proof.* With n = 3, N = y² + y + 1, so 4N = (2y+1)² + 3. Multiply by (x − 1) and use N(x − 1) = x^m − 1: (x−1)(2y+1)² + 3(x−1) = 4x^m − 4, i.e. (x−1)(2y+1)² + (3x+1) = 4x^m. Positivity is clear as x ≥ 2. Any common divisor of A and B divides C = A + B, hence divides gcd(3x+1, 4x^m). A prime p dividing x and 3x+1 divides 1, so gcd(3x+1, x^m) = 1 and gcd(3x+1, 4x^m) divides 4. ∎

Check on the known solutions: (2, 5, 5, 3) gives 121 + 7 = 128; (2, 90, 13, 3) gives 181² + 7 = 2^15, i.e. 32761 + 7 = 32768.

**Theorem 1.** Assume abc(η, K) with 1 ≤ η < 12/11. Every solution of (G) with n = 3 and m ≥ 6 satisfies

  x^{E₃} ≤ 26^η K,  where E₃ = m − η(m + 5)/2 ≥ (6 − 11η/2) + (1 − η/2)(m − 6) > 0.

In particular x ≤ (26^η K)^{1/(6 − 11η/2)} and m ≤ 6 + (log₂(26^η K))/(1 − η/2).

*Proof.* Let a = A/g, b = B/g, c = C/g with A, B, C, g from Lemma 1. Then a, b ≥ 1 are coprime and a + b = c, so abc(η, K) gives c ≤ K rad(abc)^η.

Lower bound for c: g | 4, so c = 4x^m/g ≥ x^m.

Upper bound for the radical: rad(abc) ≤ rad(ABC) ≤ rad(x − 1)·rad(2y + 1)·(3x + 1)·rad(4x^m) ≤ (x − 1)(2y + 1)(3x + 1)·2x. Now (x − 1)(3x + 1) = 3x² − 2x − 1 < 3x², so 2x(x−1)(3x+1) < 6x³. Also 2y + 1 ≤ 3y, and by Lemma 0 with n = 3, y < √2·x^{(m−1)/2}. Hence

  rad(abc) < 6x³ · 3√2 · x^{(m−1)/2} = 18√2 · x^{(m+5)/2} < 26 · x^{(m+5)/2}.

Combining, x^m ≤ K · 26^η · x^{η(m+5)/2}, i.e. x^{E₃} ≤ 26^η K. For the lower bound on E₃ write E₃ = m(1 − η/2) − 5η/2 = (6 − 11η/2) + (1 − η/2)(m − 6); both terms are positive (the first since η < 12/11, the second since η < 2 and m ≥ 6). Since x ≥ 2, x^{E₃} ≥ 2^{E₃}, which gives the bound on m; since E₃ ≥ 6 − 11η/2, the bound on x follows. ∎

**Remaining small exponents for n = 3.** For m ∈ {4, 5} (recall m > n = 3), the only solution is (2, 5, 5, 3): this is the theorem of Makowski and Schinzel (Mathesis 68 (1959)) that the only solution of (G) with m ≤ 5 is (2, 5, 5, 3), restated as Theorem 2 of Bennett–Garbuz–Marten (Publ. Math. Debrecen 96 (2020)). The case (3, 5) is also covered by Yuan (J. Number Theory 112 (2005)), who solved n = 3 with m odd, and (3, 4) by Bennett–Garbuz–Marten, Theorem 4 (m = n + 1, 3 ≤ n ≤ 17). These are unconditional.

## 2. The case n ≥ 4

**Lemma 2.** For every solution of (G),

  A′ := y^n(x − 1),  B′ := y − x,  C′ := x^m(y − 1)

satisfy A′ + B′ = C′ and A′, B′ ≥ 1. With g′ = gcd(A′, B′) and a = A′/g′, b = B′/g′, c = C′/g′, the integers a, b, c are pairwise coprime and

  rad(abc) ≤ xy(x − 1)(y − 1)(y − x)/g′.

*Proof.* (G) is equivalent to (x^m − 1)(y − 1) = (y^n − 1)(x − 1), i.e. x^m(y−1) − (y−1) = y^n(x−1) − (x−1), i.e. x^m(y − 1) = y^n(x − 1) + (y − x). Positivity: x ≥ 2 and y > x. Since gcd(a, b) = 1 and a + b = c, the three are pairwise coprime, so rad(abc) = rad(a)rad(b)rad(c). Now rad(a) ≤ rad(A′) ≤ rad(y)rad(x−1) ≤ y(x − 1), rad(b) ≤ b = (y − x)/g′, and rad(c) ≤ rad(C′) ≤ x(y − 1). ∎

(This is the triple of the abc argument attributed to C. Pomerance in arXiv 2410.03677v3. The difference below is that we keep the factor y − 1 of c and the factor 1/g′ of rad(b); the published argument bounds c only by x^m and rad(abc) by x²y³, which loses exactly the lengths n = 3, 4.)

**Theorem 2.** Assume abc(η, K) with 1 ≤ η < 19/18. Every solution of (G) with n ≥ 4 satisfies

  x^{E} ≤ 2K,  where E = E(m, n, η) = m − 2η − (3η − 1)(m − 1)/(n − 1).

Moreover E ≥ (19/3 − 6η) + ((4 − 3η)/3)(m − 5) > 0 for all m > n ≥ 4. Consequently

  x ≤ (2K)^{1/(19/3 − 6η)},  m ≤ 5 + 3·log₂(2K)/(4 − 3η),

and y < (2x^{m−1})^{1/3}.

*Proof.* By Lemma 2 and abc(η, K):

  x^m(y − 1)/g′ = c ≤ K rad(abc)^η ≤ K (xy(x − 1)(y − 1)(y − x))^η · g′^{−η}.

Multiply by g′ and use g′^{1−η} ≤ 1 (as η ≥ 1): x^m(y − 1) ≤ K (xy(x−1)(y−1)(y−x))^η. Using x − 1 < x and y − x < y, the right side is at most K x^{2η} y^{2η} (y − 1)^η. Dividing by y − 1 ≥ 1 and using (y − 1)^{η−1} ≤ y^{η−1}:

  x^m ≤ K x^{2η} y^{3η − 1}.

By Lemma 0, y^{3η−1} < 2^{(3η−1)/(n−1)} x^{(3η−1)(m−1)/(n−1)}, and 2^{(3η−1)/(n−1)} ≤ 2^{(3η−1)/3} < 2 because η < 4/3. Hence x^E < 2K.

Lower bound for E. For fixed η, ∂E/∂m = 1 − (3η−1)/(n−1) ≥ 1 − (3η−1)/3 = (4 − 3η)/3 > 0, and E is nondecreasing in n because 3η − 1 > 0 and m − 1 > 0. So, for m > n ≥ 4 (whence m ≥ 5), E(m, n, η) ≥ E(m, 4, η) = E(5, 4, η) + (m − 5)(1 − (3η−1)/3), and E(5, 4, η) = 5 − 2η − 4(3η − 1)/3 = 19/3 − 6η, which is positive exactly when η < 19/18. The bounds on x and m follow from x^E < 2K with x ≥ 2, and the bound on y from Lemma 0 with n ≥ 4. ∎

The threshold is sharp for the method: at (n, m) = (4, 5) and η ≥ 19/18 the exponent E is ≤ 0 and the inequality gives nothing.

## 3. Finiteness and the explicit bound

**Theorem 3 (finiteness).** If abc(η, K) holds for some η < 19/18 and some K, then (G) has only finitely many solutions, all with

  x ≤ max((26^η K)^{1/(6 − 11η/2)}, (2K)^{1/(19/3 − 6η)}),  m ≤ max(6 + log₂(26^η K)/(1 − η/2), 5 + 3 log₂(2K)/(4 − 3η)),  n < m,

and y < (2x^{m−1})^{1/(n−1)}. In particular the abc conjecture (Oesterlé–Masser) implies that Goormaghtigh's equation has only finitely many solutions, and hence that there are only finitely many Goormaghtigh numbers N, and finitely many Goormaghtigh primes.

*Proof.* Since 19/18 < 12/11, both Theorems 1 and 2 apply. Every solution has either n = 3 and m ≤ 5 (only (2, 5, 5, 3), §1), or n = 3 and m ≥ 6 (Theorem 1), or n ≥ 4 (Theorem 2). In each case x and m are bounded as stated, n < m, and y is bounded by Lemma 0. A bounded region of Z⁴ is finite. ∎

**Corollary 3 (explicit form under the announced inequality).** Assume the announced `AbcInequalityRationals` at k = 18, that is, abc(20/19, K) with K = K₁₈ = tower(3, 306). Then every solution of (G) satisfies

  x ≤ (2K₁₈)^{57},  m ≤ (57/16)(log₂(2K₁₈) + 3),  y < (2x^{m−1})^{1/(n−1)}.

So Goormaghtigh's conjecture is equivalent to the absence of solutions in this explicit box, a finite (astronomically large) check.

*Proof.* With η = 20/19: 19/3 − 6η = 1/57, so Theorem 2 gives x ≤ (2K)^{57}; and (4 − 3η)/3 = 16/57, so m ≤ 5 + (57/16) log₂(2K) ≤ (57/16)(log₂(2K) + 3) (in fact the same computation gives E ≥ 16m/57 − 3). For n = 3 and m ≥ 6, use abc(13/12, K), which follows from abc(20/19, K) by Remark (1): then 6 − 11η/2 = 1/24 and 1 − η/2 = 11/24, so x ≤ (35K)^{24} (as 26^{13/12} < 35) and m ≤ 6 + (24/11) log₂(35K). For K ≥ 35 both are below the stated bounds: (35K)^{24} ≤ (2K)^{57} since K^{33} ≥ 35^{24}, and 6 + (24/11) log₂(35K) ≤ (57/16)(log₂(2K) + 3) once log₂ K ≥ 2. ∎

**Logical form.** Goormaghtigh's conjecture is a Π⁰₁ sentence (each candidate (x, y, m, n) is checked by a bounded computation). The finiteness statement "finitely many solutions" is a priori Σ⁰₂. Under abc(η, K) with η < 19/18 and K explicit, Theorem 3 bounds every solution explicitly, so finiteness becomes provable and the conjecture becomes equivalent to a bounded (Δ⁰₀) sentence: it is decidable by a finite search, although the announced constant makes that search infeasible.

## 4. An unconditional reformulation: length-three solutions are abc records

The quality of a coprime triple a + b = c is q = log c / log rad(abc). The largest quality known is that of Reyssat's triple 2 + 3^{10}·109 = 23^5, q ≈ 1.6299.

**Proposition 5 (unconditional).** Every solution of (G) with n = 3 yields, through Lemma 1, a coprime triple of quality

  q ≥ 2m / (m + 5 + 2 log 26 / log x) ≥ 2m / (m + 14.41).

In particular any solution with n = 3 and m ≥ 64 gives a triple of quality > 1.632, above the largest quality currently known.

*Proof.* From the proof of Theorem 1, c ≥ x^m and rad(abc) < 26 x^{(m+5)/2}. So q ≥ m log x / (log 26 + ((m+5)/2) log x), which is the first bound; x ≥ 2 gives 2 log 26/log 2 < 9.41 and the second. At m = 64 the second bound is 128/78.41 > 1.632, and it increases with m. ∎

The statement about records is empirical (it refers to the list of known triples), not a theorem. For the known solution (2, 90, 13, 3) the triple is 181² + 7 = 2^{15}, with q = log 32768/log 2534 ≈ 1.3266.

## 5. What is and is not proved

- Proved unconditionally: Lemmas 0–2, Proposition 5, the reduction of (G) to the two three-term identities.
- Proved conditionally on abc(η, K) for one η < 19/18 (in particular on the abc conjecture): finiteness of all solutions of (G), with explicit bounds in terms of K (Theorems 1–3).
- Proved conditionally on the announced `AbcInequalityRationals` (named input, at k = 18 only): the explicit box of Corollary 3, hence decidability of the conjecture by a finite search.
- Not proved: Goormaghtigh's conjecture itself, unconditional finiteness, or any feasible search bound. Uses, as cited unconditional input, only Makowski–Schinzel for m ≤ 5.
