# Erdős–Woods for five shifts from c < rad(abc)^3

## Headline

Assuming the inequality c < rad(abc)^3 for all coprime triples a + b = c (Q. Ju, "The inequality c < rad(abc)^3 for all abc-triples", recent preprint 2612.03879, Theorem 1.1), **the product of any five consecutive positive integers has radical larger than the smallest of them**, and therefore **the Erdős–Woods conjecture holds with k = 5**: if rad(x+i) = rad(y+i) for i = 0, 1, 2, 3, 4, then x = y (Theorems A and B). This improves k = 7 in the repository note HexagonCrossingsWithTopResults (ErdosWoodsFromExplicitABC.md). The new idea is to multiply several weighted abc inequalities together, choosing the weights as a fractional packing of polynomial identities. With exponent 3 this method reaches k = 5 and provably cannot reach k = 4 (Theorem E).


Throughout, **(J)** denotes Ju's Theorem 1.1: *every triple of coprime positive integers with a + b = c satisfies c < rad(abc)^3.* We checked this wording, which has no constant and a strict inequality, against Theorem 1.1 in the preprint's TeX source. "PROVED" means proved from the hypotheses stated in the item.

## Results

| # | Statement | Status |
|---|---|---|
| A | (J) ⇒ for every n ≥ 1, P = rad(n(n+1)(n+2)(n+3)(n+4)) satisfies 864·P^6 > n^7 and P > n | PROVED (from J) |
| B | (J) ⇒ Erdős–Woods with k = 5: rad(x+i) = rad(y+i) for 0 ≤ i ≤ 4 implies x = y | PROVED (from J) |
| C | Packing criterion: under c ≤ K·rad(abc)^λ, every finite set of shifts I whose identity-packing value v(I) exceeds λ admits only finitely many pairs x < y with rad(x+i) = rad(y+i) for all i ∈ I, with an explicit bound. Window values: v(3) = 2, v(4) ≥ 5/2, v(5) ≥ 7/2, v(6) ≥ 4. So k = 3, 4, 5, 6 follow from any explicit abc with λ < 2, 5/2, 7/2, 4 respectively | PROVED |
| D | (J) ⇒ the five-position pattern {0, 2, 3, 4, 6} is rigid: rad(x+i) = rad(y+i) for i ∈ {0,2,3,4,6} implies x = y (open question 2 of ErdosWoodsFromExplicitABC.md) | PROVED (from J) |
| E | Barrier: for \|I\| ≤ 4, v(I) ≤ 3 (Mason–Stothers), and adding shifts of x as well as y gives nothing new (reduction lemma). So this method cannot obtain k = 4 from exponent 3 | PROVED (statement about the method) |
| F | Baker's explicit abc conjecture ⇒ Erdős–Woods with k = 3, with no exceptional pairs | CONDITIONAL (Baker's explicit abc); KNOWN: Shorey–Tijdeman, arXiv 1612.05438, Thm 9.1 |

---

### Notation

For an integer n ≥ 1, rad(n) is the product of the distinct primes dividing n. For a finite set I of nonnegative integers and an integer y ≥ 0, put P_I(y) = rad(∏_{i∈I}(y+i)).

**Lemma 0 (the basic divisibility).** Let 1 ≤ x < y and let I be a finite set with rad(x+i) = rad(y+i) for every i ∈ I. Put D = y − x. Then P_I(y) divides D, and so P_I(y) ≤ D ≤ y − 1.

*Proof.* Let p be a prime dividing y + i for some i ∈ I. Then p divides rad(y+i) = rad(x+i), so p divides x + i, and hence p divides (y+i) − (x+i) = D. Since P_I(y) is squarefree and each of its primes divides D, P_I(y) divides D. ∎

### A. The radical of five consecutive integers

**Theorem A.** Assume (J). For every integer n ≥ 1, the number P = rad(n(n+1)(n+2)(n+3)(n+4)) satisfies
 (i) 864·P^6 > n^7, and
 (ii) P > n.

*Proof.* (i) Write y = n. We use three identities, each checked by expanding both sides:
 (I1) y(y+2) + 1 = (y+1)^2,
 (I2) (y+2)(y+4) + 1 = (y+3)^2,
 (I3) y(y+3)^2 + 4 = (y+1)^2(y+4).
In (I1) and (I2) the summands are coprime, because one of them is 1. By (J),
 (y+1)^2 < rad(y(y+1)(y+2))^3 = P_{012}^3 and (y+3)^2 < P_{234}^3,
where P_S denotes rad(∏_{i∈S}(y+i)).
In (I3) put g = gcd(y(y+3)^2, 4). This g divides 4, and (y(y+3)^2/g, 4/g, (y+1)^2(y+4)/g) is a coprime triple of positive integers. Its product divides 4·y(y+3)^2(y+1)^2(y+4). One of y, y+1 is even, so 2 already divides P_{0134}, and the radical of the product divides P_{0134}. By (J), (y+1)^2(y+4)/g < P_{0134}^3, so
 (y+1)^2(y+4) < 4·P_{0134}^3.
Multiply the three inequalities:
 y^7 < (y+1)^4 (y+3)^2 (y+4) < 4·(P_{012} P_{234} P_{0134})^3.
Now compare P_{012}P_{234}P_{0134} with P^2 one prime at a time.
- Each position 0, 1, 2, 3, 4 lies in exactly two of the sets {0,1,2}, {2,3,4} and {0,1,3,4}. A prime p ≥ 5 divides at most one of y, …, y+4, so it divides exactly two of the three radicals if it divides P, and none otherwise.
- The primes 2 and 3 each divide at most all three radicals, against two copies in P^2.
Hence P_{012}P_{234}P_{0134} ≤ 2·3·P^2, and y^7 < 4·216·P^6 = 864·P^6.

(ii) Suppose P ≤ n. Then (i) gives n^7 < 864 P^6 ≤ 864 n^6, so n < 864 and P < 864. Among five consecutive integers there are multiples of 2, 3 and 5, so 30 divides P. In particular n ≥ P ≥ 30. Write P = 30m. Then m is squarefree, coprime to 30 and m < 864/30 < 29, so m = 1 or m is a single prime q ∈ {7, 11, 13, 17, 19, 23}, because a product of two primes ≥ 7 is at least 49. Such a q ≥ 7 divides at most one of the five numbers n, …, n+4. So at least four of these five consecutive integers, all ≥ 30, have no prime factor other than 2, 3 and 5. Four of five consecutive positions always contain two different pairs of adjacent positions. So there would be two different pairs (a, a+1) of consecutive 5-smooth integers with a ≥ 30.

By Størmer's theorem on consecutive smooth numbers (C. Størmer, 1897; the full list for the primes 2, 3, 5 is in D. H. Lehmer, "On a problem of Størmer", Illinois J. Math. 8 (1964)), the only such pair with a ≥ 30 is (80, 81). This can also be read off by hand from the roughly sixty 5-smooth numbers in [30, 868]. That is a contradiction, so P > n. ∎

*Remark.* Part (i) is the shape the method naturally produces: it is the exponent 7/6 of Theorem C with v(5) = 7/2 and λ = 3. Part (ii) is the form needed for Erdős–Woods.

### B. Erdős–Woods with k = 5

**Erdős–Woods conjecture** (A. R. Woods, 1981; Erdős). There is a k such that positive integers x, y with rad(x+i) = rad(y+i) for all 0 ≤ i < k must be equal. For k = 2 it fails infinitely often, for example with x = 2^n − 2 and y = 2^n(2^n − 2).

**Theorem B.** Assume (J). If x, y ≥ 1 and rad(x+i) = rad(y+i) for i = 0, 1, 2, 3, 4, then x = y.

*Proof.* Suppose x ≠ y, say x < y. By Lemma 0 with I = {0,…,4}, P_I(y) ≤ y − 1. Theorem A(ii) with n = y gives P_I(y) > y. These contradict each other. ∎

This replaces the k = 7 proof in the repository note HexagonCrossingsWithTopResults (ErdosWoodsFromExplicitABC.md, Theorem 6). That proof used one degree-4 identity on the pattern {0,2,3,4,6}. Here, three identities of degree 2, 3 and 2, each of degree ≤ 3, are combined with weight 1/2 each.

### C. The packing criterion

**Definitions.** Let I be a finite set of nonnegative integers. An *identity on I* is a triple (A, B, C) of polynomials in y with A + B = C identically, where each is a positive integer times ∏_{i∈I}(y+i)^{e_i} with e_i ≥ 0, and the three supports {i : e_i > 0} are pairwise disjoint. One of the three may be a constant.

Every rational linear relation αA' + βB' = γC' among such products can be put in this form. Its three terms are positive for y ≥ 0, so the coefficients cannot all have the same sign. Move the term of the lone sign to the other side and clear denominators.

Write supp(t) for the union of the three supports of an identity t, and d_t = deg C_t. C_t is the largest term for y > 0, so d_t is the maximal degree. A *packing* is a finite family of identities t on I with weights w_t ≥ 0 such that Σ_{t: i ∈ supp(t)} w_t ≤ 1 for every i ∈ I. Its value is Σ_t w_t d_t. The *packing value* v(I) is the supremum over packings. By Lemma E1 below the identities on I form a finite list, so this supremum is the maximum of a finite linear programme. We write v(k) = v({0, …, k−1}).

**Theorem C.** Let λ ≥ 1 and K ≥ 1. Assume **(abc_{λ,K})**: c ≤ K·rad(abc)^λ for all coprime positive a + b = c. Let I be finite, and let {(t, w_t)} be a packing of value v > λ, with W = Σ w_t. For each t fix a positive integer N_t such that gcd(A_t(y), B_t(y)) divides N_t for all integers y ≥ 0. Such an N_t exists: A_t and B_t are coprime in ℚ[y], so a·A_t + b·B_t = N_t for some a, b ∈ ℤ[y]. Let κ_t be the radical of the product of the three integer coefficients of t, and let s = max I − min I. Then every pair 1 ≤ x < y with rad(x+i) = rad(y+i) for all i ∈ I satisfies
 y^{v−λ} < M := ∏_t (K N_t κ_t^λ)^{w_t} · ∏_{p ≤ s} p^{λ·max(W−1, 0)}.

*Proof.* Fix t, and let g = gcd(A_t(y), B_t(y)), which divides N_t. The triple (A_t(y)/g, B_t(y)/g, C_t(y)/g) is coprime and positive. The radical of its product divides κ_t·P_{supp(t)}(y). By (abc_{λ,K}),
 y^{d_t} ≤ C_t(y) ≤ N_t·K·(κ_t P_{supp(t)}(y))^λ.
Raise this to the power w_t and multiply over t:
 y^v ≤ ∏_t (K N_t κ_t^λ)^{w_t} · (∏_t P_{supp(t)}(y)^{w_t})^λ.
A prime p > s divides y + i for at most one i ∈ I. Its exponent in ∏_t P_{supp(t)}^{w_t} is therefore at most the total weight through that i, which is ≤ 1. A prime p ≤ s has exponent ≤ W there. So ∏_t P_{supp(t)}(y)^{w_t} ≤ P_I(y)·∏_{p ≤ s} p^{max(W−1,0)}. Lemma 0 gives P_I(y) < y, and dividing by y^λ gives the claim. ∎

**Corollary C1 (window values).** The following packings are explicit, so they give proved lower bounds for v(k).
- v(3) ≥ 2: (I1) on {0,1,2} with weight 1.
- v(4) ≥ 5/2: weight 1/2 on each of y(y+2) + 1 = (y+1)^2, (y+1)(y+3) + 1 = (y+2)^2 and y + 3 = (y+3).

  The third is the pair identity y + 3 = y + 3, read as A = y, B = 3, C = y+3 with support {0,3}. Every position is covered with weight 1, and the value is 1 + 1 + 1/2.
- v(5) ≥ 7/2: weight 1/2 on each of (I1), (I2) and (I3), as in Theorem A.
- v(6) ≥ 4: weight 1/2 on each of y(y+3)^2 + 4 = (y+1)^2(y+4), y(y+5) + 6 = (y+2)(y+3) and (y+1)(y+4)^2 + 4 = (y+2)^2(y+5). Each position is covered exactly once, and the value is (3+2+3)/2.

Hence, under (abc_{λ,K}), Erdős–Woods holds with k = 3, 4, 5, 6 for all pairs outside an explicit finite range whenever λ < 2, 5/2, 7/2, 4 respectively. With (J) (λ = 3, K = 1) and k = 5, Theorem A carries out this bound with the constants made sharp, and also disposes of the finite range.

The upper bound v(3) ≤ 2 holds by Lemma E1. The equalities v(4) = 5/2, v(5) = 7/2 and v(6) = 4 are linear-programming optima over the complete identity lists; see the enumeration-only data. For v(4) the dual certificate (1/2, 3/4, 3/4, 1/2) checks by hand against the list.

### D. The pattern {0, 2, 3, 4, 6}

**Theorem D.** Assume (J). If x, y ≥ 1 and rad(x+i) = rad(y+i) for i ∈ {0, 2, 3, 4, 6}, then x = y.

*Proof.* Suppose x < y, put I = {0,2,3,4,6} and P = P_I(y). We use the identity (y+2)^3(y+6) = y(y+4)^3 + 16(y+3). The repository note ErdosWoodsFromExplicitABC.md, Lemma 6.1 and the proof of Theorem 6(a), shows that the gcd g of the two summands divides 48. We checked that step.

The radical of the reduced triple divides rad(2·y(y+2)(y+3)(y+4)(y+6)), and this equals P because one of y, y+3 is even. By (J),
 y^4 < (y+2)^3(y+6) < 48·P^3.
(The source note bounded the radical by 2·rad(D) and reached only y < 384.) We need two facts.
- 30 divides P. One of y, y+3 is even, and one of y, y+3, y+6 is divisible by 3. The offsets 0, 2, 3, 4, 6 are 0, 2, 3, 4, 1 mod 5, so they cover every residue class, and 5 divides one of the five numbers.
- P < y. This is Lemma 0.

So y^4 < 48 y^3, which gives y < 48. Then 30 ≤ P < y < 48 and 30 | P force P = 30. So y^4 < 48·27000 = 1,296,000, which gives y ≤ 33. Together with y > P = 30, this leaves y ∈ {31, 32, 33}, and in each case one of y, y+2 has a prime factor above 5: 31, 34 = 2·17, 33 = 3·11. That contradicts P = 30. ∎

### E. Why the method stops at five

**Lemma E1 (Mason–Stothers bound).** For every identity t on I, d_t ≤ #supp(t) − 1. Consequently v(I) ≤ #I − 1 for every I, and v(I) ≤ 3 when #I ≤ 4.

*Proof.* A, B, C are pairwise coprime polynomials, not all constant, with A + B = C. Mason–Stothers gives max deg ≤ n₀(ABC) − 1, and the distinct roots of ABC are the −i for i ∈ supp(t). For a packing, Σ w_t d_t ≤ Σ_t w_t(#supp(t) − 1) ≤ (1 − 1/#I)·Σ_t w_t·#supp(t) ≤ (1 − 1/#I)·#I. The last step uses Σ_t w_t #supp(t) = Σ_i Σ_{t∋i} w_t ≤ #I. ∎

With λ = 3, Theorem C needs v(I) > 3, which Lemma E1 rules out for #I ≤ 4. A packing of value exactly 3 only gives P_I(y) ≥ c·y. This is compatible with P_I(y) ≤ y − 1, so no contradiction follows.

**Lemma E2 (no two-variable identities).** Let A, B, C be pairwise coprime polynomials in ℚ[x, y]. Suppose each is a nonzero rational constant times a product of linear forms x + i and y + j, and αA + βB = γC with α, β, γ ∈ ℚ^×. Then either A, B, C all lie in ℚ[y], or they all lie in ℚ[x]. So allowing the shifts of x as well as those of y produces no new identities.

*Proof.* Write each as u(y)·a(x), with u ∈ ℚ[y] and a ∈ ℚ[x] monic, and do the same for B and C with (v, b) and (w, c). The relation αu·a + βv·b − γw·c = 0 holds in F[x], where F = ℚ(y).

The polynomials a, b, c have rational coefficients. If they were ℚ-linearly independent they would be F-linearly independent, and the relation would force αu = βv = γw = 0, which is impossible. So a, b, c satisfy a nontrivial ℚ-relation. If two of a, b, c are proportional, they are coprime monic polynomials and hence both equal 1. The relation then puts the third in ℚ[y]·(the other two), so it is constant in x as well, and A, B, C all lie in ℚ[y]. Otherwise the ℚ-relation space is one-dimensional with all three coefficients nonzero. Then (αu, βv, −γw) is an F-multiple of a rational vector, so u, v, w are pairwise proportional. Being pairwise coprime, they are constants, and A, B, C all lie in ℚ[x]. ∎

Identities that use D = y − x as a factor do exist, for example (y+i)(x+j) − (x+i)(y+j) = (j−i)D. They fail for a different reason. gcd(x+i, D) = gcd(x+i, y+i) can be as large as min(x+i, D), so no gcd bound N_t exists and the step in Theorem C breaks. Lemmas E1 and E2 together say this: from exponent 3, the "identities among shifts with bounded gcd" approach gives k = 5 and no smaller k. This is a statement about the method. It is not a proof that k = 4 does not follow from (J).

### F. k = 3 under Baker's explicit abc

**Proposition F.** Assume Baker's explicit abc conjecture (A. Baker, 2004), in the form c < rad(abc)^{7/4} for all coprime triples, which Laishram and Shorey ("Baker's explicit abc-conjecture and applications", Acta Arith. 155 (2012)) derive from it. Then rad(x+i) = rad(y+i) for i = 0, 1, 2 implies x = y.

*Proof.* Suppose x < y and let P = rad(y(y+1)(y+2)). Lemma 0 gives P ≤ y − 1. Apply the hypothesis to y(y+2) + 1 = (y+1)^2: (y+1)^2 < P^{7/4} < y^{7/4}, which is false for every y ≥ 1. ∎

Under the plain abc conjecture (exponent 1 + ε with an ineffective constant) the same identity gives k = 3 for all but finitely many pairs; this is Langevin's observation. The point of Proposition F is that Baker's explicit form leaves no exceptional pairs. This is already Theorem 9.1 of Shorey and Tijdeman, "Arithmetic properties of blocks of consecutive integers" (arXiv 1612.05438, Section 9), with essentially the same proof; it is included only for completeness and is not claimed as new. The note ErdosWoodsFromExplicitABC.md (Remark (1) after Theorem 6) said only that Baker's form gives k = 7. With exponent 7/4 < 2 it gives k = 3 outright.

---

## What is new relative to the sources

- A: the lower bound rad(n(n+1)⋯(n+4)) > n, and 864·P^6 > n^7, from (J). Neither Ju's preprint nor our notes contain it.
- B: Erdős–Woods with k = 5 from (J), improving k = 7 in ErdosWoodsFromExplicitABC.md.
- C: the fractional-packing method (multiplying weighted abc inequalities across several identities) and its exponent thresholds λ < v(k), with v(4) ≥ 5/2, v(5) ≥ 7/2, v(6) ≥ 4. Previously a single identity of degree > λ was required, which needed window 7 at λ = 3.
- D: closes open question 2 of ErdosWoodsFromExplicitABC.md, where emptiness of {0,2,3,4,6} was enumeration-only; the bound improves from y < 384 to y < 48.
- E: answers open question 1 of ErdosWoodsFromExplicitABC.md for the identity method. Mason–Stothers makes the identity search finite, so "none at any degree" holds, and Lemmas E1 and E2 give the exact limit: 5 shifts at exponent 3.
- F: not new; Shorey–Tijdeman (arXiv 1612.05438, Thm 9.1). It corrects the remark in ErdosWoodsFromExplicitABC.md, which said only k = 7.

Not reached (part (b) targets). Each of these needs an exponent below 3 in the standard deduction, and the packing method does not change that, because each problem supplies a single identity on at most three positions (Lemma E1):
- three consecutive powerful numbers, or three powerful numbers in arithmetic progression: λ < 4/3;
- infinitely many non-Wieferich primes (Silverman's argument): λ < 2;
- the two-shift problem rad(x) = rad(y), rad(x+1) = rad(y+1) (Makowski's question): v(2) = 1, so only P > y^{1/3}.

## Enumeration-only data

All programs are C++ (g++ -O2 -std=c++17), each runs in under a minute, and they sit beside this report.
- ident_lp.cpp lists every identity on the window {0, …, K−1}. The list is complete because Lemma E1 bounds the degree by K − 1. It then solves the packing LP.
  - Counts: 6 identities (K = 3), 15 (K = 4), 38 (K = 5), 69 (K = 6).
  - LP optima: v(3) = 2, v(4) = 5/2, v(5) = 7/2, v(6) = 4, attained by the packings of Corollary C1.
  - No identity of degree 3 on {0,1,2,3}. On {0,…,4} there are exactly two of degree 3: (I3) and y^2(y+3) + (y+1)(y+4)^2 = 2(y+2)^3.
  - Outputs: ident_lp_K5.txt and ident_lp_K6.txt.
- pattern_lp.cpp does the same for every primitive 5-element pattern {0 < a < b < c < d ≤ 12}, up to reflection: 245 patterns. Exactly 36 have v(I) > 3, so by Theorem C each admits only finitely many pairs under (J), with an explicit bound. Among them are {0,1,2,3,4} (v = 7/2), {0,2,3,4,6} (v = 4), {0,1,3,4,9} (v = 7/2), {0,1,2,3,6} (v = 16/5) and {0,2,4,5,8} (v = 16/5, using only degree ≤ 2 identities). Full list: pattern_lp_N13.txt.
- rad5_check.cpp checks (I1)–(I3) exactly for y ≤ 10^6. For y ≤ 2·10^7 it finds:
  - no y with rad(y⋯(y+4)) ≤ y;
  - min over y ≥ 1000 of log rad(y⋯(y+4))/log y is 2.931 (at y = 334080), far above the proved 7/6;
  - min over y ≥ 1000 of log rad(y⋯(y+3))/log y is 2.175 (at y = 2400);
  - no y with rad over the pattern {0,2,3,4,6} at most y.

## Open questions

1. Does (J) imply Erdős–Woods with k = 4? Lemmas E1 and E2 show that any proof must use information beyond three-term identities with bounded gcd. For example it could use the relations x + i + D = y + i, whose gcd gcd(x+i, D) is unbounded, or a sharper upper bound for rad(D) than D. Equivalently: does (J) imply rad(y(y+1)(y+2)(y+3)) ≥ y − O(1)? The packing gives only y^{5/6}.
2. Are there infinitely many primitive 5-element patterns I with v(I) > 3? The enumeration finds 36 with span ≤ 12, and degree-2 identities of the form (y+a)(y+b) − (y+c)(y+e) = const with a + b = c + e suggest infinite families.
3. For the 34 listed patterns other than {0,…,4} and {0,2,3,4,6}, does the finite range left by Theorem C contain any pair? A Størmer-type argument as in Theorems A and D should settle each one, but we have not written these out.
4. Is v(5) = 7/2 optimal by a hand-checkable dual certificate? This matters only for the barrier: an exponent below 7/2 is needed for k = 5 by this method, and that is attained.
5. Under an explicit abc with exponent λ < 5/2 (no such statement is currently claimed), k = 4 follows outside an explicit range. Ju's Remark 1.2 suggests a large-height slope of about 2.94, which would not suffice.
