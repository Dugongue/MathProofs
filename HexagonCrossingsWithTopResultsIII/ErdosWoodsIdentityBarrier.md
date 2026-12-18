# Three-term identities for Erdős–Woods and the exponent barrier

## Headline

We did **not** obtain Erdős–Woods with k = 4 (or k = 3) from Q. Ju's inequality c < rad(abc)^3 (Hexagon preprint 2612.03879, Theorem 1.1). The best new theorem is a **complete classification of three-term identities in two variables** (Theorem 1). For every finite set I of shifts, a pairwise-coprime identity among products of the forms x+i, y+i (i ∈ I), y − x and constants is one of three kinds: an identity in x alone or in y alone; the trivial identity (y+i) − (x+i) = y − x; or the cross identity (x+i)(y+j) − (x+j)(y+i) = (j−i)(y−x). Consequently the abc-identity method, now with x, y and y − x allowed, proves k = 4 exactly when the exponent is below 5/2, and k = 3 exactly when it is below 2 (Theorem 2). Exponent 3 is therefore out of reach for k = 4 by any such argument, with every gcd taken into account.

Under Ju's inequality we also prove that a hypothetical pair for k = 4 is very rigid: y − x = rad(y(y+1)(y+2)(y+3))·m with m < 3y^{1/6}, and the gcds gcd(x+i, y+i) exceed the radicals rad(y+i) by a total factor below 36·y^{1/6} (Theorem 3).

The named conjecture is not closed here. We also found that one item of the repository note HexagonCrossingsWithTopResultsII (ErdosWoodsFiveShifts.md, Proposition F) is already in the literature (Item 4).

Throughout, **(J)** is Ju's Theorem 1.1: *every triple of coprime positive integers with a + b = c satisfies c < rad(abc)^3.* We checked this wording against the TeX source of 2612.03879. Its Remark 1.2 states that nothing below exponent 3 is claimed. "PROVED (from J)" means proved from (J) and the inputs cited.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Classification. For any finite I ⊂ ℤ_{≥0}, the pairwise-coprime three-term identities among products of x+i, y+i (i ∈ I), y−x and constants are exactly: one-variable identities, (y+i)−(x+i) = y−x, and (x+i)(y+j)−(x+j)(y+i) = (j−i)(y−x) | PROVED |
| 2 | Barrier. Apply abc with exponent λ and an explicit constant to the gcd-reduced triples of all identities in Item 1, at any weights. For I = {0,1,2,3} this proves Erdős–Woods with k = 4 when λ < 5/2 and proves nothing when λ > 5/2. For I = {0,1,2} the threshold is 2. In particular (J) cannot give k ≤ 4 by this method | PROVED (statement about the method; the "if" directions are proved inequalities) |
| 3 | Structure under (J). If x < y and rad(x+i) = rad(y+i) for 0 ≤ i ≤ 3, put P = rad(∏(y+i)) and m = (y−x)/P. Then m is an integer with m < 3y^{1/6}; ∏_i gcd(x+i,y+i)/rad(y+i) ≤ 12m; y − x > y^{5/6}/3; and y < (3(y−x))^{6/5}. For three shifts: m < y^{1/3} and y < (y−x)^{3/2} | PROVED (from J) |
| 4 | Literature for k = 2, 3, and a priority correction: the statement "Baker's explicit abc ⇒ k = 3 with no exceptions" (Proposition F of ErdosWoodsFiveShifts.md) is Theorem 9.1 of Shorey–Tijdeman (2016) | literature (sourced) |
| 5 | Erdős–Woods with k = 4 (or 3) from (J) | OPEN; Item 2 locates the block |

---

### Notation and two basic facts

rad(n) is the product of the distinct primes dividing n. Fix 1 ≤ x < y with rad(x+i) = rad(y+i) for all i in a finite set I. Put
- a_i = x+i and b_i = y+i;
- R_i = rad(b_i) = rad(a_i);
- D = y − x;
- g_i = gcd(a_i, b_i);
- P = rad(∏_{i∈I} b_i).

**Fact 0 (Lemma 0 of ErdosWoodsFiveShifts.md).** Every prime of P divides D, so P | D and P ≤ D < y. *Proof.* If p | b_i then p | a_i, so p | b_i − a_i = D. ∎

**Fact 0'.** (a) R_i | g_i and g_i | D. (b) Put α_i = a_i/g_i and β_i = b_i/g_i. Then α_i and β_i are coprime, and every prime dividing α_iβ_i divides R_i. (c) For i ≠ j, gcd(g_i, g_j) divides j − i, and every common prime of R_i and R_j divides j − i.

*Proof.* (a) Every prime of R_i divides both a_i and b_i. Also g_i divides b_i − a_i = D. (b) This holds by the definition of g_i, and α_i, β_i divide a_i, b_i. (c) g_i divides a_i and g_j divides a_j, and gcd(a_i, a_j) divides j − i. A prime common to R_i and R_j divides both a_i and a_j. ∎

---

### 1. Classification of two-variable three-term identities

Homogenise with a third variable z, and write D for the linear form y − x, so that y = x + D. Let I be a finite set of integers. The forms are
 X_i = x + i z, Y_i = x + D + i z (i ∈ I), D, z,
which are pairwise non-proportional linear forms in ℚ[x, D, z]. An **identity** is a relation αA + βB + γC = 0 with α, β, γ ∈ ℚ^×, where A, B, C are pairwise coprime monomials in these forms of a common degree n ≥ 1. Dehomogenising (z = 1) gives exactly the identities among products of x+i, y+i, y−x and constants. The factor z encodes a constant term.

**Theorem 1.** Every identity is, up to order and scalars, one of:
 (i) an identity involving only {X_i} ∪ {z}, or only {Y_i} ∪ {z} (one variable);
 (ii) Y_i − X_i = D (degree 1);
 (iii) X_i Y_j − X_j Y_i = (i − j)·D z for some i ≠ j in I (degree 2), that is, (x+i)(y+j) − (x+j)(y+i) = (j−i)(y−x) after dehomogenising.

*Proof.* **Case 1: D divides none of A, B, C.** The relation is then among products of x+i and y+j in ℚ[x, y]. By Lemma E2 of ErdosWoodsFiveShifts.md, all three terms lie in ℚ[y] or all lie in ℚ[x], which is (i). We rechecked that proof; it is correct.

**Case 2: D divides exactly one term**, say C (coprimality excludes more than one). We use restriction to lines. If a line L divides none of A, B, C, restriction to L preserves the relation. Binary forms factor uniquely, so restricted terms that are proportional have the same factorisation.

*Step 2a: z and D lie in the same term.* Suppose z | A. Restrict to z = 0. Then X_i ↦ x, Y_i ↦ x + D, and D ↦ D, while A ↦ 0. So β B|_{z=0} = −γ C|_{z=0}. Here C| has the factor D and B| does not, because B is coprime to C and contains neither D nor z. The forms x, x + D, D are pairwise non-proportional, so this is impossible. Similarly z ∤ B. Hence z, if it occurs, divides C.

*Step 2b: restriction to D = 0.* Here C ↦ 0, and z ∤ AB, so α A| = −β B|. On D = 0 both X_i and Y_i restrict to x + i z. Write A = ∏ X_i^{a_i} Y_i^{a'_i} and B = ∏ X_i^{b_i} Y_i^{b'_i}. Unique factorisation gives a_i + a'_i = b_i + b'_i for every i. Coprimality says A and B share no form. If a_i > 0, then b_i = 0, so b'_i ≥ a_i > 0, which forces a'_i = 0 and b'_i = a_i. Arguing symmetrically, there are disjoint sets I_A, I_B ⊆ I and exponents e_i ≥ 1 with
 A = ∏_{i∈I_A} X_i^{e_i} ∏_{j∈I_B} Y_j^{e_j}, B = ∏_{i∈I_A} Y_i^{e_i} ∏_{j∈I_B} X_j^{e_j},
and C = D^d z^w ∏_{k∉I_A∪I_B} X_k^{c_k} Y_k^{c'_k} with d ≥ 1. A has degree n ≥ 1, so I_A ∪ I_B ≠ ∅. Since A and B can be exchanged, assume I_A ≠ ∅.

*Step 2c: restriction to X_i = 0 for i ∈ I_A* (that is, x = −iz). Then A ↦ 0 and B| ∝ C|. Under this substitution X_k ↦ (k − i)z and Y_k ↦ D + (k − i)z. So
 B| = D^{e_i} · ∏_{i'∈I_A∖{i}} (D + (i'−i)z)^{e_{i'}} · ∏_{j∈I_B} ((j−i)z)^{e_j},
 C| = D^d z^w · ∏_k ((k−i)z)^{c_k} (D + (k−i)z)^{c'_k}.
Compare the factors D + tz with t ≠ 0. In B| they have t ∈ {i' − i : i' ∈ I_A∖{i}}, and in C| they have t ∈ {k − i : c'_k > 0}, with k ∉ I_A. These sets are disjoint, so both are empty. Hence I_A = {i}, every c'_k = 0, and d = e_i =: e.

*Step 2d: restriction to Y_i = 0* (that is, x = −D − iz). Then B ↦ 0. Here X_k ↦ −D + (k−i)z, and A| = (−D)^e ∏_{j∈I_B}((j−i)z)^{e_j}. The factors −D + (k−i)z with c_k > 0 have k ≠ i, so they cannot occur. Hence every c_k = 0, and C = D^e z^w.

*Step 2e.* If I_B = ∅, then A = X_i^e, B = Y_i^e and C = D^e z^w. Comparing degrees gives w = 0. The forms U = X_i and V = Y_i are independent and D = V − U, so αU^e + βV^e + γ(V − U)^e = 0 holds as an identity of binary forms in U, V. For e ≥ 2 the coefficient of U^{e−1}V is γ(−1)^{e−1}e ≠ 0, while the left side has no such monomial. So e = 1, which is (ii).

If I_B ≠ ∅, restrict to X_j = 0 for j ∈ I_B. As in Step 2c, this gives I_B = {j} and e_j = d = e. Comparing degrees gives 2e = e + w, so w = e. Put U = X_iY_j and V = X_jY_i. Then U − V = (i − j)Dz, and the relation reads αU^e + βV^e + γ'(U − V)^e = 0. The forms U and V are quadrics that are not proportional: at z = 1, D = 0 the ratio U/V is 1, but U ≠ V. Two homogeneous forms of equal degree that satisfy a nontrivial homogeneous relation must be proportional, since the relation factors into linear factors U − λV. So U and V are algebraically independent, and the same coefficient comparison gives e = 1. This is (iii). ∎

*Remark (what "non-polynomial combinations" add).* After dividing by gcds, the trivial and cross identities become the relations among the reduced quantities α_i, β_i, g_i:
 α_i + D/g_i = β_i and β_iα_j − β_jα_i = (j−i)·D/(g_ig_j).
Any three-term relation among monomials in a_i, b_i, D that holds identically is a polynomial identity after clearing denominators. Theorem 1 therefore covers every combination of this kind. The remaining relations among these quantities are the four-term S-unit equations, for example b_0a_1 + b_3a_2 = b_1a_0 + b_2a_3, which is D = D. These are out of reach of a three-term inequality.

---

### 2. The barrier, with the exact threshold

**Theorem 2.** Let λ ≥ 1 and K ≥ 1, and assume abc_{λ,K}: c ≤ K·rad(abc)^λ for all coprime triples. Consider the "identity method": apply abc_{λ,K} to the triple of every identity of Theorem 1, after dividing out the gcd of its values, and multiply any finite family of the resulting inequalities with nonnegative weights.

(a) For I = {0,1,2,3}: if λ < 5/2, this proves Erdős–Woods with k = 4 for all pairs outside an explicit finite range. If λ > 5/2, it proves nothing, in the sense of (c).
(b) For I = {0,1,2}, the same holds with threshold 2 in place of 5/2.
(c) "Proves nothing" means this. Write every quantity as a power of y and keep only exponents (constants are absorbed as y → ∞). There is an exponent assignment that satisfies every inequality the method can produce, together with Facts 0 and 0'. In this assignment P = y^π with π < 1, so no contradiction with P ≤ y − x < y can be derived.

*Proof.* **The "if" directions use one variable.** For (a), put weight 1/2 on each of y(y+2)+1 = (y+1)^2, (y+1)(y+3)+1 = (y+2)^2 and y+3 = (y+3). This gives y^{5/2} ≪ P^λ (Corollary C1 of ErdosWoodsFiveShifts.md). With P < y (Fact 0), it bounds y when λ < 5/2. For (b), y(y+2)+1 = (y+1)^2 gives y^2 ≪ P^λ.

**The converse for (a).** Let λ > 5/2. Put ρ* = (1/6, 1/4, 1/4, 1/6). This vector is feasible for the packing LP of ErdosWoodsFiveShifts.md: every identity t on {0,1,2,3} with support T and degree d_t satisfies d_t ≤ 3·Σ_{i∈T} ρ*_i. There are fifteen such identities, listed completely in that note (by Mason–Stothers). By hand:
- the six pairs need 1 ≤ 3·(ρ*_i + ρ*_j), and the smallest right side is 3·(1/3) = 1;
- the degree-2 identities on {0,1,2} and on {1,2,3} need 2 ≤ 3·(2/3);
- y(y+3)+2 = (y+1)(y+2) needs 2 ≤ 3·(5/6);
- the degree-1 identities on three positions need 1 ≤ 3·Σ.

Fix ε > 0 with (5/2)(1+ε) < λ. The model assignment is:
- x ≈ y/2, so x has exponent 1 and D = y − x has exponent 1;
- R_i has exponent ρ_i = (3/λ)(1+ε)ρ*_i, so π = Σρ_i = (5/2)(1+ε)/λ < 1;
- at each prime p | R_i: v_p(D) = 1, and one of v_p(a_i), v_p(b_i) equals 1 while the other is at least 2. So g_i = R_i, and rad(α_iβ_i) = R_i;
- D = P·m, where m is squarefree, coprime to P, and of exponent 1 − π.

This assignment satisfies Facts 0 and 0'. We check each identity of Theorem 1 by its reduced triple, comparing exponents: (size) ≤ λ·(radical).
- One-variable identity in y with support T: the inequality d_t ≤ λΣ_T ρ_i = 3(1+ε)Σ_T ρ*_i holds, by LP feasibility.
- One-variable identity in x: it has the same radicals and the same degree, since x has exponent 1, so it also holds.
- Trivial identity at i: the reduced triple is (α_i, D/g_i, β_i). Its radical is R_i·rad(D/R_i) = P·m, which has exponent 1. The largest term β_i has exponent 1 − ρ_i ≤ λ.
- Cross identity at (i, j): the reduced triple is β_iα_j, β_jα_i, (j−i)D/(g_ig_j). Its radical is R_iR_j·(P/(R_iR_j))·m = P·m, again of exponent 1. The largest term has exponent at most 2 − ρ_i − ρ_j ≤ λ.

Every inequality holds individually, so every weighted product holds. This proves (c) for (a), and in particular for (J), where λ = 3.

**The converse for (b).** Let λ > 2. Take ρ_i = (2/(3λ))(1+ε) for i = 0, 1, 2, so π = (2/λ)(1+ε) < 1. The one-variable identities on {0,1,2} are of three kinds:
- pairs (degree 1): they need 1 ≤ λ(ρ_i + ρ_j) = (4/3)(1+ε), which holds;
- the degree-1 triple: it holds;
- the two degree-2 identities: they need 2 ≤ λπ = 2(1+ε), which holds.
The trivial and cross identities hold as before, with radical exponent 1 and size exponent at most 2. ∎

*Remark (λ = 5/2 exactly).* The packing gives P ≥ c·y. This does not contradict P < y, and the model with ε = 0 has π = 1. So the threshold is strict.


**What blocks k = 4.** By Theorem 1, every three-term identity containing y − x has degree ≤ 2, so its reduced triple has height at most about y^2. Its radical contains every prime of P that is not divided out. The primes p ≥ 5 dividing the shifts absent from the identity always survive. In the model configuration all of P·m survives, so the radical is about y and the inequality is never violated at exponent ≥ 2. The x-shifts carry the same primes as the y-shifts. Putting x+i and y+i in different terms of one triple forces the common factor gcd(x+i, y+i) to be divided out, and Theorem 1 says that the only identities doing this are the trivial and cross ones. So the one-variable packing of exponent 5/2 is the whole content of the method. Any proof of k = 4 from (J) must therefore use one of the following:
(1) four-term (or longer) S-unit relations such as b_0a_1 + b_3a_2 = b_1a_0 + b_2a_3, all of whose terms have radical inside P and size about xy. An n-term abc with exponent below 4 would suffice, since the four terms have height y^2 and radical P < y. No such statement follows from (J);
(2) an upper bound for P better than P ≤ y − x;
(3) an argument that is not an abc inequality, for example a counting or Størmer-type argument, combined with the structure in Theorem 3.

*Remarks on the other routes considered.*
- Baker's method (linear forms in logarithms) bounds the ratios r_i = (y+i)/(x+i), which are S-units extremely close to each other: |r_i − r_j| = |j−i|D/(a_ia_j). But the lower bound is exponential in the number of primes of P, and in a hypothetical solution that number can be as large as about log y/log log y, so the bound is empty.
- For a fixed prime set, finiteness is already immediate: x and x+1 are S-units, and (J) gives x+1 < P^3 (or, unconditionally and effectively, Størmer and Lehmer).
- Ju's S-full form (Theorem 1 of ErdosWoodsFromExplicitABC.md: S-free parts that are k-full with Σ1/k < 1/3) does not apply. The model configuration of Theorem 2 has, at every prime, one of a_i, b_i divisible exactly once. So no choice of S makes the S-free parts of the terms of a three-term identity uniformly k-full with k ≥ 4, without S already containing almost all of P.

---

### 3. Structure of hypothetical counterexamples under (J)

**Theorem 3.** Assume (J). Let 1 ≤ x < y with rad(x+i) = rad(y+i) for i = 0, 1, 2, 3. Put P = rad(y(y+1)(y+2)(y+3)), D = y − x and m = D/P. Then:
 (a) 648·P^6 > y^5, so P > y^{5/6}/3 and D > y^{5/6}/3;
 (b) m is an integer and 1 ≤ m < 3·y^{1/6}. Equivalently y < (3D)^{6/5}, so for each D only y < (3D)^{6/5} is possible;
 (c) ∏_{i=0}^{3} gcd(x+i, y+i)/rad(y+i) ≤ 12m < 36·y^{1/6};
 (d) ∏_{i=0}^{3} (y+i)/rad(y+i) > y^3/6. The four numbers y, …, y+3 are jointly very far from squarefree.

For three shifts (rad(x+i) = rad(y+i), i = 0, 1, 2, with P = rad(y(y+1)(y+2))): P^3 > y^2, so 1 ≤ m < y^{1/3}, y < D^{3/2}, and ∏_{i=0}^{2} gcd(x+i,y+i)/rad(y+i) ≤ 2m.

*Proof.* (a) We use three triples.
- y(y+2) + 1 = (y+1)^2. This is coprime, so (J) gives (y+1)^2 < P_{012}^3, where P_S = rad(∏_{i∈S}(y+i)).
- Likewise (y+2)^2 < P_{123}^3.
- y + 3 = (y+3). If 3 | y, the reduced triple (y/3, 1, (y+3)/3) gives y+3 < 3P_{03}^3. If 3 ∤ y, then rad(3y(y+3)) = 3P_{03} gives y+3 < 27P_{03}^3.

Multiply the three inequalities, and let Π = P_{012}P_{123}P_{03}.
- Each position lies in exactly two of {0,1,2}, {1,2,3}, {0,3}. So every prime p ≥ 5 dividing P occurs in Π exactly twice.
- The prime 2 occurs three times, because y and y+3 have opposite parity.
- The prime 3 occurs three times if 3 | y and twice otherwise.

Hence y^5 < (y+1)^2(y+2)^2(y+3) < max(3·(6P^2)^3, 27·(2P^2)^3) = 648 P^6. Since 648^{1/6} < 2.95 < 3, we get P > y^{5/6}/3, and Fact 0 gives D ≥ P.
(b) P | D by Fact 0, and m = D/P < y/P < 3y^{1/6}. The inequality y < (3D)^{6/5} is (a) with P ≤ D.
(c) Each g_i divides D, so lcm(g_0, …, g_3) ≤ D. For any integers, lcm(g_0,…,g_3) ≥ ∏g_i / ∏_{i<j} gcd(g_i, g_j). Prime by prime, if the valuations are v_1 ≥ … ≥ v_4, then Σ_{i<j} min(v_i, v_j) ≥ v_2 + v_3 + v_4. By Fact 0'(c), the product of the six pairwise gcds divides 1·1·1·2·2·3 = 12. So ∏g_i ≤ 12D. Also ∏R_i ≥ P, since every prime of P divides some R_i. Hence ∏(g_i/R_i) ≤ 12D/P = 12m.
(d) ∏R_i ≤ 6P: a prime p ≥ 5 divides one R_i, 2 divides exactly two, and 3 divides at most two. So ∏(y+i)/R_i ≥ y^4/(6P) > y^3/6.

The three-shift statement is the same argument with the single triple y(y+2)+1 = (y+1)^2 and the pair gcd bound gcd(g_0, g_2) | 2. ∎

*Comment.* Theorem 3(b, c) says a counterexample must have y − x almost equal to rad(y(y+1)(y+2)(y+3)): a factor below 3y^{1/6} is all that is left. At almost every prime of P, one of x+i, y+i is divisible by it exactly once. The model configuration of Theorem 2 meets all of these constraints. That is why they do not, on their own, give a contradiction.

---

### 4. What is known for k = 2 and k = 3 (sources)

Notation: (m, n, k) with m < n and rad(m+i) = rad(n+i) for 0 ≤ i < k.

- **Origin.** Erdős asked about k = 2 in "Quelques problèmes de la théorie des nombres", Enseign. Math. 6 (1963), Problème 60, and later in Amer. Math. Monthly 87 (1980), 391–392. Woods (PhD thesis, Manchester, 1981) conjectured that some k makes rad(n), …, rad(n+k−1) determine n. This is equivalent to a definability question of J. Robinson, as noted by Shorey–Tijdeman, §7.
- **k = 2.** There are infinitely many pairs: (2^h − 2, 2^h(2^h − 2)) for h ≥ 2. Shorey–Tijdeman (§§7, 9) also list (2^h − 1, (2^h − 1)^2), which is the same family shifted by one. The only other known pair is (75, 1215), with rad 15 and then rad 38, found by A. Makowski, Enseign. Math. 14 (1968), 193. No further pair is known (Lebowitz-Lockard 2025, introduction).
- **k = 3.** Open. No pair is known (the repository's search, ErdosWoodsFromExplicitABC.md, found none with n ≤ 3·10^6).
  - Under the abc conjecture there are only finitely many pairs. This is due to M. Langevin, C. R. Acad. Sci. Paris Sér. I 317 (1993), 441–444, and, for every k ≥ 3 in the arithmetic-progression generality, to Balasubramanian–Langevin–Shorey–Waldschmidt, Monatsh. Math. 121 (1996), 295–307, Proposition 1.
  - Under Baker's explicit abc conjecture there are no pairs at all. This is T. N. Shorey and R. Tijdeman, "Arithmetic properties of blocks of consecutive integers" (2016; arXiv 1612.05438), Theorem 9.1. The proof is exactly the two lines (n+1)^2 − n(n+2) = 1 with c < rad^{7/4} (Laishram–Shorey).
  - **Correction:** this is Proposition F of ErdosWoodsFiveShifts.md, which said it did not find the statement in its sources. Priority is Shorey–Tijdeman's. Proposition F should be credited to them, and its "What is new" line withdrawn.
  - Guy (Unsolved Problems in Number Theory, 3rd ed., §B19) mentions that k = 3 may hold with finitely many exceptions.
- **Unconditional results for general k.** Balasubramanian–Shorey–Waldschmidt, Acta Math. Hungar. 54 (1989), 225–236, prove log k ≪ (log m log log m)^{1/2} and log(n − m) ≫ k(log k)^2/log log k for k ≥ 3, as quoted in Shorey–Tijdeman §7. N. Lebowitz-Lockard, "On pairs of consecutive sequences with the same radicals" (arXiv 2507.09899, 2025), uses Stewart–Yu to improve this to a bound polynomial in log n. His abstract and theorem state k ≪ (log n)^{3/2}/(log log n)^{9/2}, but the last line of his proof gives (log n)^3/(log log n)^{9/2}; we flag the discrepancy and rely on neither. He also proves that the number of pairs with n ≤ X and a given k is at most X^{1/k}·exp((C_k + o(1)) log X/log log X).
- **This repository, under (J).** Erdős–Woods holds with k = 7 (ErdosWoodsFromExplicitABC.md) and k = 5 (ErdosWoodsFiveShifts.md, Theorem B). k = 4 and k = 3 remain open (Theorem 2 here).

## What is new relative to the sources

- Theorem 1: the classification of three-term identities among x+i, y+i, y−x and constants, for arbitrary shift sets. ErdosWoodsFiveShifts.md had only the D-free case (Lemma E2) and noted the cross identity as an example.
- Theorem 2: the exact thresholds λ < 5/2 (k = 4) and λ < 2 (k = 3) for the full two-variable identity method, with all gcds accounted for. This closes open question 1 of ErdosWoodsFiveShifts.md for every argument of this shape.
- Theorem 3: the rigidity y − x = P·m with m < 3y^{1/6}, the gcd-excess bound 12m, and y < (3(y−x))^{6/5} under (J). This structure was not in our notes or in the cited literature.
- Item 4: the priority correction for Proposition F (Shorey–Tijdeman 2016, Theorem 9.1), the precise k = 2, 3 status, and the flagged discrepancy in Lebowitz-Lockard 2025.

## Enumeration-only data

xy_identity.cpp (C++, g++ -O2 -std=c++17, under 2 seconds) lists every pairwise-coprime three-term identity among products of the ten forms X_0..X_3, Y_0..Y_3, D, z. It works by evaluation at random points modulo 2^61 − 1, with every hit re-verified at a second independent point set. The search covers degree n ≤ 8, which is complete, because Mason–Stothers on a generic line gives n ≤ (number of forms) − 2 = 8. Output (xy_identity_out.txt):
- degree 1: 24 identities, 4 of them two-variable (Y_i − X_i = D);
- degree 2: 16 identities, 6 of them two-variable (the cross identities, one per pair i < j);
- degrees 3 to 8: none.

This agrees exactly with Theorem 1 for I = {0,1,2,3}. The one-variable counts (10 per variable in degree 1, 5 in degree 2, none in degree 3) agree with the list in ErdosWoodsFiveShifts.md.

## Open questions

1. Does (J) imply Erdős–Woods with k = 4? By Theorem 2, a proof must leave three-term identities. The most concrete candidate is an n-term abc inequality with exponent < 4 for four-term S-unit sums. Is the four-term relation b_0a_1 + b_3a_2 = b_1a_0 + b_2a_3 (all four terms of radical dividing P, height about xy, no vanishing subsum, overall gcd supported on {2, 3}) contradicted by any established result?
2. Can Theorem 3(b) (m < 3y^{1/6}) be combined with Størmer–Lehmer's Pell-equation description of S-smooth consecutive pairs, or with the counting method of Lebowitz-Lockard, to show that the number of k = 4 pairs with y ≤ X is X^{o(1)} under (J)?
3. Under (J), is there any m (in Theorem 3) for which the pair conditions are impossible for a structural reason? For example, is m = 1 (y − x squarefree and equal to P) impossible?
4. For k = 3, what is the least exponent λ_3 such that abc_{λ,1} with λ < λ_3 gives no exceptions? The identity method gives 2. Theorem 2 shows that it cannot be improved without a new kind of input.
