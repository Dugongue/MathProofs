# Query complexity of arithmetic predicates on binary integers

All inputs are bit strings. An n-bit integer is x = Σ_{i<n} x_i 2^i, and each query reads one bit x_i. Measures are as standard: D (deterministic decision-tree depth), s, s_0, s_1 (sensitivity), bs (block sensitivity), C, C_0, C_1 (certificate complexity), deg (real multilinear degree), deg_2 (degree over F_2). |x| is the Hamming weight (popcount) of x. v(c) is the 2-adic valuation of c, with v(0) = ∞.

## Results table

| # | Statement | Status |
|---|---|---|
| 1 | Thue–Morse lemma: Σ_{c ≤ y < 2^p} (-1)^{|y|} = (-1)^{|c|} for odd c, and 0 for even c (p ≥ 1). | PROVED (folklore) |
| 2 | Threshold T_a = [x ≥ a], 1 ≤ a < 2^n: D = deg = deg_2 = n − v(a); s_1 = bs_1 = C_1 = \|a\|; s_0 = bs_0 = C_0 = \|2^n − a\| = n + 1 − v(a) − \|a\|. | PROVED |
| 3 | Interval I_{a,b} = [a ≤ x ≤ b]: D = n − t, where t = min(v(a), v(b+1)), for all 0 ≤ a ≤ b < 2^n. | PROVED |
| 4 | Interval: deg = n − t, except when v(a) = v(b+1) = t and \|a/2^t\| ≡ \|(b+1)/2^t\| (mod 2); then deg = n − t − 1. | PROVED |
| 5 | Interval: deg_2 = n − t if v(a) ≠ v(b+1), and deg_2 = n − t − 1 if v(a) = v(b+1) = t. | PROVED |
| 6 | Interval: s_1, C_1, s_0 and C_0 are each determined to within additive 1 by the binary expansions of a and b. | PROVED (as bounds) |
| 7 | DIV_m = [m \| x]. If m is not a power of 2: s_1 = bs_1 = C_1 = D = n for every n ≥ 1, so DIV_m is always evasive. If m = 2^k, every measure equals min(k, n). For even m = 2^a m', DIV_m reduces to DIV_{m'}. | PROVED |
| 8 | Odd m ≥ 5, h_m = min{h ≥ 1 : 2^h ≡ ±1 (mod m)}: s_0(DIV_m) ≤ ⌈n/h_m⌉ for all n, with equality for n ≥ 2m. | PROVED |
| 9 | DIV_3: s_0 = n, n, n, n−1, n−1, n−2 for n ≡ 1, 2, 3, 4, 5, 0 (mod 6). bs_0 = C_0 = n for n ≡ 1, 2, 3 and n − 1 otherwise. deg = n. deg_2 = n for odd n and n − 1 for even n. | PROVED |
| 10 | Odd m ≥ 5, n ≥ 2: n − m + 2 ≤ C_0(DIV_m) ≤ n − 1. For n ≥ 7, C_0(DIV_5) = n − 1 iff n mod 20 ∈ {1, 2, 3, 9, 10, 11, 14, 15, 16, 17, 18}; otherwise n − 3 ≤ C_0(DIV_5) ≤ n − 2. | PROVED / PARTIAL |
| 11 | deg(DIV_m) structure for odd m: deg = n iff W_m(n) ≠ 0; deg(n) ≥ deg(n−1); W_m(n) = 0 when ord_m(2) divides n and n is odd; W_m(n) > 0 when −1 ∈ ⟨2⟩ mod m and ord_m(2) divides n. | PROVED |
| 12 | 2 a primitive root mod a prime p: W_p(q(p−1)+t) = p^q W_p(t) for 1 ≤ t ≤ p−1. Consequences: deg(DIV_5) = n for all n; deg(DIV_11) = n − [n mod 10 ∈ {4, 8}]. | PROVED |
| 13 | deg(DIV_7) = n − [n ≡ 3 (mod 6)]. | PROVED |
| 14 | deg_2(DIV_m), odd m: deg_2 = n iff the n-th binary digit d_n of 1/m is 0; deg_2 = n − 1 if d_n = 1 and d_{n−1} = 0; deg_2 ≥ n − ℓ in general, where ℓ is the length of the run of 1s in d ending at d_n. Exact: deg_2(DIV_{2^k−1}) = n − [k \| n] for k ≥ 2; deg_2(DIV_5) = n, n, n−1, n−2 for n ≡ 1, 2, 3, 0 (mod 4). | PROVED; equality deg_2 = n − ℓ fails for m = 11, n = 7 |
| 15 | GT(x, y) = [x > y] on 2n bits: s_1 = bs_1 = C_1 = n+1; s_0 = bs_0 = C_0 = n; D = deg = 2n; deg_2 = n+1. CARRY(x, y) = [x + y ≥ 2^n] has the same values. | PROVED |
| 16 | S_k = k-th bit of x + y (k ≥ 1): s = bs = C = k+3 (both sides); D = deg = 2k+2; deg_2 = k+1. | PROVED |
| 17 | ADD = [x + y ≡ z (mod 2^n)] on 3n bits: s_1 = bs_1 = C_1 = D = deg = 3n, s_0 = 3. MUL = [xy = z] (z with 2n bits): s_1 = C_1 = D = 4n. | PROVED |
| 18 | Fibonacci words FIB_n = [no two adjacent 1s]: s_1 = bs_1 = C_1 = ⌊2n/3⌋; s_0 = bs_0 = C_0 = 2 (n ≥ 2); D = deg = deg_2 = n − [n ≡ 1 (mod 3)]. | PROVED |
| 19 | Palindrome PAL_n, with k = ⌊n/2⌋: C_1 = s_1 = bs_1 = D = deg = 2k, C_0 = s_0 = bs_0 = 2, deg_2 = k. EQ on 2n bits: the same values with k = n. Power of two [\|x\| = 1]: every measure equals n except deg_2, which is the largest odd number ≤ n. | PROVED (folklore) |
| 20 | Perfect squares SQ_n: s_1 = bs_1 = C_1 = 0, 1, 2, 3, 4 for n = 1..5 and n for n ≥ 6. D = 0, 1, 3, 3, 5 for n = 1..5 and n for n ≥ 6. s_0 ≥ 5 for n ≥ 7. | PROVED; s_0 and C_0 exact OPEN |

---

## Standard tools used

(A) **Parity criterion.** deg f = N iff Σ_{f(x)=1} (-1)^{|x|} ≠ 0. More generally, the coefficient of the monomial Π_{i∈S} x_i is (-1)^{|S|} Σ_{x ⊆ S} (-1)^{|x|} f(x). Over F_2 that coefficient is c_S = #{x ⊆ S : f(x) = 1} mod 2 (Möbius inversion).

(B) **Restriction.** Fixing variables never increases s, bs, C, D, deg or deg_2.

(C) **AND of functions on disjoint variables.** Let f = g ∧ h with g and h nonconstant.
- s_1(f) = s_1(g) + s_1(h), C_1(f) = C_1(g) + C_1(h), and bs_1 likewise.
- s_0(f) = max(s_0(g), s_0(h)), and C_0 likewise. At a 0-input where both parts are 0, no single flip changes f. Where only g is 0, exactly the g-sensitive bits are sensitive. A 0-certificate of one part suffices.
- deg and deg_2 are additive, because the product of polynomials in disjoint variables has degree equal to the sum of the degrees.
- If g is an AND of h literals: D(g ∧ h') = h + D(h'). The upper bound is trivial. For the lower bound, the adversary answers every literal "true" and answers h'-queries with an adversary that keeps h' undetermined for D(h') − 1 queries, then lets h' be 1. f is undetermined while any literal is unread or h' is undetermined.

(D) **XOR with disjoint variables.** In ±1 form, (-1)^{a⊕g} = (-1)^a (-1)^g, so Fourier (= multilinear) degree adds.

(E) **Read-once AND/OR formulas.** For g ∧ h and g ∨ h = g + h − gh on disjoint variables, real degree adds. Over F_2, g ∨ h = g + h + gh, so deg_2 also adds and the top F_2 coefficient stays 1. Hence a read-once AND/OR formula on N variables has deg = deg_2 = D = N.

---

## Item 1. Thue–Morse prefix lemma (PROVED; folklore)

Let S(c) = Σ_{0 ≤ y < c} (-1)^{|y|}. The pairs (2j, 2j+1) have opposite parity, so S(2j) = 0 and S(2j+1) = (-1)^{|2j|} = (-1)^{|j|} = −(-1)^{|2j+1|}. Since Σ_{y<2^p} (-1)^{|y|} = 0 for p ≥ 1:

E(c) := Σ_{c ≤ y < 2^p} (-1)^{|y|} = −S(c).

So E(c) = (-1)^{|c|} for odd c, and E(c) = 0 for even c.

Checks: p = 2, c = 1 gives −1 + (−1) + 1 = −1 = (-1)^1. With c = 3 the sum is +1 = (-1)^2.

## Item 2. Threshold T_a(x) = [x ≥ a] (PROVED)

**Statement.** Let 1 ≤ a ≤ 2^n − 1 and v = v(a). Then:
- D = deg = deg_2 = n − v;
- s_1 = bs_1 = C_1 = |a|;
- s_0 = bs_0 = C_0 = |2^n − a| = n + 1 − v − |a|.

**Read-once structure.** The bits below v are irrelevant, because x ≥ a iff ⌊x/2^v⌋ ≥ a/2^v. For bits i ≥ v, peel off the top bit. If a_{n−1} = 1 then T_a = x_{n−1} ∧ T_{a'}(lower bits). If a_{n−1} = 0 then T_a = x_{n−1} ∨ T_{a'}(lower bits). Here a' = a mod 2^{n−1}, and the recursion ends at T = x_v.

So T_a is a read-once AND/OR formula on the n − v bits at positions ≥ v. By (E), D = deg = deg_2 = n − v.

**C_1 ≤ |a|.**
- A 1-certificate fixes a set of 1-bits (fixing 0s never helps) whose sum is ≥ a.
- If x = a, fix all ones of a.
- If x > a, let j be the top position where x and a differ (x_j = 1, a_j = 0). The ones of a above j, together with bit j, sum to more than a. That is at most |a| bits: it is (ones above j) + 1, which is ≤ |a| unless a has no ones below j. In that case the ones above j alone already sum to a.
- Inputs with a 1 at a position ≥ bitlength(a) need only that one bit.

**s_1 ≥ |a|.** At x = a, flipping any 1 gives a − 2^i < a.

**0-side.** x < a iff x̄ = 2^n − 1 − x ≥ 2^n − a. The complement map sends 0-certificates and 0-sensitivity of T_a to the 1-side of T_{2^n−a}. Also |2^n − a| = |ā + 1| = (zeros of a above position v) + 1 = n − |a| − v + 1.

**Checks.**
- a = 2^n − 1 (AND_n): C_1 = n, C_0 = 1.
- a = 1 (OR_n): C_1 = 1, C_0 = n.
- a = 2^{n−1} (dictator): all values 1.
- n = 3, a = 5 (101): D = 3, C_1 = 2, C_0 = |3| = 2. Direct check: T_5 = x_2 ∧ (x_1 ∨ x_0), whose 0-certificates are {x_2} or {x_1, x_0}.

## Item 3. Interval: exact D (PROVED)

**Statement.** Let 0 ≤ a ≤ b ≤ 2^n − 1 and t = min(v(a), v(b+1)), with v(0) = ∞ and v(2^n) = n. Then D(I_{a,b}) = n − t.

**Structure.**
- If a = b, the formula gives D = n, since one of a and a+1 is odd.
- If a < b, let p be the top bit where a and b differ (a_p = 0, b_p = 1), and let h = n − 1 − p be the length of the common prefix.
- Then I = (prefix literals) ∧ g, where g(x_p, y) = x̄_p A(y) + x_p B(y) on y = x mod 2^p, with A = [y ≥ a'], a' = a mod 2^p, and B = [y ≤ b'], b' = b mod 2^p.
- By (C), D(I) = h + D(g).
- By item 2, D(A) = p − v(a') (0 if a' = 0), and D(B) = D(T_{b'+1}) = p − v(b'+1) (0 if b' = 2^p − 1).

**Claim.** D(g) = 1 + max(D(A), D(B)) unless A ≡ B ≡ 1, in which case D(g) = 0.

- Upper bound: query x_p, then evaluate A or B.
- Lower bound, assuming D(A) ≥ D(B) ≥ 0 and D(A) ≥ 1:
  - Answer y-queries with an adversary for the read-once function A. Since D(A) equals its number of relevant variables, this keeps A undetermined until all of them are read. Bits relevant to B are among those relevant to A, because v(a') ≤ v(b'+1).
  - If x_p is queried, answer 0. Then g = A, which still needs all D(A) relevant y-bits.
  - If x_p has not been queried when the last relevant A-bit is read: A's restriction before that query is nonconstant, so the adversary picks the answer that makes A differ from B whenever B is already determined. g = x̄_p A + x_p B then remains undetermined, so x_p must still be read.
  - Either way at least D(A) + 1 queries are needed. The case D(B) > D(A) is symmetric, with x_p answered 1.

**Translation into t.**
- When a' ≠ 0, v(a') = v(a). When a' = 0, v(a) ≥ p+1.
- When b' ≠ 2^p − 1, v(b'+1) = v(b+1). Otherwise v(b+1) ≥ p+1.
- If both are ≥ p+1, the interval is the subcube prefix·{0,1}^{p+1}. Since one of prefix and prefix+1 is odd, min(v(a), v(b+1)) = p+1, and D = h = n − t.
- Otherwise t < p and D = h + 1 + p − t = n − t.

**Checks.**
- n = 3, [1, 6] = NOT all-equal: t = 0, D = 3, correct since NAE_3 is evasive.
- [2, 5] = x_1 ⊕ x_2: t = 1, D = 2, correct.
- The threshold case b = 2^n − 1 recovers item 2.

## Item 4. Interval: exact deg (PROVED)

**Statement.** deg(I_{a,b}) = n − t, except when v(a) = v(b+1) = t and |a/2^t| ≡ |(b+1)/2^t| (mod 2). In that case deg = n − t − 1.

**Proof.** I_{a,b} = T_a − T_{b+1}, where T_c for v(c) = t is a threshold on the top k = n − t bits.

By (A) and item 1, its coefficient on the monomial x_t ⋯ x_{n−1} is (-1)^k E(c/2^t) = (-1)^{k + |c/2^t|}. This is nonzero, and no monomial of T_c has larger support.

- If v(a) ≠ v(b+1), the function with smaller valuation contributes an uncancelled monomial of degree n − t.
- If the valuations are equal, the two top coefficients cancel exactly when the popcounts have equal parity.

In the cancelling case, the decomposition of item 3 gives deg I = h + deg g with deg g = max(deg A, 1 + deg(B − A)). Monomials containing x_p come only from x_p(B − A), so they cannot cancel against A. Hence deg g ≥ deg A = p − t. The cancellation shows deg g < p − t + 1. Therefore deg I = h + p − t = n − 1 − t.

Equal valuations force t < p: v(a) = p is impossible, and the subcube case never has equal valuations.

**Checks.**
- [1, 6], n = 3: |1| = 1, |7| = 3, same parity, so deg = 2. Correct: all-equal on 3 bits has degree 2.
- [1, 2], n = 2 (XOR): |1| = 1, |3| = 2, so deg = 2. Correct.

## Item 5. Interval: deg_2 (PROVED)

Over F_2, I_{a,b} = T_a + T_{b+1}. Each T_c is read-once, with deg_2 = n − v(c) and top coefficient 1.

- If v(a) ≠ v(b+1): deg_2 = n − t.
- If v(a) = v(b+1) = t: the top coefficients cancel, so deg_2 ≤ n − t − 1.
  - Take S = {t+1, …, n−1}. Then c_S = #{x ∈ [a,b] : 2^{t+1} | x} = #{even y ∈ [α, β)} = (β − α)/2, with α = a/2^t and β = (b+1)/2^t both odd.
  - So deg_2 = n − t − 1 when (b+1−a)/2^{t+1} is odd.
  - When it is even, use a different monomial. Let j = v(β − α) ≥ 1 (note j ≤ n − t − 1 because β − α < 2^{n−t}), and take S = all positions of the top n − t bits except position j (in the coordinates of y = ⌊x/2^t⌋). Then c_S = #{y ∈ [α, β) : bit j of y is 0} mod 2. Write β − α = 2^j(2q + 1). The part [α + 2^j, β) is a union of q full periods of length 2^{j+1}, each containing 2^j values with bit j equal to 0, an even number. In the window [α, α + 2^j), let r = α mod 2^{j+1}, which is odd. If r < 2^j, exactly 2^j − r values of the window have bit j equal to 0; if r ≥ 2^j, exactly r − 2^j do. Both counts are odd. Hence c_S = 1 and deg_2 = n − t − 1.
  - Conclusion: deg_2 = n − t − 1 whenever v(a) = v(b+1) = t, with no parity condition.

Check: [1, 6], n = 3: (7 − 1)/2 = 3 is odd, so deg_2 = 2. Correct: all-equal on 3 bits is 1 + Σx_i + Σx_ix_j over F_2.

## Item 6. Interval: sensitivity and certificates within +1 (PROVED as bounds)

Notation (as in item 3):
- σ_A1 = |a'| = C_1(A) = s_1(A), with 0 if a' = 0;
- σ_B1 = p − |b'| = C_1(B);
- σ_A0 = |2^p − a'| = C_0(A), with 0 if a' = 0;
- σ_B0 = |b'+1| = C_0(B), with 0 if b' = 2^p − 1.

All of these come from item 2 applied on p bits. For a non-subcube interval:

h + max(σ_A1, σ_B1) ≤ s_1 ≤ bs_1 ≤ C_1 ≤ h + 1 + max(σ_A1, σ_B1),

max([h ≥ 1], σ_A0, σ_B0) ≤ s_0 ≤ bs_0 ≤ C_0 ≤ max(1, 1 + max(σ_A0, σ_B0)).

**Proof.** Combine (C) with the following facts about g.
- s_1(g) ≥ s_1(A), at the input x_p = 0, y = a'.
- s_1(g) ≥ s_1(B), at the input x_p = 1, y = b': flipping any 0-bit of b' to 1 gives y > b', and b' has p − |b'| such bits.
- s_0(g) ≥ s_0(A), at x_p = 0, y = a' − 1 (when a' ≠ 0), and s_0(g) ≥ s_0(B), at x_p = 1, y = b' + 1 (when b' ≠ 2^p − 1); these are the hard 0-inputs of item 2 after complementation. If h ≥ 1, a 1-input with one prefix bit flipped is a 0-input with at least one sensitive bit.
- Upper bounds: fix x_p and use a certificate of A or B.

## Item 7. DIV_m: the 1-side and evasiveness (PROVED)

DIV_m(x) = [m | x] on n-bit x.

**m not a power of 2.** Take x = 0, a 1-input. Flipping bit i gives 2^i, which is not divisible by m. So s_1 = n, and therefore bs_1 = C_1 = D = n. DIV_m is evasive for every n ≥ 1. This settles the evasiveness question unconditionally.

**m = 2^k.** DIV_m = ¬x_0 ∧ … ∧ ¬x_{k−1} (all n bits if k ≥ n). Every measure, including deg and deg_2, equals min(k, n), except C_0 = s_0 = bs_0 = 1.

**m = 2^a m' with m' odd ≥ 3 and n > a.** DIV_m = (¬x_0 ∧ … ∧ ¬x_{a−1}) ∧ DIV_{m'}(x_a … x_{n−1}). By (C):
- s_0 = max(1, s_0(DIV_{m'}, n−a)), and C_0 likewise;
- deg = a + deg(DIV_{m'}, n−a), and deg_2 likewise.

So everything below concerns odd m.

## Item 8. s_0(DIV_m) for odd m ≥ 5 (PROVED)

**Statement.** Let r = ord_m(2) and h = h_m = min{h ≥ 1 : 2^h ≡ ±1 (mod m)}. So h = r/2 if −1 ∈ ⟨2⟩ and h = r otherwise; h ≥ 2 since m ≥ 5. Then s_0 ≤ ⌈n/h⌉ for all n, with equality for n ≥ 2m.

**Proof.** Let x be a 0-input with u = x mod m ≠ 0, and let P(w) = {i < n : 2^i ≡ w (mod m)}.

- Flipping bit i from 0 to 1 makes x divisible iff 2^i ≡ −u.
- Flipping bit i from 1 to 0 makes x divisible iff 2^i ≡ u.
- So s_0(x) = #{i ∈ P(u) : x_i = 1} + #{i ∈ P(−u) : x_i = 0} ≤ |P(u)| + |P(−u)|. Note u ≢ −u because m is odd.

**Upper bound.**
- If −1 ∉ ⟨2⟩, at most one of P(±u) is nonempty, and max_j |P(2^j)| = ⌈n/r⌉.
- If −1 = 2^h, the pair is the residue classes j and j+h mod r. Write n = 2hq + t' with 0 ≤ t' < 2h. Their sizes sum to 2q + [j < t'] + [j+h < t'], which is maximised at j = 0, giving 2q + [t' ≥ 1] + [t' ≥ h+1] = ⌈n/h⌉.

**Lower bound for n ≥ 2m.** Take u = 1. Set x_i = 1 on P(1), x_i = 0 on P(−1), and let R be the remaining positions, so |R| ≥ n − ⌈n/2⌉ ≥ m − 1.

Sub-lemma: the subset sums of any m − 1 units of Z_m cover Z_m. Indeed A ∪ (A + g) ⊋ A unless A is a union of cosets of ⟨g⟩ = Z_m.

So the bits on R can be chosen to make x ≡ 1, and that x attains the bound. Positions in R are never sensitive.

**Check.** m = 5 (h = 2), n = 10: s_0 = 5. The bound is attained by the pattern "ones at i ≡ 0 (mod 4), zeros at i ≡ 2 (mod 4)", completed on R to x ≡ 1.

## Item 9. DIV_3: full table (PROVED)

Write e = ⌈n/2⌉ for the number of even positions (2^i ≡ 1) and o = ⌊n/2⌋ for the number of odd positions (2^i ≡ 2 ≡ −1). The 1-side, D and s are all n by item 7.

**s_0.**
- For u = 1: the sensitive bits are the even 1s and the odd 0s. Let k = number of deviations (even 0s plus odd 1s). Then x ≡ e − k, so k ≡ e − 1 (mod 3) and s_0(x) = n − k.
- For u = 2: let k' = (even 1s) + (odd 0s). Then x ≡ 2o + k', so k' ≡ o + 2 (mod 3).
- So s_0 = n − min((e−1) mod 3, (o+2) mod 3); every k ≤ 2 is realisable once n ≥ 2.
- By n mod 6 = 1, 2, 3, 4, 5, 0 this gives n, n, n, n−1, n−1, n−2.
- Hand checks: n = 2 (x = 1: flips give 0 and 3), s_0 = 2. n = 3 (x = 2: flips give 3, 0, 6), s_0 = 3. n = 4 gives 3. n = 6 gives 4.

**C_0.**
- A 0-certificate subcube can have at most one free bit. Two free bits i, j carry signed residues ±1, ±1, and their subset sums {0, g_i, g_j, g_i + g_j} hit all of Z_3. So C_0 ≥ n − 1.
- C_0(x) = n − 1 iff x has a non-sensitive bit.
- Hence C_0 = n iff s_0 = n, that is iff n mod 6 ∈ {1, 2, 3}; otherwise C_0 = n − 1.

**bs_0.**
- It equals C_0 except possibly for n ≡ 0 (mod 6), where s_0 = n − 2.
- For n ≡ 0 (mod 6), take u = 1 with exactly two even zeros at positions i and i'. This gives n − 2 sensitive singletons, and the pair {i, i'} is a sensitive block since x + 2^i + 2^{i'} ≡ 1 + 1 + 1 ≡ 0.
- So bs_0 = n − 1 = C_0 > s_0 for n ≡ 0 (mod 6), the first case where s_0 < bs_0 in this family.

**deg.** By item 11 the character sum over the primitive cube roots of unity ω gives:
- W_3(n) = 2·3^{n/2 − 1} for even n;
- W_3(n) = 3^{(n−1)/2} for odd n.

This uses (1−ω)(1−ω²) = 3 and 2Re(1−ω) = 3. Both values are nonzero, so deg = n. Checks: W(1) = 1, W(2) = |{0, 3}| = 2, W(3) = 3 (from 0, 3, 6).

**deg_2.** By item 14 with 1/3 = 0.0101…₂: deg_2 = n for odd n and n − 1 for even n. Check n = 2: DIV_3 = [x_0 = x_1] = 1 + x_0 + x_1 over F_2.

## Item 10. C_0(DIV_m) (PROVED / PARTIAL)

**General bounds** (odd m ≥ 5, n ≥ 2).
- Write x for a 0-input with residue u. A subcube around x with free set F contains exactly the points x + Σ_{i∈T} g_i for T ⊆ F, where g_i = +2^i if x_i = 0 and −2^i if x_i = 1. All g_i are units.
- By the sub-lemma of item 8, if |F| ≥ m − 1 these sums cover Z_m and hit 0. So C_0 ≥ n − m + 2.
- By item 8, s_0(x) ≤ ⌈n/2⌉ < n, so every 0-input has a non-sensitive bit. So C_0 ≤ n − 1.

**m = 5, n ≥ 7.**
- An input has maximal free set of size 1 iff no two non-sensitive positions have g_i + g_j ≢ −u.
- Since s_0 ≤ ⌈n/2⌉, there are at least 3 non-sensitive positions. Pairwise sums all equal to −u force every non-sensitive g_i to equal the single value g = −u/2.
- Each position class j mod 4 offers the values {2^j, −2^j}, which are {1, 4} or {2, 3}. The set {−u, −u/2} meets both pairs for every u, so for each u exactly one bit pattern of period 4 qualifies:
  - u = 4: (0,1,1,0);
  - u = 1: (1,0,0,1);
  - u = 3: (0,0,1,1);
  - u = 2: (1,1,0,0).
  (Listed as bits by i mod 4 = 0, 1, 2, 3.)
- The input is a witness iff its residue really is u. Writing n = 4q + t, the per-period sums and partial sums give these conditions on q mod 5:

| t | admissible q mod 5 | n mod 20 |
|---|---|---|
| 0 | 4 | 16 |
| 1 | 0, 2, 4 | 1, 9, 17 |
| 2 | 0, 2, 3, 4 | 2, 10, 14, 18 |
| 3 | 0, 2, 3 | 3, 11, 15 |

- For n in this set, C_0 = n − 1. Otherwise every 0-input has a free pair, so n − 3 ≤ C_0 ≤ n − 2. The exact value there is PARTIAL.
- Check n = 9: x = 1 + 2 + 16 + 32 + 256 = 307 ≡ 2. The non-sensitive positions (classes 0 and 2) all have g = 4, and 4 + 4 ≡ 3 = −u.

## Item 11. deg(DIV_m) for odd m: structure (PROVED)

Let W_m(n) = Σ_{x<2^n, m|x} (-1)^{|x|} and P_n(z) = Π_{i<n}(1 − z^{2^i}) = Σ_{x<2^n} (-1)^{|x|} z^x (the Thue–Morse polynomial). Let ω = e^{2πi/m}.

1. W_m(n) = (1/m) Σ_{j=1}^{m−1} P_n(ω^j), and deg(DIV_m) = n iff W_m(n) ≠ 0, by (A).
2. **Monotonicity.** Setting x_0 = 0 restricts DIV_m on n bits to DIV_m on n − 1 bits, because m | 2x' iff m | x'. So deg(n) ≥ deg(n−1), and deg_2 likewise. Hence W_m(n) = 0 and W_m(n−1) ≠ 0 together give deg = n − 1.
3. **Complement vanishing.** If r = ord_m(2) divides n, then m | 2^n − 1. The map x ↦ 2^n − 1 − x preserves the multiples of m and sends |x| to n − |x|, so W = (−1)^n W. Hence if r | n and n is odd, deg(DIV_m) ≤ n − 1.
4. **Positivity.** If 2^h ≡ −1 (r = 2h), pair the factors i and i + h. Each pair gives (1 − w)(1 − w̄) = |1 − w|² > 0, because w ≠ 1 (2 is invertible modulo the odd order of ζ). So P_r(ζ) > 0 for ζ ≠ 1, and W_m(qr) = (1/m) Σ_{ζ≠1} P_r(ζ)^q > 0. Thus deg = n whenever r | n and −1 ∈ ⟨2⟩; for example m = 2^k + 1 with 2k | n.

## Item 12. Primitive-root reduction (PROVED)

**Statement.** If 2 generates Z_p^*, then for ζ ≠ 1, P_{p−1}(ζ) = Π_{k=1}^{p−1}(1 − ζ^k) = Φ_p(1) = p. Since ζ^{2^{i+p−1}} = ζ^{2^i}, we get P_{q(p−1)+t}(ζ) = p^q P_t(ζ). So:
- W_p(q(p−1) + t) = p^q W_p(t) for 1 ≤ t ≤ p − 1;
- W_p(q(p−1)) = (p−1) p^{q−1}.

Consequently deg(DIV_p, n) = n iff n ≡ 0 (mod p−1) or W_p(n mod (p−1)) ≠ 0. This reduces the whole family to one period.

**p = 5.** W_5(1), W_5(2), W_5(3) = 1, 1, 2 (multiples {0}, {0}, {0, 5}). So deg(DIV_5) = n for all n.
- Checks: W(4) = 4 (0, 5, 10, 15 all have even weight), matching 4·5⁰.
- W(5) = 5·W(1) = 5. Directly: 4 + (+20, −25, +30) = 5.

**p = 11** (2 is primitive; period 10). W_11(t) for t = 1..9 is 1, 1, 1, 0, −1, −2, −2, 0, 5.
- W(4) = 1 − 1, from 0 and 1011₂.
- W(8) and W(9) were computed by hand. Write x = 16α + β with β < 16 and α < 16 or α < 32. Then x ≡ 5α + β (mod 11), and W = Σ_α (−1)^{|α|} T(6α mod 11), where T(c) = Σ_{β<16, β≡c} (−1)^{|β|}.
- The values T(0..10) are 0, 0, −2, 0, 0, 1, 1, −1, −1, 1, 1.
- The sum over α < 16 is 0; the sum over 16 ≤ α < 32 adds +5.
- W(5), W(6) and W(7) were checked by listing multiples (11, 22; 33, 44, 55; 66, …, 121).

Hence deg(DIV_11) = n except for n ≡ 4, 8 (mod 10), where deg = n − 1 by monotonicity, since W(n−1) = 11^q W(3 or 7) ≠ 0.

## Item 13. deg(DIV_7) = n − [n ≡ 3 (mod 6)] (PROVED)

Here r = 3 and ⟨2⟩ = O_1 = {1, 2, 4}, so −1 ∉ ⟨2⟩. Let η = ω + ω² + ω⁴ = (−1 + i√7)/2.

For j ∈ O_1, P_3(ω^j) = 1 − η + η̄ − 1 = −i√7 =: α. For j ∈ −O_1 = {3, 5, 6} the value is ᾱ.

Write n = 3q + t. Then W_7(n) = (2/7) Re(α^q S_t), where:
- S_0 = 3;
- S_1 = Σ_{O_1}(1 − ω^j) = 3 − η = (7 − i√7)/2;
- S_2 = 3 − 2η + η̄ = (7 − 3i√7)/2.

Evaluating Re((−i)^q ·):
- t = 0: 7^{q/2}·{1, 0, −1, 0}·(6/7) for q mod 4 = 0, 1, 2, 3. Zero exactly for odd q, which is the complement-vanishing case n ≡ 3 (mod 6).
- t = 1: (1/7)·7^{q/2}·{7, −√7, −7, √7} ≠ 0.
- t = 2: (1/7)·7^{q/2}·{7, −3√7, −7, 3√7} ≠ 0.

Checks: W(3) = 1 − 1 (0, 7). W(4) = −1 (0, 7, 14). W(5) = −3. W(6) = 2 − 8 = −6, matching (6/7)·7·(−1).

So deg = n − 1 for n ≡ 3 (mod 6), by monotonicity since n − 1 ≡ 2 (mod 6). At n = 3, DIV_7 = [x ∈ {0, 7}] is all-equal, of degree 2.

## Item 14. deg_2(DIV_m) for odd m (PROVED; the bound n − ℓ is not always attained)

**Top coefficient.** c_{[n]} = #{multiples of m below 2^n} mod 2 = (⌊2^n/m⌋ + 1) mod 2, and ⌊2^n/m⌋ mod 2 = d_n, the n-th binary digit of 1/m. So deg_2 = n iff d_n = 0.

**Consequences.**
- If d_n = 1 and d_{n−1} = 0, then deg_2 = n − 1 by monotonicity.
- In general deg_2 ≥ n − ℓ, by restricting to n − ℓ bits where d_{n−ℓ} = 0.

**m = 2^k − 1 (k ≥ 2).** 1/m = Σ_j 2^{−jk}, so d_n = [k | n] with runs of length 1. Hence deg_2 = n − [k | n]. This covers m = 3 and m = 7.

**m = 5.** 1/5 = 0.(0011)₂, so the cases n ≡ 1, 2, 3 (mod 4) give n, n, n − 1.
- For n ≡ 0 (mod 4), m | 2^n − 1, so complementation pairs the multiples with x_i = 0 with those with x_i = 1.
- Each c_{[n]∖{i}} = (total)/2 = (2^n + 4)/10, which is even because 16^q ≡ 16 (mod 20).
- So deg_2 ≤ n − 2, and = n − 2 by monotonicity.
- Check n = 4: DIV_5 = (1 + x_0 + x_2)(1 + x_1 + x_3).

**The bound n − ℓ is not always an equality.** Take m = 11, n = 7. The digits of 1/11 are d_5 = 0, d_6 = 1, d_7 = 1 (⌊32/11⌋ = 2, ⌊64/11⌋ = 5, ⌊128/11⌋ = 11), so ℓ(7) = 2 and the bound gives deg_2 ≥ 5. The multiples of 11 below 128 are 0, 11, 22, …, 121 (twelve of them). Those with bit 2 equal to 1 are 22, 44, 55, 77, 110 (residues 6, 4, 7, 5, 6 mod 8), five of them, so seven multiples have bit 2 equal to 0. Hence the coefficient of the monomial omitting x_2 is 1 and deg_2(DIV_11, 7) = 6 > 7 − ℓ(7).

**Open.** Is deg_2(DIV_m, n) = n − ℓ(n) for m = 2^k + 1? It holds for m = 5 (proved above); the first open case is m = 9, where 1/9 = 0.(000111)₂.

## Item 15. GT and CARRY (PROVED)

GT(x, y) = [x > y] on 2n bits.

**C_1 ≤ n + 1.** Let j be the top differing position. Fix x_j = 1 and y_j = 0. For each pair i > j, fix one "favourable" bit: x_i = 1 if the pair is (1,1), y_i = 0 if it is (0,0). Then every point satisfies x − y ≥ 2^j − (2^j − 1) > 0. The cost is n + 1 − j ≤ n + 1.

**C_1 ≥ n + 1 and s_1 = n + 1.** Take x, y equal except x_0 = 1 and y_0 = 0. Flipping the unfavourable-to-keep bit of each pair i ≥ 1 gives x < y, and flipping x_0 or y_0 gives x = y. That is n + 1 sensitive bits.

**0-side.**
- At x = y: each pair has exactly one sensitive bit (x_i if it is 0, y_i if it is 1), and a certificate needs one fixed favourable bit per pair. So s_0 = C_0 ≥ n.
- Every 0-input has a certificate of size ≤ n: one favourable bit per pair when x = y or when the differing bit is 0, and n + 1 − j ≤ n otherwise.

**deg = 2n.** Σ_{x>y} (−1)^{|x|+|y|} = (0 − 2^n)/2 ≠ 0, so deg = D = 2n.

**deg_2 = n + 1.** Over F_2, GT_n = x_{n−1}(1 + y_{n−1}) + (1 + x_{n−1} + y_{n−1}) GT_{n−1}. Its top part is (x_{n−1} + y_{n−1})·top(GT_{n−1}) ≠ 0, so deg_2 increases by 1 per step from deg_2(GT_1) = 2. Check: GT_2 has top part x_1x_0y_0 + y_1x_0y_0.

**CARRY.** CARRY(x, y) = [x + y ≥ 2^n] = GT(x, ȳ), since x + y ≥ 2^n iff x > 2^n − 1 − y. Negating literals preserves every measure.

## Item 16. The k-th bit of x + y (PROVED)

S_k = x_k ⊕ y_k ⊕ c_k, where c_k = CARRY of the low k bits, i.e. GT on k-bit pairs.

**s, bs, C.** x_k and y_k are always sensitive. Given them, a certificate of S_k must contain a certificate of c_k, and the value of c_k can be chosen freely by choosing x_k ⊕ y_k. So, by item 15:
- C_0 = C_1 = 2 + max(C_0(c_k), C_1(c_k)) = k + 3;
- s_0 = s_1 = 2 + max(s_0(c_k), s_1(c_k)) = k + 3;
- bs is squeezed between them, so bs = k + 3.

**Degrees.** deg = 1 + 1 + 2k = 2k + 2 by (D), so D = 2k + 2. deg_2 = max(1, deg_2(c_k)) = k + 1.

For k = 0: S_0 = x_0 ⊕ y_0, with s = C = D = deg = 2 and deg_2 = 1.

## Item 17. Addition and multiplication relations (PROVED)

**ADD.**
- At a 1-input, flipping any bit changes x + y − z by ±2^i ≢ 0 (mod 2^n). So s_1 = 3n, and hence C_1 = bs_1 = D = 3n.
- At a 0-input with d = z − x − y ≢ 0, bit i is sensitive only if d ≡ ±2^i. d ≡ 2^i and d ≡ −2^j hold together only at i = j = n − 1, where all three bits at position n − 1 are sensitive. Otherwise at most the three bits at one position are sensitive. The example x = y = 0, z = 2^i attains 3. So s_0 = 3.
- deg = 3n. By Kummer, |x| + |y| + |(x+y) mod 2^n| ≡ c_1 + … + c_{n−1} (mod 2). The carry chain has transfer matrix [[3, −1], [1, −3]], so W = 4·e_0ᵀ M^{n−1}(1, 1)ᵀ. Since M(1,1)ᵀ = (2, −2)ᵀ and M(2,−2)ᵀ = 8(1,1)ᵀ, W = 4·8^{(n−1)/2} or 8·8^{(n−2)/2}, which is never 0.

**MUL.** At x = y = 1, z = 1, every flip breaks the relation, since flipping x_i changes xy by 2^i y ≠ 0. So s_1 = C_1 = D = 4n.

## Item 18. Fibonacci words (PROVED)

FIB_n(x) = [no i with x_i = x_{i+1} = 1], the independent sets of the path P_n.

**C_1 = s_1 = bs_1 = ⌊2n/3⌋.**
- A 1-certificate of an independent set I must fix, as 0s, a vertex cover inside the complement of I. Its minimum size is |N(I)| plus Σ⌊L/2⌋ over the leftover runs of length L.
- Upper bound: |N(I)| ≤ 2|I| gives |N(I)| ≤ (2/3)(|I| + |N(I)|), and ⌊L/2⌋ ≤ 2L/3. So the cost is ≤ 2n/3.
- Lower bound: I = {i ≡ 1 (mod 3)} gives |N(I)| = ⌊2n/3⌋, and that many sensitive bits.
- Hand values for n = 1..8: 0, 1, 2, 2, 3, 4, 4, 5.

**0-side.** C_0 = 2 (fix an adjacent pair of 1s). A flip at position i repairs x only if i lies in every bad edge, and two distinct edges of a path share at most one vertex. So s_0 = 2, attained by a single bad edge, and bs_0 = 2.

**deg.** Σ_I (−1)^{|I|} is the independence polynomial of P_n at −1. It satisfies a_n = a_{n−1} − a_{n−2} with values 1, 0, −1, −1, 0, 1, …, so it vanishes iff n ≡ 1 (mod 3). For n ≡ 1, the restriction x_0 = 0 gives FIB_{n−1}, of full degree n − 1.

**D.** For n ≡ 1 (mod 3) there is a tree of depth n − 1:
- Query x_1.
- If x_1 = 1: query x_0 and x_2, then recurse on FIB_{n−3}.
- If x_1 = 0: x_0 becomes irrelevant; evaluate FIB on positions 2..n−1 with n − 2 queries.

So D = deg = n − [n ≡ 1 (mod 3)].

**deg_2.** c_{[n]} = F_{n+2} mod 2, which is 0 iff n ≡ 1 (mod 3). For S = [n] ∖ {0}, c_S = F_{n+1}, which is odd. So deg_2 = deg.

## Item 19. Palindrome, EQ, power of two (PROVED; folklore)

**PAL_n and EQ.** PAL_n is the AND of k = ⌊n/2⌋ XNORs on disjoint pairs; EQ is the AND of n XNORs. Each XNOR has s = C = D = deg = 2 and deg_2 = 1 (it is 1 + a + b over F_2). Item (C) gives every listed value.

**Power of two** [|x| = 1].
- s_0 = C_0 = n at x = 0.
- s_1 = C_1 = n at e_i.
- deg = n, since Σ = −n ≠ 0.
- c_S = |S| mod 2, so deg_2 is the largest odd number ≤ n.

## Item 20. Perfect squares SQ_n (PROVED / PARTIAL)

**s_1 for n ≥ 6.**
- If y² ± 2^i = z², then y = 2^{c−1}(2^{d−c} ∓ 1).
- For y = 7 the only candidate is 49 + 32 = 81, but bit 5 of 49 = 110001₂ is already 1, so flipping it subtracts.
- So x = 49 has no square at Hamming distance 1, s_1 = n, and C_1 = bs_1 = D = n.

**s_1 and C_1 for n = 2..5.** Every square has a square neighbour: 0–1, 1–9, 4–0, 9–25, 16–0, 25–9. So C_1 ≤ n − 1. Direct enumeration gives s_1 = 1, 2, 3, 4. For example, at n = 5, 4 has neighbours 5, 6, 0, 12, 20, of which only 0 is a square.

**D for small n.** Every square has x_1 = 0, because squares are 0 or 1 mod 4.
- n = 2: SQ = ¬x_1, so D = 1.
- n = 4: query x_1, then x_0. The remaining function is ¬x_3 or ¬x_2, so D ≤ 3 = s_1. The parity sum is 1 − 1 − 1 + 1 = 0.
- n = 3 and n = 5: the parity sums are −1 and −2, so deg = n = D.

**s_0.** x = 17 has five square neighbours (16, 25, 1, 49, 81), so s_0 ≥ 5 for n ≥ 7. An upper bound by an absolute constant should follow from finiteness results for the equation z² = x ± 2^i (generalized Ramanujan–Nagell, Beukers), but no exact value is claimed.

---

## Open questions

1. Exact s_1 and C_1 (beyond the ±1 window of item 6) and exact s_0 and C_0 for intervals [a, b], as explicit functions of the binary expansions of a and b.
2. For which odd m is deg_2(DIV_m, n) = n − ℓ(n) for all n, where ℓ(n) is the length of the run of 1s ending at the n-th binary digit of 1/m? It fails for m = 11 (item 14). Does it hold for every m = 2^k + 1? First open case: m = 9.
3. For odd m, can deg(DIV_m, n) ever be ≤ n − 2, i.e. can W_m(n−1) = W_m(n) = 0? For 2 primitive mod p, this asks whether W_p(t−1) = W_p(t) = 0 for some 1 ≤ t ≤ p − 2.
4. Exact C_0(DIV_m) and bs_0(DIV_m) for m ≥ 5. In particular, is C_0(DIV_5, n) = n − 2 for every n ≥ 7 outside the residue set of item 10?
5. s_0(SQ_n) and C_0(SQ_n) exactly, and deg(SQ_n) for n ≥ 6. The last is the parity of the signed count Σ_{y² < 2^n} (−1)^{|y²|}.
6. C_0 of [x + y ≡ z (mod 2^n)] and deg_2 of the same relation; all measures of the middle bit of xy.
7. Residue-set predicates [x mod m ∈ R] (for example quadratic residues mod p): for which R is D = n for all large n?
