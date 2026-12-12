# Proofs

Everything below uses only the following inputs:
- the abc inequality over Q as stated by Alpöge et al. (Dec 2026), statement AbcInequalityRationals;
- for row 5 of Corollary 4, the statement FourTermEquation;
- classical theorems, which are named where they are used.

## 0. The abc input and a normalisation

**Definitions.** For a nonzero integer N, rad(N) is the product of the distinct primes dividing N. Set tower(3, x) = 2^(2^(2^x)) and K_n = tower(3, 12n + 90).

**AbcInequalityRationals.** For every n ≥ 0 and all positive integers a, b with gcd(a, b) = 1 and a + b = c,

  c ≤ K_n · rad(abc)^(1 + 1/(n+1)).

**Lemma 0.** Let α, β, γ be nonzero, pairwise coprime integers with α + β + γ = 0. Then for every n,

  max(|α|, |β|, |γ|) ≤ K_n · rad(αβγ)^(1 + 1/(n+1)).

*Proof.* Two of the three numbers have the same sign, and the third has the opposite sign. Its absolute value is the largest: if, say, α, β > 0 > γ, then |γ| = α + β. Put a = α, b = β, c = |γ|. These are positive, gcd(a, b) = 1, and a + b = c. Moreover rad(abc) = rad(αβγ). The other sign patterns are the same after multiplying everything by −1. ∎

**Remark.** If x + y = z holds with gcd(x, y) = g, then g divides z. The numbers x/g, y/g, z/g are pairwise coprime, because any common prime of two of them divides the third.

## 1. Pillai's conjecture with arbitrary coefficients (Theorem 1)

**Statement.** Let A, B, C be nonzero integers. Let x, y be integers with |x|, |y| ≥ 2, and m, n ≥ 2 with (m, n) ≠ (2, 2). If A x^m − B y^n = C, then

  H := max(|A x^m|, |B y^n|) ≤ K_11^(72/7) |ABC|^(78/7).

(If x or y could equal ±1, the exponent attached to it would be unconstrained. That is why |x|, |y| ≥ 2 is part of the standard formulation.)

*Proof.* Let g = gcd(A x^m, B y^n). Then g divides C. Put u = A x^m / g, v = B y^n / g, w = C / g. All three are nonzero, because x, y, C ≠ 0. They satisfy u − v − w = 0 and are pairwise coprime, by the Remark. By Lemma 0 applied to (u, −v, −w), with ε = 1/(k+1),

  H / g ≤ max(|u|, |v|, |w|) ≤ K_k · rad(uvw)^(1+ε).

The three radicals are bounded as follows:
- rad(u) divides rad(A)·rad(x), so rad(u) ≤ |A||x|;
- likewise rad(v) ≤ |B||y|;
- rad(w) ≤ |w| = |C|/g.

Since rad(uvw) ≤ rad(u) rad(v) rad(w),

  H / g ≤ K_k (|ABC| |xy| / g)^(1+ε),   so   H ≤ K_k |ABC|^(1+ε) |xy|^(1+ε) g^(−ε) ≤ K_k |ABC|^(1+ε) |xy|^(1+ε).

Next, |x|^m ≤ |A x^m| ≤ H, so |x| ≤ H^(1/m). Likewise |y| ≤ H^(1/n). Hence |xy| ≤ H^(1/m + 1/n). For m, n ≥ 2 with (m, n) ≠ (2, 2) we have 1/m + 1/n ≤ 1/2 + 1/3 = 5/6. Therefore

  H^(1 − (5/6)(1+ε)) ≤ K_k |ABC|^(1+ε).

Take k = 11, so ε = 1/12. Then 1 − (5/6)(13/12) = 7/72 and 1 + ε = 13/12, which gives H ≤ K_11^(72/7) |ABC|^((13/12)(72/7)) = K_11^(72/7) |ABC|^(78/7). ∎

**Corollary 1.1.** For fixed A, B, C, the solutions satisfy |x|, |y| ≤ H and m, n ≤ log₂ H. So the solution set is finite and computable by direct search. This is Pillai's conjecture as stated in the list, in explicit form.

**Remark.** The case A = B = 1, C = k was done with a different choice of ε in VariableExponentFermatAndPillaiEquationsUnderAnnouncedAbc. The new ingredient here is the bookkeeping with g = gcd(Ax^m, By^n), which divides C, for general coefficients.

## 2. Hall's conjecture (Theorem 2)

**Statement.** Let x, y be integers with x ≥ 2 and x³ ≠ y², and put k = x³ − y². Then for every n ≥ 5,

  |k| ≥ 2^(−1/2) K_n^(−(n+1)/(n+2)) x^(1/2 − 3/(n+2)).

*Proof.* There are three cases.

**Case |k| ≥ x³.** The claim holds, since the right-hand side is at most x^(1/2).

**Case y = 0.** Then |k| = x³, which is the previous case.

**Main case: y ≠ 0 and |k| < x³.** Then y² = x³ − k < 2x³, so |y| < √2·x^(3/2).

Let g = gcd(x³, y²). Then g divides k. Put P = x³/g, Q = y²/g, R = k/g. These are nonzero and pairwise coprime, and P − Q − R = 0. By Lemma 0 with ε = 1/(n+1),

  x³/g ≤ K_n rad(PQR)^(1+ε).

The radicals satisfy rad(P) ≤ x, rad(Q) ≤ |y| < √2 x^(3/2) and rad(R) ≤ |k|/g. Hence

  x³/g ≤ K_n (√2 x^(5/2) |k| / g)^(1+ε),   and so   x³ ≤ K_n (√2 x^(5/2) |k|)^(1+ε) g^(−ε) ≤ K_n (√2 x^(5/2) |k|)^(1+ε).

Raising to the power 1/(1+ε):

  |k| ≥ 2^(−1/2) K_n^(−1/(1+ε)) x^(3/(1+ε) − 5/2).

Here 1/(1+ε) = (n+1)/(n+2), and 3(n+1)/(n+2) − 5/2 = (n − 4)/(2(n+2)) = 1/2 − 3/(n+2). ∎

**Corollary 2.1 (Hall's conjecture, ε-form, explicit).** For ε > 0 let n = max(5, ⌈3/ε⌉). Then 3/(n+2) < ε, and for x ≥ 2 with x³ ≠ y²,

  |y² − x³| > c(ε) x^(1/2 − ε),   where c(ε) = 2^(−1/2) K_n^(−1) ≤ 2^(−1/2) K_n^(−(n+1)/(n+2)).

The inequality is strict because K_n^(-1) < K_n^(-(n+1)/(n+2)) and x^(1/2 - 3/(n+2)) ≥ x^(1/2 - ε).

**Remark (what is not reached).** The strong form, ε = 0, is not obtained this way. It is not known to follow from abc. Danilov (1982) and Elkies (2000) give infinitely many x with |x³ − y²| ≪ x^(1/2), so no improvement of the exponent 1/2 is possible.

## 3. Fermat–Catalan (Theorem 3)

**Statement.** Let a, b, c be coprime positive integers and m, n, k positive integers with 1/m + 1/n + 1/k < 1 and a^m + b^n = c^k. Then c^k ≤ K_41^1764.

*Proof.* A common prime of two of a^m, b^n, c^k divides the third, so the three numbers are pairwise coprime. Positive integers with 1/m + 1/n + 1/k < 1 satisfy 1/m + 1/n + 1/k ≤ 41/42; the maximum is attained at (2, 3, 7). Since a^m < c^k we have a < c^(k/m), and likewise b < c^(k/n). Hence rad(a^m b^n c^k) ≤ abc ≤ c^(k(1/m + 1/n + 1/k)) ≤ c^(41k/42). By AbcInequalityRationals with n = 41 (ε = 1/42),

  c^k ≤ K_41 c^((41k/42)(43/42)) = K_41 c^(1763k/1764),

so c^(k/1764) ≤ K_41. ∎

Consequently there are finitely many triples (a^m, b^n, c^k). Each of a, b, c is at least 2, except that one of a, b may equal 1. In that case 1 + b^n = c^k, which by Mihăilescu's theorem has only 1 + 2³ = 3², so its signature is (·, 3, 2). Either way, each exponent attached to a base at least 2 is at most log₂ K_41^1764. The Fermat–Catalan conjecture asks for exactly this finiteness. The ten known solutions are a complete list if and only if a finite search below K_41^1764 finds nothing else.

## 4. Beal (Corollary 4, row 1)

A counterexample to Beal's conjecture is a solution of A^x + B^y = C^z in positive integers with x, y, z ≥ 3 and no common prime factor of A, B, C. By the argument in §3, A^x, B^y, C^z are then pairwise coprime. If (x, y, z) ≠ (3, 3, 3), then 1/x + 1/y + 1/z < 1, and Theorem 3 gives C^z ≤ K_41^1764 and x, y, z ≤ 1764 log₂ K_41. The signature (3, 3, 3) has no solutions in positive integers, by Euler's case of Fermat's Last Theorem.

So Beal's conjecture is equivalent to the absence of a pairwise coprime solution with C^z ≤ K_41^1764. This is a bounded universal statement, and hence decidable. VariableExponentFermatAndPillaiEquationsUnderAnnouncedAbc records the same box in the form 2^(1764·2^(2^582)).

## 5. Brocard (Corollary 4, row 2)

**Theorem 5.** Every solution of n! + 1 = m² satisfies n ≤ 4 log K_1 = 4 log 2 · 2^(2^102).

*Proof.* We may assume n ≥ 3300, since otherwise the claim holds. Apply Lemma 0 to 1 + n! = m². This is coprime, because gcd(n!, 1) = 1. We use ε = 1/2 and K_1. Every prime factor of m exceeds n, so

  rad(n! · m²) = rad(n!) rad(m) ≤ e^(θ(n)) m,

where θ is Chebyshev's function. Hence m² ≤ K_1 (e^(θ(n)) m)^(3/2). That gives m^(1/2) ≤ K_1 e^(1.5 θ(n)), so m² ≤ K_1^4 e^(6 θ(n)).

By Rosser–Schoenfeld, θ(n) < 1.01624 n. Also n! ≥ (n/e)^n. Therefore

  n log n − n ≤ log n! < log m² ≤ 4 log K_1 + 6.1 n,

and so n (log n − 7.1) ≤ 4 log K_1. For n ≥ 3300, log n − 7.1 ≥ 1, which gives n ≤ 4 log K_1. ∎

This is Overholt's implication made explicit. The general form n! + A = y^m is EffectiveABCPutsHyperbolicThreeTermFamiliesInNP, Theorem 3. So Brocard's problem has finitely many solutions, and n = 4, 5, 7 are all of them if and only if a search to n ≤ 2.78·2^(2^102) finds no others. Berndt and Galway searched to 10⁹.

## 6. Entries that do not move, and why

- **Erdős–Moser, Σ_{i=1}^{m−1} i^k = m^k.** The left side has m − 1 terms, so no fixed-length unit or abc equation is attached. For fixed k the equation is a single polynomial equation in m, so finitely many solutions is trivial. The problem is that k is unbounded. None of the 41 statements bounds k in terms of m, or the reverse, for sums whose length grows. FourTermEquation needs exactly four terms. No package.
- **Markov uniqueness.** The Markov surface x² + y² + z² = 3xyz has dense integral points. The conjecture is about injectivity of the map from triples to their maximum, not about a height bound. Lang–Vojta for log general-type pairs does not apply.
- **Erdős–Straus.** This is an existence statement, so it is Π⁰₂ (for every n there exist x, y, z). Height bounds limit solutions; they do not produce them.
- **Sums of three cubes, sums of four cubes.** For x³ + y³ + z³ = k the pair (P³, cubic surface plus the plane at infinity) has log Kodaira dimension < 2. Integral points are expected to be dense when k ≢ ±4 mod 9, so the Lang–Vojta part of the 41 statements says nothing. Four cubes is likewise an existence question.
- **Congruent number problem.** By Tunnell's theorem, deciding the problem for every n requires the rank part of BSD. None of the 41 statements controls ranks of elliptic curves.

## 7. Lander–Parkin–Selfridge with four terms (Corollary 4, row 5)

For k ≥ 7 with k ≠ 8, FourTermEquation over Q with c = (1, 1, −1, −1) or c = (1, 1, 1, −1) gives the following. Every primitive integer solution of x₁^k + x₂^k = x₃^k + x₄^k, or of x₁^k + x₂^k + x₃^k = x₄^k, with no vanishing two-term subsum satisfies k log max|x_i| ≤ ack(13, 30). The bound holds because h(c⁻¹) = 0, no prime is bad for c, and the discriminant of Q is 1. See VariableExponentFourTermEquationsUnderAnnouncedBound, Corollary 3, for the reading of the Lean statement and for the reduction of the height-zero cases.

"No vanishing two-term subsum" is exactly non-triviality in the sense of Lander–Parkin–Selfridge. The case with a zero coordinate is Fermat's equation, which has no solutions by Wiles. So the Lander–Parkin–Selfridge statement for m + n = 4, with k ≥ 7 and k ≠ 8, is equivalent to a bounded search with k ≤ ack(13, 30)/log 2 and max|x_i| ≤ e^(ack(13,30)/k).
