# Proofs of six OEIS conjectures around Thue–Morse transforms and A003160

All six statements are first-order statements about the Thue–Morse word and the sequence of integers with even 2-adic
valuation, so they lie in the decidable theory of 2-automatic sequences (Büchi arithmetic). Below each is settled by a
short hand proof; `verify.cpp` re-checks every statement numerically from the OEIS definitions.

## Statements (quoted from the OEIS, as of 2026-12-07)

1. **A285972** ({10->1}-transform of the Thue–Morse word A010060), FORMULA: "Conjecture: a(n) = A285960(n-1)." (R. J. Mathar, May 08 2017). A285960 is the {01->1}-transform of A010060; both have offset 1.
2. **A286044** ({011->0}-transform of A010060), FORMULA: "Conjecture: a(n) = b(b(n - 2)) - b(b(n - 3)) for n > 3, where b is A003160." (Velin Yanev, Feb 16 2026).
3. **A286045** (positions of 0 in A286044), COMMENT: "Conjecture: a(n)/n -> 4/3."
4. **A003157**, COMMENT: "These are the positions of 1 in A286044; complement of A286045; conjecture: a(n)/n -> 4." (Clark Kimberling, May 07 2017).
5. **A003160** (a(1)=a(2)=1, a(n) = n - a(a(n-1)) - a(a(n-2))), COMMENT: "Sequence of indices n where a(n-1) < a(n) appears to be given by A003156." (Joerg Arndt, May 11 2010).
6. **A003160**, FORMULA: "a(n) = A003159(n + 1) - (n + 1)." (Velin Yanev, Jan 27 2026), and A003157 FORMULA "a(n) = A003158(n) + 1 = A036554(n) + n" (Philippe Deléham, Feb 22 2004); both stated without proof. They are proved here as Theorems 4 and 3 because the other proofs use them.

A003156, A003157, A003158 are defined (N. J. A. Sloane's definition in A003156, after Carlitz, Scoville and Hoggatt,
Fibonacci Quarterly 10 (1972)) by a(1)=1, b(1)=3, c(1)=2 and, for n ≥ 2, a(n) = mex{a(i), b(i), c(i) : i < n},
b(n) = a(n) + 2n, c(n) = b(n) - 1.

## Notation and four facts

x = x(0)x(1)x(2)... is the Thue–Morse word, x(j) = s₂(j) mod 2. v(m) is the 2-adic valuation. E = A003159 =
{m ≥ 1 : v(m) even}, with elements e(1) < e(2) < ... and e(0) := 0. C(N) = |E ∩ [1,N]| and
f(N) = N − C(N) = #{1 ≤ m ≤ N : v(m) odd}.

- **(F1)** For m ≥ 1, x(m−1) ≠ x(m) iff m ∈ E, since s₂(m) = s₂(m−1) + 1 − v(m).
- **(F2)** v(m) is odd iff m = 2m′ with m′ ∈ E. Hence f(N) = C(⌊N/2⌋), the n-th integer of odd valuation is 2e(n), and f(2e(n)) = n.
- **(F3)** Every odd number lies in E, so two consecutive integers are never both outside E; e(n+1) − e(n) ∈ {1,2}, equal to 2 iff e(n)+1 ∉ E. Also f(N) − f(N−1) = [N ∉ E].
- **(F4)** For M ≥ 0 let next(M) be the least element of E above M. Then e(C(M)+1) = next(M) and f(next(M)) = f(M+1). (If M+1 ∈ E this is trivial; otherwise M+1 is even, M+2 is odd, next(M) = M+2 ∈ E and f(M+2) = f(M+1).)

Iterating C(N) = N − C(⌊N/2⌋) gives C(N) = Σ_{i≥0} (−1)^i ⌊N/2^i⌋, so |C(N) − 2N/3| ≤ log₂N + 2 and e(n)/n → 3/2.

## Theorem 1 (statement 1)

Two occurrences of 10 can never overlap, so the left-to-right {10->1} replacement deletes exactly the letters 0 that
immediately follow a 1, and {01->1} deletes exactly the letters 0 that immediately precede a 1. In x every maximal
block of 0s is followed by a 1 (x is not eventually constant), and every maximal block of 0s except the initial one
is preceded by a 1. So {01->1} shortens every 0-block by one letter, and {10->1} shortens every 0-block except the
initial one. The initial block is the single letter x(0) = 0 (x(1) = 1). Therefore
{10->1}(x) = 0 · {01->1}(x), that is A285972(1) = 0 and A285972(n) = A285960(n−1) for all n ≥ 2. ∎

## Theorem 2 (structure of A286044)

011 has no self-overlap, so {011->0} replaces disjoint occurrences. Since 111 does not occur in x and x(0) = 0, the
occurrences of 011 correspond exactly to the maximal blocks 11, and the transform deletes every maximal block 11.
Because x(2i) ≠ x(2i+1), every maximal block of length 2 is P_k = x(2k−1)x(2k) for some k ≥ 1, and
x(2k−1) = 1 − x(k−1), x(2k) = x(k). Write y = A286044 (offset 1). Then

y = 0 · g(x(0)x(1)) g(x(1)x(2)) g(x(2)x(3)) ...,  g(01) = ε, g(10) = 00, g(00) = 10, g(11) = 01.

So y(1) = 0 and the r-th nonempty block occupies positions 2r, 2r+1. Let r(k) = #{1 ≤ i ≤ k : x(i−1)x(i) ≠ 01}.

**Lemma.** C(2k) = 2r(k) + x(k).
Proof. The odd m ≤ 2k contribute k to C(2k); m = 2i (1 ≤ i ≤ k) lies in E iff x(2i−1) ≠ x(2i) iff x(i−1) = x(i).
So C(2k) = k + #eq, where #eq, #01, #10 count i ≤ k by the pair x(i−1)x(i). Then
2r(k) + x(k) = 2k − 2·#01 + x(k), and x(k) = x(0) + #01 − #10 = #01 − #10, so 2r(k) + x(k) = 2k − #01 − #10 = k + #eq. ∎

**Proposition 2a.** y(n) = 1 iff e(n) is even. The j-th 1 of y is at position 2e(j) + j.
Proof. The 1s of y are one per k with x(k−1) = x(k), at position 2r(k) if x(k) = 0 and 2r(k)+1 if x(k) = 1, i.e. at
C(2k) by the Lemma. For such k, x(2k−1) = 1 − x(k−1) ≠ x(k) = x(2k), so 2k ∈ E by (F1) and 2k = e(C(2k)). Conversely,
if e(n) = 2k is even then x(2k−1) ≠ x(2k) forces x(k−1) = x(k), and n = C(2k). Finally x(k−1) = x(k) iff k ∉ E iff
k = 2e(j) (F2); the j-th such k gives position C(4e(j)) = 4e(j) − f(4e(j)) = 4e(j) − C(2e(j)) = 2e(j) + f(2e(j)) = 2e(j) + j. ∎

## Theorem 3 (Deléham's formulas; Carlitz–Scoville–Hoggatt triple)

A003156(n) = 2e(n) − n, A003157(n) = 2e(n) + n, A003158(n) = 2e(n) + n − 1.

Proof. Put X(n) = 2e(n) − n, Y(n) = 2e(n) + n, Z(n) = Y(n) − 1, and Y(0) = 0. X is strictly increasing. Fix n ≥ 1 and
let m_n = 2e(n) − n. By (F2) C(2e(n)) = 2e(n) − f(2e(n)) = m_n, and 2e(n) ∉ E while
2e(n) ± 1 ∈ E, so e(m_n) = 2e(n) − 1 and e(m_n + 1) = 2e(n) + 1. Hence X(m_n) = Y(n) − 2 and X(m_n + 1) = Y(n) + 1.
With m_0 = 0 (X(1) = 1 = Y(0) + 1), the values X(m_{n−1}+1), ..., X(m_n) are m_n − m_{n−1} = Y(n) − Y(n−1) − 2 strictly
increasing integers lying in [Y(n−1)+1, Y(n)−2], an interval of exactly that size, so they fill it. Together with
Z(n) = Y(n) − 1 and Y(n), the interval (Y(n−1), Y(n)] is covered exactly once. Hence X, Y, Z partition the positive
integers. With a(n) := X(n), b(n) := Y(n) = a(n) + 2n, c(n) := Z(n) = b(n) − 1 and a(1), b(1), c(1) = 1, 3, 2, the mex
rule holds: an integer t < a(n) is either some a(i), necessarily with i < n, or some b(j) or c(j); in the latter case j < n,
because j ≥ n would give t ≥ c(j) = a(j) + 2j − 1 > a(j) ≥ a(n). And a(n) itself is not a b(i) or c(i). By induction the
mex recursion produces exactly X, Y, Z. ∎

Since A036554(n) = 2e(n) by (F2), this is Deléham's "A003157(n) = A003158(n) + 1 = A036554(n) + n".

## Corollary (statements 3 and 4)

By Proposition 2a and Theorem 3 the positions of 1 in A286044 are exactly A003157 (Kimberling's identification), and
A286045 is its complement. A003157(n)/n = 2e(n)/n + 1 → 4. The number of 1s of A286044 up to N is therefore N/4 + o(N),
so the n-th zero satisfies A286045(n)/n → 4/3. ∎

## Theorem 4 (statement 6: Yanev's formula for A003160)

Let b(n) = e(n+1) − (n+1) = f(e(n+1)). Then b = A003160.

Proof. b(1) = e(2) − 2 = 1, b(2) = e(3) − 3 = 1. For m ≥ 1, (F2) gives b(m) = C(M) with M = ⌊e(m+1)/2⌋, and (F4) gives
b(b(m)) = f(e(C(M)+1)) = f(next(M)) = f(M+1). So for n ≥ 3, writing A = e(n−1), B = e(n), D = e(n+1), α = ⌊A/2⌋,
β = ⌊B/2⌋, the recurrence b(n) = n − b(b(n−1)) − b(b(n−2)) reads f(D) + f(β+1) + f(α+1) = n. Using n = C(B) = B − f(B),
f(D) = f(B) + (D − B − 1) (F3) and f(B) = C(β) = β − f(β), it is equivalent to

(∗)  2β − 2f(β) + f(β+1) + f(α+1) = 2B + 1 − D.

- B ≡ 0 (mod 4): then A = B−1, D = B+1, 2β = B, α = β−1; β+1 is odd so f(β+1) = f(β), and f(α+1) = f(β). Both sides equal B.
- B ≡ 1 (mod 4): B+1 ≡ 2 (mod 4) ∉ E so D = B+2; 2β = B−1; f(β+1) = f(β) (β+1 odd); A ∈ {B−1, B−2} gives α+1 ∈ {β+1, β}, so f(α+1) = f(β). Both sides equal B−1.
- B ≡ 3 (mod 4): B−1 ≡ 2 (mod 4) ∉ E so A = B−2, α+1 = β, f(α+1) = f(β); 2β = B−1; β+1 = (B+1)/2 has v(β+1) = v(B+1) − 1, so f(β+1) − f(β) = [v(β+1) odd] = [B+1 ∈ E] = [D = B+1]. Left side B − 1 + [D = B+1], right side 2B + 1 − D = B − 1 + [D = B+1].

So b satisfies the defining recurrence of A003160 with the same initial values. ∎

## Theorem 5 (statement 2: Yanev's conjecture for A286044)

For n ≥ 4, put p = e(n−2) + 1. With b = A003160 (Theorem 4), u = b(n−3) = f(e(n−2)) and v = b(n−2) = f(e(n−1)) = u + [p ∉ E].
If p ∈ E, the right side b(v) − b(u) is 0. If p ∉ E, it is b(u+1) − b(u) = e(u+2) − e(u+1) − 1 = [e(u+1) + 1 ∉ E].
Now u + 1 = f(p), p = 2p′ with p′ ∈ E (F2), f(p) = C(p′), so e(u+1) = p′ = p/2. Hence

RHS = [v(p) odd and v(p/2 + 1) odd] = [v(p) = 1 and v(p/2 + 1) odd]

(the second condition forces p/2 odd). By Proposition 2a, LHS = y(n) = [e(n) even]. If e(n) is even, then
e(n) ≡ 0 (mod 4), e(n)−1 ∈ E, e(n)−2 ∉ E, e(n)−3 ∈ E, so p = e(n) − 2 has v(p) = 1 and v(p/2+1) = v(e(n)) − 1 is odd.
Conversely if v(p) = 1 and v(p/2+1) is odd, then p ∉ E, e(n−1) = p+1, and p+2 = 2(p/2+1) has even valuation, so
e(n) = p + 2 is even. Hence LHS = RHS for all n ≥ 4. ∎

## Theorem 6 (statement 5: Arndt's conjecture)

For n ≥ 2, b(n) − b(n−1) = e(n+1) − e(n) − 1, so A003160 ascends at n iff e(n) + 1 ∉ E iff e(n) + 1 = 2e(m) for some m
(F2). Then n = C(e(n)) = C(2e(m) − 1) = C(2e(m)) = 2e(m) − f(2e(m)) = 2e(m) − m = A003156(m) (Theorem 3). Conversely for
m ≥ 2 and n = 2e(m) − m: 2e(m) − 1 is odd, in E, and C(2e(m) − 1) = n, so e(n) = 2e(m) − 1 and e(n) + 1 = 2e(m) ∉ E,
an ascent. m = 1 gives n = 1 = A003156(1), where a(0) is undefined. So the ascent indices n ≥ 2 of A003160 are exactly
A003156(2), A003156(3), ... ∎
