# Three OEIS statements: two carry arguments and a golden-ratio equation

Notation. For an integer x ≥ 0, bits(x) is the set of positions of the 1s in its binary expansion (position 0 is the
units digit), so x = Σ_{i ∈ bits(x)} 2^i. For a set S of integers, S + j = {s + j : s ∈ S}. Multiplying by 2^j
shifts: bits(2^j x) = bits(x) + j.

**Lemma 0 (no carries).** For integers a, b ≥ 0 the following are equivalent: (i) a AND b = 0; (ii) a + b = a OR b,
i.e. bits(a+b) = bits(a) ∪ bits(b); (iii) adding a and b in base 2 produces no carry.
Proof. If bits(a) ∩ bits(b) = ∅, every column of the addition holds at most one 1 and receives no carry, so the
sum is the union and no carry occurs. Otherwise let i be the least position in bits(a) ∩ bits(b). Below i every column
holds at most one 1 and no carry, so none arrives at column i, and column i holds two 1s: it emits a carry, and
bit i of a + b is 0 although i ∈ bits(a) ∪ bits(b). ∎

---

## 1. A048715 (G. Detlefs, Jun 08 2024)

A048715: "Binary expansion matches (100(0)*)*(0|1|10)?". Comment: "Appears to be the set of numbers x such that
(x AND 5*x) = x and (x OR 3*x)/x = 3."

The condition only makes sense for x ≥ 1 (because of the division), so we prove it for x ≥ 1. The term 0 of A048715 is
excluded by the formula itself.

**Step 1: the regular expression.** For x ≥ 1, the expansion matches the expression iff any two elements of
S = bits(x) differ by at least 3, i.e. consecutive 1s are separated by at least two 0s. Each block 100(0)* is a 1
followed by at least two 0s. The optional tail is 1 or 10, a final 1 that ends the word or is followed by one 0. The
tail 0 only produces the word 0, which is not the expansion of any x ≥ 1. So in a matching word every 1 except the
last is followed by at least two 0s before the next 1. Conversely, take a word that starts with 1 and has its 1s
separated by at least two 0s. Cut it before each 1. Every piece except the last is 1 followed by at least two 0s, a
block. The last piece is 1 followed by z zeros: a block if z ≥ 2, the tail 10 if z = 1, the tail 1 if z = 0.

Also, for x ≥ 1, (x OR 3x)/x = 3 iff x OR 3x = 3x iff S ⊆ bits(3x), and (x AND 5x) = x iff S ⊆ bits(5x). So the
statement to prove is:

**Theorem 1.** For x ≥ 1 with S = bits(x): all pairwise differences in S are ≥ 3 ⟺ S ⊆ bits(3x) and S ⊆ bits(5x).

**(⇒)** If all differences in S are ≥ 3 then S ∩ (S+1) = ∅ and S ∩ (S+2) = ∅, so x AND 2x = 0 and x AND 4x = 0. By
Lemma 0, bits(3x) = bits(x + 2x) = S ∪ (S+1) ⊇ S and bits(5x) = bits(x + 4x) = S ∪ (S+2) ⊇ S.

**(⇐)** Suppose some two elements of S differ by 1 or 2. Write S = {s_1 < s_2 < ...} and let j be the least index with
d := s_{j+1} − s_j ≤ 2. Then the differences among s_1, ..., s_j are all ≥ 3 (any pair differing by ≤ 2 would include
a consecutive pair differing by ≤ 2 with a smaller index). Put a = s_j, x_low = 2^{s_1} + ... + 2^{s_j}, S_low = {s_1,...,s_j}.

Since x ≡ x_low + 2^{a+d} (mod 2^{a+d+1}), and multiplication by an integer commutes with reduction mod 2^{a+d+1},
the bits of cx in positions ≤ a+d are those of c·x_low + c·2^{a+d} mod 2^{a+d+1}.

- **Case d = 1.** Take c = 3 and work mod 2^{a+2}. Because S_low has differences ≥ 3, Lemma 0 gives
  bits(3x_low) = S_low ∪ (S_low+1). Its largest element is a+1, and a+1 is in it. Also 3·2^{a+1} ≡ 2^{a+1}
  (mod 2^{a+2}). So 3x ≡ 3x_low + 2^{a+1} (mod 2^{a+2}), where 3x_low < 2^{a+2} has bit a+1 equal to 1. Adding 2^{a+1}
  turns bit a+1 into 0 and carries out of the range. Hence bit a+1 of 3x is 0. But a+1 = s_{j+1} ∈ S, so S ⊄ bits(3x).
- **Case d = 2.** Take c = 5 and work mod 2^{a+3}. Lemma 0 gives bits(5x_low) = S_low ∪ (S_low+2), with largest element
  a+2, and 5·2^{a+2} ≡ 2^{a+2} (mod 2^{a+3}). As before, bit a+2 of 5x is 0, while a+2 = s_{j+1} ∈ S. So S ⊄ bits(5x).

In both cases the right-hand condition fails. ∎

---

## 2. A048716 (B. Cloitre, Mar 09 2003)

A048716: "Numbers k such that (k AND 4*k) = 0". Comment: "It appears that k is in the sequence if and only if
C(5k,k) is odd."

**Theorem 2.** For every k ≥ 0, C(5k, k) is odd iff k AND 4k = 0.

Proof. Kummer's theorem: for a prime p, the exponent of p in C(a+b, a) equals the number of carries when a and b are
added in base p. Take p = 2, a = k, b = 4k, so a + b = 5k. Then C(5k, k) is odd iff the base-2 addition k + 4k has no
carry, and by Lemma 0 that happens iff k AND 4k = 0. ∎

(The verifier also checks this with Lucas' theorem, which says C(n, m) is odd iff m AND n = m, and directly from
Pascal's triangle mod 2.)

---

## 3. A001519, second equation of B. Cloitre (Feb 15 2004)

A001519 = 1, 1, 2, 5, 13, 34, 89, ... (a(n) = 3a(n−1) − a(n−2)), whose values are 1 and the odd-indexed Fibonacci numbers
F(3), F(5), F(7), .... FORMULA: "Solutions x > 0 to equation floor(x*r*floor(x/r)) = floor(x/r*floor(x*r)) when
r=phi."

Here φ = (1+√5)/2, φ² = φ + 1 and 1/φ = φ − 1.

**Theorem 3.** For integers x ≥ 1, ⌊xφ⌊x/φ⌋⌋ = ⌊(x/φ)⌊xφ⌋⌋ iff x = 1 or x = F(n) with n odd, n ≥ 3.

**Step 1: reduction.** Let y = ⌊xφ⌋ and δ = xφ − y. Since xφ is irrational, 0 < δ < 1. Since x/φ = xφ − x, we have
m := ⌊x/φ⌋ = y − x and x/φ = m + δ. Then

- xφ·m = xφ(x/φ − δ) = x² − xφδ,
- (x/φ)·y = (x/φ)(xφ − δ) = x² − xδ/φ.

Put u = xδ/φ > 0. Then xφδ = φ²u, and since x² is an integer,

LHS = ⌊x² − φ²u⌋ = x² − ⌈φ²u⌉,  RHS = ⌊x² − u⌋ = x² − ⌈u⌉.

So the equation holds iff ⌈φ²u⌉ = ⌈u⌉. Let k = ⌈u⌉ ≥ 1, so k − 1 < u ≤ k. If k ≥ 2 then
φ²u > φ²(k−1) ≥ k, because φ²(k−1) − k = kφ − φ² = φ(k − φ) > 0. So ⌈φ²u⌉ > k and the equation fails. If k = 1
the equation holds iff φ²u ≤ 1. Hence

**the equation holds iff xφδ ≤ 1.**

**Step 2: the case xφδ = 1.** xφδ = x² − xφm. If m ≥ 1 then xm ≥ 1 and xmφ is irrational, so xφδ ≠ 1. If m = 0 then
⌊x/φ⌋ = 0, so x < φ and x = 1; then δ = φ − 1 and xφδ = φ(φ−1) = 1. So x = 1 is a solution. For x ≥ 2 the equation
holds iff xφδ < 1.

**Step 3: xφδ < 1 iff x = F(n) with n odd.** (The same argument proves A001519's first Cloitre equation, published
separately.) Let x ≥ 2.

(⇒) Put N = y² − xy − x² = (y − xφ)(y + x/φ). N is a nonzero integer, since φ is irrational. Here y − xφ = −δ and
y + x/φ = x√5 − δ ∈ (0, x√5), so 0 < −N < δx√5 < √5/φ < 2 (using δ < 1/(xφ)). Hence N = −1.

The positive integer solutions of y² − xy − x² = ±1 with y ≥ x are exactly the pairs (F(i), F(i+1)), i ≥ 1. Indeed
(1,1) and (1,2) are solutions. If (x,y) is a solution with x < y, then y ≤ 2x, since y > 2x would give
y² − xy − x² = y(y−x) − x² > 2x² − x² ≥ 1. Then (y−x, x) is a solution with the opposite sign, with 1 ≤ y − x ≤ x and a
smaller first coordinate: (x)² − x(y−x) − (y−x)² = −(y² − xy − x²). The descent stops at x = y, which forces (1,1).
Reversing it, every solution comes from (1,1) by (x,y) ↦ (y, x+y), which maps (F(i), F(i+1)) to (F(i+1), F(i+2)).
By Cassini, F(i+1)² − F(i+1)F(i) − F(i)² = (−1)^i, so N = −1 forces i odd. Since x = F(i) ≥ 2, i ≥ 3.

(⇐) For odd n ≥ 3, the identity F(n+1) − φF(n) = ψⁿ with ψ = −1/φ gives F(n)φ − F(n+1) = φ^{−n} ∈ (0,1), so
y = F(n+1) and δ = φ^{−n}. With F(n) = (φⁿ + φ^{−n})/√5 (n odd),
xφδ = F(n)φ^{1−n} = (φ + φ^{1−2n})/√5. This is < 1 iff φ^{1−2n} < √5 − φ = 1/φ, i.e. iff 2n − 1 > 1, which holds. ∎

So the positive solutions are 1, 2, 5, 13, 34, ..., exactly the set of values of A001519, as Cloitre stated.
