# Prescribed homology spheres: every rational slope can be forced

> **Status.** Informal written proofs, self-checked, for review. Nothing here is machine-checked.

Informal written proofs. Notation: circles are parallel in S² × S¹; a slope is ρ = b/n ∈ ℚ ∪ {∞} in lowest terms (∞ = ±1/0). For a set S of circles

T_S = Σ_{v∈S} b_v ∏_{w≠v} n_w , |H_1(M_S)| = |T_S|.

A **test** is a nonempty set S, and it demands |T_S| = 1 (M_S is an integral homology sphere). An **HS instance** is a finite list of tests of any sizes. No other kind of test is used. Negating all slopes preserves every test.

Two facts are used throughout. If |T_S| = 1, the denominators in S are pairwise coprime, and if one slope of S is ∞ all others in S are integers. If |T_S| = 1 and all slopes in S are finite, Σ_S ρ_v = ±1/∏n_v. Write ρ ~ σ for |n b' − n' b| = 1 (Farey adjacency), so {v,w} is a test iff ρ_v ~ −ρ_w, and {v} is a test iff ρ_v = 1/n for some n ∈ ℤ.

For tests of at most three circles, a solvable HS instance has a solution in ℤ ∪ {∞}. For large tests this fails as badly as possible.

**Theorem 1 (forcing).** For every finite set Q ⊂ ℚ ∪ {∞} there is a solvable HS instance with distinguished circles v_x (x ∈ Q) such that every solution has slope(v_x) = ηx for all x ∈ Q, with one common sign η = ±1.

**Corollary 2.** There is a solvable HS instance with no solution in ℤ ∪ {∞}; and for each D one with no solution all of whose denominators are ≤ D. So no retraction onto slopes of bounded denominator exists.

**Theorem 3 (huge solutions).** There are solvable HS instances with O(t) circles and O(t) tests in which every solution contains a slope of denominator at least 2^{2^t}. Outside a fixed part, independent of t, all tests have at most three circles.

So listing the slopes in binary is not a polynomial-size certificate. Whether the problem is in NP by other means, or decidable, is not settled here.

## 1. Pinning ±1

Take circles u_1,…,u_m (intended slope 1) and w_1,…,w_m (intended −1), m ≥ 10. Tests: every set of a of the u's and b of the w's with |a − b| = 1 and a + b ≤ 9.

**Lemma 4.** In every solution there is η = ±1 such that all u's but at most one have slope η and all w's but at most one have slope −η.

*Proof.* One-element tests give slopes u_i = 1/n_i, w_j = 1/m_j. Any two of these circles lie in a common test, so all these integers are pairwise coprime (in particular at most one is 0). Among three u's some two have n + n' ≠ 0: otherwise all three would be 0. The test {u,u',w_j} says nn' + m_j(n+n') = ±1, so the m_j take at most two values. A value taken twice is ±1, by coprimality. Hence all m_j but at most one are ±1; likewise the n_i. Drop the exceptions. At least five of the remaining n_i are equal, say to η. With any four remaining w's, 5η + Σ w = ±1, which forces all four w's to be −η. So all remaining w's are −η. Exchanging roles, all remaining u's are η. ∎

Replace a solution by its negative if necessary, so that η = 1.

## 2. An equidistribution lemma

Fix K ≥ 102 and an odd q ≥ 1. 𝒫_1,…,𝒫_{2K+1} will be disjoint finite sets of primes not dividing 2q.

**Lemma 5.** For every ε > 0 the sets can be chosen, with all primes as large as desired, such that for any set J of at least K − 2 indices, any primes p, p' from two different 𝒫_i with i ∉ J, and w = ∏_{j∈J} r_j with r_j ∈ 𝒫_j independent and uniform: each unit class modulo qpp' is taken by w with probability (1+θ)/φ(qpp'), |θ| ≤ ε.

*Proof.* Let 𝒫⁰_j be the primes in (4^jZ, 2·4^jZ], R_j = |𝒫⁰_j| ≫ Z/log Z. Implied constants depend on K and q. All primes are O(Z). Call a primitive character χ *bad* if its conductor is dp or dpp' with d | q and p ≠ p' in ⋃𝒫⁰_j, and |Σ_{r∈𝒫⁰_j} χ(r)| ≥ Z^{−1/40}R_j for some j. For each j apply the large sieve inequality to the fifth power (Σ_r χ(r))⁵ = Σ_n a_nχ(n). Here n ≪ Z⁵, conductors are ≪ Z², and Σ|a_n|² ≤ 120 R_j⁵. So the sum of |Σ_rχ(r)|^{10} over all these χ is ≪ (Z⁵ + Z⁴)R_j⁵, and the number of bad χ is ≪ Z^{1/4} Z⁵/R_j⁵ ≤ Z^{1/3} for large Z. For each bad χ delete one prime of ⋃𝒫⁰_j dividing its conductor. Let 𝒫_j be what is left.

Now let χ be a nonprincipal character modulo qpp', with p, p' as stated. If its conductor does not divide q, it is induced by a primitive character that is not bad, and |E_{r∈𝒫_j}χ(r)| ≤ 3Z^{−1/40} for j ∈ J. If its conductor divides q, the same mean is o(1), by the prime number theorem in progressions. By orthogonality |θ| is at most Σ_{χ≠1}∏_{j∈J}|E_{𝒫_j}χ| ≤ q·o(1) + O(Z²)·(3Z^{−1/40})^{100} → 0. ∎

## 3. The cloud

Take ε = K^{−4} and sets 𝒫_j as in Lemma 5 for all the q needed (use their least common multiple). Circles [p,a] for p ∈ ⋃𝒫_j and 1 ≤ a ≤ p−1, with intended slope a/p; and the circles of Section 1, with m large.

*Cloud tests.* For each K-set I of indices and primes p_i ∈ 𝒫_i (i ∈ I), put N = ∏p_i and let a_i ∈ [1,p_i−1] be the inverse of N/p_i modulo p_i. Then Σ a_i/p_i = k + 1/N for an integer k ≥ 0. The test consists of the circles x_i = [p_i,a_i] together with any k of the w's (one test for each choice).

The intended slopes satisfy all tests. Let φ be any solution, with η = 1.

*No infinities.* By Lemma 5 two cloud circles whose primes are in different 𝒫_i lie in a common cloud test. Hence cloud circles with φ = ∞ all have primes in one 𝒫_i. Discard that i (or any one i), leaving 2K indices. In the tests we always use w's of slope −1.

Put g[p,a] = φ[p,a] − a/p. For a cloud test, with n_i the denominators of φ(x_i),

F := Σ_i g(x_i) = ±1/∏n_i − 1/N, so |F| ≤ 2. (1)

*Random test.* Choose an ordered K-tuple of distinct indices among the 2K, then primes, uniformly. For i ≠ j, given p_i and p_j, the pair (a_i,a_j) corresponds bijectively to the class modulo p_ip_j of the product of the other primes. So it is uniform up to a factor 1 + O(ε). Consequently, given x_i and p_j, the residue a_j is uniform up to a factor 1 + O(ε). (2)

**Step 1: φ is close to the intended slopes on average.** Let M_p be a median of g[p,·] over a uniform a, and h[p,a] = g[p,a] − M_p. There is s[p,·] with values in [−1,1], with Σ_a s[p,a] = 0 and sh = |h|. Put

A = E|h(x_1)|, B = E|M_{p_1}|, G = Σ_j s(x_j).

* By (2), E[g(x_i)s(x_j)] = O(ε)(A+B) for i ≠ j; also E[g(x_i)s(x_i)] = A + O(ε)B, and E G² = K + O(εK²). So by (1)
 K·A − O(εK²)(A+B) ≤ E[FG] ≤ 2(E G²)^{1/2} ≤ 2(K + O(1))^{1/2}.
* By (1), E|Σ_i M_{p_i}| ≤ 2 + KA. Comparing two K-tuples that differ in one entry, E|M_{p_1} − M_{p_i}| ≤ 2(2+KA). As K·M_{p_1} = Σ_i M_{p_i} + Σ_i(M_{p_1} − M_{p_i}), we get B ≤ 2(2+KA).

With ε = K^{−4}, for K large, A ≤ 3K^{−1/2} and A + B = O(K^{1/2}).

*Remark.* This already excludes φ with values in ℤ: then |h[p,a]| is at least the distance from a/p + M_p to ℤ, whose mean over a is close to 1/4, contradicting A ≤ 3K^{−1/2}.

**Step 2: most cloud slopes are not integers.** Let λ_p be the proportion of a with φ[p,a] ∈ ℤ. For such a, |h[p,a]| is at least the distance of a/p + M_p from ℤ. At most λ_p p/2 + 1 values of a have this distance below λ_p/4. So λ_p² ≤ 8·mean_a|h[p,a]| + 4/p, and E λ_{p_1} = O(K^{−1/4}).

Fix a cloud circle x and condition on x_1 = x. By (2) the expected number of integers among φ(x_2),…,φ(x_K) is O(K^{3/4}). By Markov's inequality at least K/2 − 1 of them are non-integers with probability 1 − O(K^{−1/4}), and then (1) gives |F| ≤ 2^{1−K/2} + 1/N. Hence

E[ |F| | x_1 = x ] = O(K^{−1/4}) for every x. (3)

**Step 3: φ is close to the intended slope on every cloud circle.** Let e_i be the mean of g over the circles with prime in 𝒫_i (p uniform in 𝒫_i, then a uniform) and ē the mean of the 2K numbers e_i. By (2) and (3), for x with prime in 𝒫_i,

g(x) = O(κ) − (K−1)(2Kē − e_i)/(2K−1), κ = K^{−1/4}, (4)

where the error of equidistribution, O(Kε(A+B)), is included in O(κ). Averaging (4) over x and i gives Kē = O(κ). Averaging over x only gives e_i·K/(2K−1) = O(κ). Then (4) gives |g(x)| = O(κ) for every x. (5)

**Step 4: an approximate constant.** Let c/q be a rational with q odd. Add a circle X of intended slope c/q with these tests. For every K-set I and primes p_i with cN ≡ δ mod q, where δ = ±1, let a_i ∈ [1,p_i−1] be δ times the inverse of qN/p_i. Then c/q + Σa_i/p_i = k + δ/(qN) with k ∈ ℤ. The test consists of X, the [p_i,a_i], and any k of the w's (or any −k of the u's if k < 0). (If q = 1 take δ = 1.)

By Lemma 5 (modulo qp_i), in a uniformly random such test each a_i is uniform up to a factor 1 + O(ε). As in Step 2, with probability 1 − O(κ) at least K/2 of the φ(x_i) are not integers. In particular φ(X) ≠ ∞. Moreover φ(X) − c/q = F_X − Σg(x_i), where E|F_X| = O(κ) as before and E Σg(x_i) = Kē + O(Kε(A+B)) = O(κ). Therefore, with an absolute constant C,

|φ(X) − c/q| ≤ C·K^{−1/4}. (6)

## 4. Proof of Theorem 1

Given finitely many rationals c/q with q odd and any tolerance, Section 3 supplies circles which in every solution (with η = 1) are within the tolerance of these rationals. It remains to make them exact. For each constant we also force its negative, so "X ~ y" is available as the test {X, v_{−y}}.

* *0.* X within 1/4 of 0, with tests {X,w_j} for all j. Some w_j = −1, so X ~ 1, that is X = 1 ± 1/n or ∞. Only 0 is within 1/4 of 0.
* *±1.* X within 1/4 of ±1, with the test {X}.
* *Integers c, |c| ≥ 2.* X within 1/4 of c, and X adjacent to the integer one step nearer to 0.
* *x = b/n, n ≥ 3 odd.* The denominators of the two Farey parents of x add up to n, so x has a neighbour y of smaller odd denominator. By induction y is forced. Neighbours of y accumulate only at y, so for a small tolerance x is the only neighbour of y near x. Impose X ~ y and X near x.
* *x of even denominator, or x = ∞.* All neighbours of x have odd denominator. Choose three of them and impose adjacency to all three. Two distinct vertices of the Farey graph have at most two common neighbours: move one to ∞; then b/n with n ≥ 1 is adjacent to at most two integers. So X = x.

All these tests hold for the intended slopes. ∎ Corollary 2 is the case Q = {1/q}, with q > D.

## 5. Proof of Theorem 3

Force c₃ = 1/3 and x_0 = 1/7 by Theorem 1. This is the fixed part; normalise η = 1. Given a circle x of slope 1/n with 3 ∤ n, add circles y, V, w, V' and the tests

{y}, {x,y}, {y,c₃,V}; {w}, {x,y,w}, {w,c₃,V'}.

Then y = 1/m with n + m = ±1. The third test forces 3 ∤ m, and is solvable in V when 3 ∤ m, m ≠ 0. (The value m = 0 is excluded too, since 0 and 3 are not coprime.) If n ≡ 1 mod 3, then m = −n−1; if n ≡ 2, then m = −n+1. Next w = 1/W with nm + W(n+m) = ±1 and 3 ∤ W:

* n ≡ 1: W = −n(n+1) ± 1, where n(n+1) ≡ 2 mod 3, so W = 1 − n(n+1);
* n ≡ 2: W = n(n−1) ± 1, where n(n−1) ≡ 2, so W = n(n−1) − 1.

So w is forced, 3 ∤ W, W ≠ 0, and |W| ≥ n² − |n| − 1 ≥ n²/2 for |n| ≥ 7. The tests are solvable. Iterate from n = 7; the bound |W|/2 ≥ (|n|/2)² gives |n_t| ≥ 2·(7/2)^{2^t} > 2^{2^t}. ∎

Thus homology-sphere tests on at most three circles together with *one prescribed slope 1/3* already express n ↦ W exactly on integers n prime to 3, although without the prescribed slope everything retracts to ℤ ∪ {∞}.

## 6. Why this does not yet give undecidability

The known hardness reduction uses exact sums 1/n + 1/m = 1/k, in which the integers have a large common factor. Two circles with a common factor in their denominators never occur in one test. So such an equation would have to be expressed indirectly, through auxiliary circles.

Integer slopes do not help either. Write each finite slope as ⌊ρ⌋ + {ρ}. For fixed fractional parts and a fixed set of infinite slopes, the tests say only that the integer parts satisfy certain equations Σ_S⌊ρ_v⌋ = −j_S with 0 ≤ j_S ≤ |S|. Hence for a given instance the relation among integer slopes it defines is a finite union of cosets of lattices, and products of integers cannot be expressed that way.

Allowing in addition infinite-H_1 tests on one or two circles adds exact negation and copying. Theorems 1 and 3 remain true, and the two obstacles above are unchanged.

## ESTABLISHED

* Theorem 1, Corollary 2, Theorem 3: PROVED, using homology-sphere tests only. Inputs: the large sieve inequality and the prime number theorem in arithmetic progressions. Existence is effective in principle, but no explicit small instance is given.
* One prescribed slope 1/3 and tests of at most three circles force doubly exponential denominators: PROVED (Section 5).

## KILLED

* A retraction of the homology-sphere problem to ℤ ∪ {∞}, or to any set of slopes of bounded denominator.
* Membership in NP by writing down the slopes.
* Expressing multiplication through integer slopes (Section 6).

## SURVIVES

* Is the homology-sphere problem decidable? It is NP-hard and computably enumerable.
* Can exact sums with a common factor, 1/n + 1/m = 1/k, be defined by homology-sphere tests? With the square-type gate of Section 5 and a nonzero guard this would probably give hardness for rational polynomial equations.

## NEXT

* Addition z = x + y for coprime denominators: {W,x,y} and {W,−z} for three *distinct* circles W would force it. The missing step is to force distinctness.
* A small explicit instance for Corollary 2.
* The largest s such that tests of size ≤ s retract to ℤ ∪ {∞}: s ≥ 3, and s is finite by Corollary 2.

## Weakest steps

* Section 3, Step 1: the estimate of B, which removes a possible shift of the cloud slopes depending on p; and (4), where the mean over the other 2K − 1 index sets is converted to a pointwise bound.
* Lemma 5 needs uniform relative equidistribution modulo qpp' while the primes have size about (qpp')^{1/2}. This is why K ≥ 102 and deletion of bad primes are used.
* Novelty has not been searched.
