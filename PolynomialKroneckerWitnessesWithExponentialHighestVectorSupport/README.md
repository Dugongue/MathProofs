# Polynomial Kronecker witnesses with exponential highest-vector support

Status: informal, for review. Crossover of V. Nwabuisi, hexagon:2612.02414v2, with D. Ganz, hexagon:2612.02507 (repository folder KroneckerTilings). Open: Q1 (polynomial root selection), Q2 (#P-hardness on the density-one family itself).

Sources: V. Nwabuisi, "All character-table row sums and almost all Kronecker coefficients are in #P", hexagon:2612.02414v2 (cited below as [N]); D. Ganz, "Relabeling three-way tables and counting Kronecker coefficients", hexagon:2612.02507 (cited as [G]; repository folder KroneckerTilings).

## Headline

For every triple of rectangles whose sides are all at most n^{51/100}, the Kronecker coefficient is positive and is counted by polynomial-size witnesses ([N], Theorem 1.2 and Corollary 5.10). In the same range, every nonzero highest vector in the binary table basis has at least 2^{(n/3)(1−n^{−0.47})} nonzero coordinates and meets 2^{n/3−O(n^{0.51} log n)} orbits under level permutations. This settles the comparison "counted witnesses are polynomial, highest-vector supports are exponential in the degree" on an infinite family inside Nwabuisi's window, not just on squares. Two further results: (i) the admissible root sets of the [G] tilings are exactly the information sets of the highest-weight code, so the minimum size of a set of tables that blocks all roots equals the minimum support of a highest vector; (ii) there is a polynomial-time family of triples of density 1 − exp(−Ω(n^{1/6})) on which every Kronecker coefficient is positive and lies in #P, yet exact counting is #P-complete.

## New results

| # | Statement | Status |
|---|---|---|
| 1 | Energy gap. Every triple in either geometric window of [N] Thm 1.2 has binary energy excess at least c·n^{13/9}. The exterior window, which contains [N]'s family A_n^3, has excess at least (3/2 − o(1))·n^{1.49}. Every hardness instance and every boundary regime of [G] (excess ≤ 2, Thm 5.3 at any excess t, the deficit family (5.1), the first-row queries of Thm 10.1) has excess O(n^{1/3}) or a first row ≥ n − O(n^{1/3}). So for large n they lie outside both windows. | PROVED |
| 2 | Positive density-one #P-completeness. There is a polynomial-time decidable family F_n ⊂ P_n^3 with 1 − \|F_n\|/p(n)^3 ≤ exp(−Ω(n^{1/6})). For large n every Kronecker coefficient on F_n is positive, and g·1_F is in #P and #P-complete under polynomial-time Turing reductions (unary). | PROVED (the threshold n₀ from [N] is ineffective, so the #P machine is not explicit) |
| 2′ | Variant: a polynomial-time family F′_n of the same density on which g·1_{F′} is #P-complete and its positivity is NP-complete. | PROVED (same caveat) |
| 3 | Support inequality for arbitrary binary weights in a box of unequal sides b₁, b₂, b₃: log₂\|supp v\| ≥ (1/6)·max{n(1−ρ), 2n(1−ρ) − Σ_a b_a SS_a/B} − (1/6)·Σ_a A_a/b_a. This generalises [G] Cor. 14.6, which needs equal sides, and also strengthens its leading term. | PROVED |
| 4 | Rectangle separation (headline). | PROVED |
| 5 | Roots are information sets. A set of g tables of content x is an admissible projection-root set at x iff it is an information set of the highest-weight code V_x. A set Z of tables can be avoided by such roots iff Z contains the support of no nonzero highest vector. On window rectangles, any Z with \|Z\| < 2^{(n/3)(1−n^{−0.47})} can be avoided at every shape at once. | PROVED |
| Q1 | A polynomial-time root-selection rule on a density-one Cartesian family. | OPEN (reformulated in §5 as finding an explicit information set) |
| Q2 | Is g·1_{A_n^3} itself #P-hard? | OPEN |
| Q3 | Exponential support bound for a density-one family of triples. | OPEN (an obstruction is identified in §4) |

### Conventions

Partitions are in unary and n is the size. For a Kronecker triple (λ, μ, ν), the binary weight is w = (λ, μ, ν^t), with G(w) = g(λ, μ, ν) ([G] §4.1). Levels are numbered from zero. A binary table is a set of n distinct cells in the box [b₁]×[b₂]×[b₃], where b₁ = ℓ(λ), b₂ = ℓ(μ) and b₃ = ℓ(ν^t) = ν₁. Its margins are the level sizes. The energy is E(w) = Σ_i i(λ_i + μ_i + (ν^t)_i), and E₀(w) is the sum of the n smallest coordinate sums x+y+z of cells of the box. The excess is E(w) − E₀(w).

For a partition κ, put e(κ) = Σ_i iκ_i = Σ_j C(κ′_j, 2). So E(w) = e(λ) + e(μ) + e(ν^t), where e(ν^t) = Σ_j C(ν_j, 2).

From [N]: l = n^{51/100}. El(κ) is the number of boxes of κ outside [l]², and L_κ = max(κ₁, ℓ(κ)). The exterior window is El(λ), El(μ), El(ν) ≤ c n^{2/3}. The product window is L_λ L_μ L_ν ≤ c₀ n^{5/3}. Both windows are invariant under conjugating any of the three partitions.

---

### Theorem 1 (energy gap)

**Statement.** Let (λ, μ, ν) ⊢ n, and let w be its binary weight.

(a) If El(λ), El(μ), El(ν) ≤ c n^{2/3} for a constant c, then E(w) − E₀(w) ≥ (3/2) n^{149/100} (1 − o(1)).

(b) If L_λ L_μ L_ν ≤ c₀ n^{5/3} with c₀ ≤ 1/2, then E(w) − E₀(w) ≥ (3/2) c₀^{−1/3} n^{13/9} − 3n^{4/3} − 3n/2.

**Corollary.** For all large n the following hold.
- No triple of excess at most n^{4/3} lies in either window, whichever partition is conjugated in the binary convention.
- In particular, the windows miss the whole polynomial regime of [G] Thm 4.1 (excess ≤ 2), including the #P-complete exact-excess-two layer of [G] Thm 5.3.
- They also miss the instances of [G] Thm 5.3 at any excess t. There n ≥ C(L+2, 3) with L = 2r + 2t + 4, so t ≤ (6n)^{1/3}/2.
- They miss the family (5.1) of [G] Prop. 5.2 whenever its excess is O(n^{4/3}).
- They miss every triple with a part, or a conjugate part, at least n/2. This covers the first-row regimes of [G] §§7–13 and the queries of [G] Thm 10.1, where k = O(n^{1/3}). For these, El ≥ n/2 − l and the side product is at least n²/2.

So Nwabuisi's positivity windows never meet the energy regime where [G] proves hardness. The hardness of exact counting inside the windows is not decided by either paper (see Q2).

**Proof.** Bounds on e:
- For any κ, the C(x, 2) terms are convex. If κ has at most h columns, then e(κ) = Σ_j C(κ′_j, 2) ≥ h·C(n/h, 2) = n(n/h − 1)/2.
- Likewise e(κ^t) = Σ_j C(κ_j, 2) ≥ n(n/h − 1)/2 if κ has at most h rows.
- More generally, if the first l columns of κ hold s boxes, then e(κ) ≥ s(s/l − 1)/2.

(a) The boxes of λ in columns ≥ l lie outside [l]², so the first l columns hold s ≥ n − El(λ) ≥ n − c n^{2/3} boxes. Hence e(λ) ≥ (n²/(2l))(1 − o(1)), and the same holds for e(μ). Rows ≥ l of ν also lie outside [l]², so e(ν^t) = Σ_j C(ν_j, 2) ≥ (n²/(2l))(1 − o(1)). Thus E(w) ≥ (3/2) n^{1.49}(1 − o(1)).

For E₀, note λ₁ ≤ l + El(λ) ≤ 2l, so ℓ(λ) ≥ n/(2l) = n^{0.49}/2. Similarly ℓ(μ) ≥ n^{0.49}/2, and ν₁ ≥ n/ℓ(ν) ≥ n^{0.49}/2. For large n the box therefore contains the cube [⌈n^{1/3}⌉]³. That cube has at least n cells, each of cost at most 3n^{1/3}, so E₀(w) ≤ 3n^{4/3} = o(n^{1.49}).

(b) Every partition of n has longest side at least √n. So each L ≤ c₀ n^{5/3}/n = c₀ n^{2/3}, and in particular λ has at most L_λ columns and ν has at most L_ν rows. Then

E(w) ≥ (n²/2)(1/L_λ + 1/L_μ + 1/L_ν) − 3n/2 ≥ (3n²/2)(L_λ L_μ L_ν)^{−1/3} − 3n/2 ≥ (3/2) c₀^{−1/3} n^{13/9} − 3n/2,

using the AM–GM inequality. The box sides satisfy ℓ(λ) ≥ n/L_λ ≥ n^{1/3}/c₀ ≥ 2n^{1/3}, and likewise for μ and ν₁. So the cube argument again gives E₀(w) ≤ 3n^{4/3}.

Corollary: every listed regime has excess O(n^{1/3}) or O(n^{4/3}), so it is excluded by (a) and (b). For a part ≥ n/2: El ≥ n/2 − l > c n^{2/3}, and the side product is at least (n/2)·√n·√n. ∎

### Theorem 2 (a positive density-one family with #P-complete counting)

**Definitions.**
- A_n = A_{n,3}(a) is the polynomial-time family of [N] (51), as in [N] Thm 1.1(ii).
- Q_n is the set of triples of the form [G] (10.1)–(10.2) with block height C = 2. The parameters are:
  - positive integer lists u, v of common total M ≥ 1, and π ⊢ M with l = ℓ(π);
  - w = M + l, D ≥ w + 1, k = M + D, κ = (D − l, π₁+1, …, π_l+1);
  - t ≥ 0 appended (0,0) pairs, and the pair list (u_i, 0)…(0, v_j)…(0,0)^t of length s;
  - b_j = (s − j + 1)(2k + M), μ^{(j)} = (b_j + p_j, b_j), ν^{(j)} = (b_j + q_j, b_j), and λ = (n − k, κ);
  - finally, the constraint t ≥ D.
- F_n = A_n³ ∪ Q_n.

**Statement.**
(i) Membership in F_n is decidable in time polynomial in n.
(ii) 1 − |F_n|/p(n)³ ≤ 3 exp(−Ω(n^{1/6})).
(iii) For all sufficiently large n, g > 0 on F_n.
(iv) g·1_F ∈ #P.
(v) g·1_F is #P-complete under deterministic polynomial-time Turing reductions.

Positivity on F_n is thus eventually trivial, yet exact counting stays #P-complete. "Density one", "all positive" and "in #P" together carry no information about the difficulty of exact evaluation.

**Proof.**

(i) Membership in A_n is polynomial-time ([N] §5.2). For Q_n, every parameter can be read off directly:
- Check that ℓ(μ) = ℓ(ν) = 2s, and set b_j = μ_{2j} = ν_{2j}, p_j = μ_{2j−1} − b_j and q_j = ν_{2j−1} − b_j.
- Check that the pairs (p_j, q_j) form a run with p_j > 0 = q_j, then a run with p_j = 0 < q_j, then t pairs (0,0). This determines u, v and t.
- Set k = n − λ₁ and κ = (λ₂, λ₃, …), and read off l = ℓ(κ) − 1, π_i = κ_{i+1} − 1 ≥ 1, D = κ₁ + l and M = |π|.
- Verify Σu = Σv = M, D ≥ M + l + 1, k = M + D, b_j = (s−j+1)(2k+M) and t ≥ D.

All of this is linear in the unary input.

(ii) F_n ⊇ A_n³, and [N] Thm 1.1(ii) gives 1 − |A_n|/p(n) ≤ exp(−Ω(n^{1/6})). Apply a union bound over the three coordinates.

(iii) On A_n³ this is [N] Thm 1.1(ii) for n ≥ n₀. On Q_n, [G] Prop. 10.2 writes g = F_D(t) = Σ_z c_z C(t, z) with c_z ≥ 0 and c_D > 0, so g ≥ c_D C(t, D) > 0 for t ≥ D.

(iv) The verifier takes x = (λ, μ, ν) and a witness and proceeds as follows:
- If x ∈ Q_n, run the verifier of [G] Thm 9.1 with C = 2. Q_n lies in its class: [G] §10.2 checks condition (8.2) at every block boundary of the general construction, and the blocks have height 2.
- Otherwise, if x ∈ A_n³ and n ≥ n₀, run the single rule of [N] Thm 1.1(ii) (tableau form: [N] Thm A(iii)).
- Otherwise, if x ∈ A_n³ and n < n₀, accept exactly the integers 1, …, g(x). There are finitely many such x, so the values can be hard-wired.
- Otherwise reject.

The priority order ensures each x is handled by exactly one branch. The existence of n₀ is all that is used, so membership is ineffective: [N] §8.3 does not compute the threshold.

(v) The reduction of [G] Thm 10.1 with C = 2 queries only the values F_D(t) with D ∈ [w+1, 2w+M+1] and t ∈ [D, 2D], for lists u, v that are positive by [G] §10.4. Every such query lies in Q_n. An oracle for g·1_F therefore answers all of them correctly, and [G] Thm 10.1 together with Panova's unary #P-completeness for binary contingency tables gives hardness. ∎

**Corollary 2′.** Let X_n be the set of triples whose binary weight has E(w) ≤ E₀(w) + 2, and put F′_n = A_n³ ∪ X_n. Then g·1_{F′} ∈ #P: use [G] Thm 4.1 on X_n and [N] on the rest. It is #P-complete, and its positivity is NP-complete. Both hardness claims come from [G] Thm 5.3 with k = 1, a parsimonious and positivity-preserving construction at exact excess two. By Theorem 1, X_n ∩ A_n³ = ∅ for large n, so the union is disjoint. ∎

### Lemma 3 (support inequality in an unequal box)

**Setup.** Fix a binary weight with margins w¹, w², w³ of lengths b₁, b₂, b₃. Put B = b₁b₂b₃ and ρ = n/B. For each axis a define:
- SS_a = Σ_i (w^a_i − n/b_a)²;
- A_a = Σ_{i<j} |w^a_i − w^a_j|.

**Statement.** Let v be any nonzero highest vector in the binary (exterior-power) model over a field of characteristic 0. Then

log₂ |supp v| ≥ max_a (C_a − A_a)/(2b_a) ≥ (1/6)·[ max{ n(1−ρ), 2n(1−ρ) − Σ_a b_a SS_a / B } − Σ_a A_a / b_a ].

Here C_a = Σ over a-lines of L(b_a − L), for any table T in supp v, where L is the number of occupied sites on the line.

**Proof.**

*Variance step.* Let f = 1_T on the box with uniform probability, and let f = Σ_{S ⊆ {1,2,3}} f_S be its ANOVA decomposition. Here f_S depends only on the coordinates in S and averages to zero over each of them. Write P_a for averaging over coordinate a. Then (I − P_a)f = Σ_{S∋a} f_S, so

Σ_a ‖(I−P_a)f‖² = Σ_S |S| ‖f_S‖².

This is at least Var f = ρ(1−ρ), and also at least 2Var f − Σ_a ‖f_{{a}}‖². Computing each term:
- ‖(I−P_a)f‖² = B^{−1} Σ_lines L(1 − L/b_a) = C_a/(B b_a).
- f_{{a}}(x) = w^a_{x_a} b_a/B − ρ, so ‖f_{{a}}‖² = b_a SS_a/B².

Multiplying by B gives Σ_a C_a/b_a ≥ max{n(1−ρ), 2n(1−ρ) − Σ_a b_a SS_a/B}.

*Pair step.* On axis a, let S_i be the slice at level i, with |S_i| = w^a_i. Then Σ_{i<j} |S_i Δ S_j| = C_a: a line with L occupied sites contributes L(b_a − L) pairs with exactly one site occupied. The later-only lines of the pair (i < j) number |S_j \ S_i| = (|S_iΔS_j| + w_j − w_i)/2 ≥ (|S_iΔS_j| − |w_i − w_j|)/2.

A uniformly random set of ⌊b_a/2⌋ disjoint pairs contains each unordered pair with probability ⌊b_a/2⌋/C(b_a, 2). So some matching on axis a has D_a ≥ ⌊b_a/2⌋(C_a − A_a)/(b_a(b_a−1)) ≥ (C_a − A_a)/(2b_a), using ⌊b/2⌋/(b−1) ≥ 1/2 for b ≥ 2. The case b_a = 1 is trivial, since then C_a = A_a = 0.

*Conclusion.* By [G] Lemmas 14.1 and 14.4 (the argument of [G] Thm 14.5, valid for any disjoint pairs on one axis), |supp v| ≥ 2^{D_a}. Take the best axis and average over the three. ∎

For equal sides m, the first branch reproduces the leading term of [G] Cor. 14.6 up to the floor. The second branch is new: it uses the vanishing of one-coordinate components weighted by the margin variance.

### Theorem 4 (rectangle separation)

**Statement.** For i = 1, 2, 3 let λ⁽ⁱ⁾ = (a_i^{b_i}) ⊢ n be rectangles with all a_i, b_i ≤ n^{51/100}. Equivalently, all sides lie in [n^{0.49}, n^{0.51}].

(i) For all sufficiently large n, g = g(λ⁽¹⁾, λ⁽²⁾, λ⁽³⁾) > 0.

(ii) For all sufficiently large n, g equals the number of standard Young tableaux of the least-dimensional of the three shapes that pass a polynomial-time test. Each witness has O(n log n) bits.

(iii) For every n, every nonzero highest vector of the binary weight (λ⁽¹⁾, λ⁽²⁾, (λ⁽³⁾)^t) satisfies |supp v| ≥ 2^{(n/3)(1 − n^{−0.47})}. Its support meets at least 2^{n/3 − O(n^{0.51} log n)} orbits of S_{b₁} × S_{b₂} × S_{a₃} acting by independent level permutations. The same bound holds in the other binary conventions obtained by conjugating λ⁽¹⁾ or λ⁽²⁾ instead.

**Proof.**

(i), (ii) El(a^b) = 0 when a, b ≤ l, so the triple lies in the exterior window. The trivial-to-trivial entry of N_λ N_μ N_ν is g. Apply [N] Thm 1.2 for positivity and [N] Cor. 5.10 for the tableau form of the witnesses.

(iii) Every margin is constant, so SS_a = A_a = 0. The box has sides b₁, b₂, a₃ ≥ n^{0.49}, so ρ ≤ n^{−0.47}. Lemma 3, second branch, gives log₂|supp v| ≥ (1/6)·2n(1−ρ) = (n/3)(1−ρ).

For the orbit bound, an orbit has at most b₁! b₂! a₃! ≤ ((n^{0.51})!)³ = 2^{O(n^{0.51} log n)} elements. ∎

**Remarks.**
1. Squares are the case a_i = b_i = m. There [G] Thm 14.5 gives 2^{2m⌊m/2⌋/3} ≈ 2^{n/3}, which agrees in rate.
2. The bound 2^{n/3} is far below g itself. Inside the window, g = exp(Θ(n log n)) by [N] (55) and the dimension bound of [N] §5.
3. The separation is between two kinds of object. Counted witnesses (tableaux) have O(n log n) bits. A vector certificate in the table basis needs 2^{Ω(n)} coordinates, even after quotienting by all level symmetries.

**Why the method stops short of density one (Q3).** If some table T in supp v has nested slices on axis a (S₀ ⊇ S₁ ⊇ …), every later-only count on that axis is zero. A pyramid, meaning a downset in ℕ³ in the sense of Ikenmeyer–Mulmuley–Walter, is nested on all three axes. So for any weight that admits a pyramid lying in some highest support, the method gives nothing. For uniform random triples the terms A_a/b_a are of order n log n ≫ n, and Lemma 3 is vacuous. Typical margins need a different argument.

### Theorem 5 (roots are information sets; blocking duality)

**Setup.** Fix a decreasing content triple x, in either the multiset or the binary model of [G] §3. Let 𝒯_x be the set of tables of content x, and let V_x ⊆ ℂ^{𝒯_x} be the highest weight space of weight x. This is the joint kernel of all raising operators, of dimension g_x.

Call S ⊆ 𝒯_x, with |S| = g_x, *admissible* if the orthogonal projections of the monomials e_T (T ∈ S) onto the isotypic summand of shape x form a basis of V_x. This is the condition under which [G] Thm 3.1 builds a tiling. Roots at different shape triples are chosen independently there ([G] §3.3 and Prop. 3.3).

**Statement.**
(a) S is admissible iff the coordinate restriction V_x → ℂ^S is bijective, i.e. iff S is an information set of the code V_x.
(b) For Z ⊆ 𝒯_x, some admissible S is disjoint from Z iff no nonzero v ∈ V_x has supp v ⊆ Z. Consequently the minimum size of a root-blocking set equals the minimum support d_x of a nonzero highest vector.
(c) In the compatible tilings of [G] §3.4, the roots at x form the lexicographically first information set.
(d) For the rectangle triples of Theorem 4 and any sets Z_x with |Z_x| < 2^{(n/3)(1−n^{−0.47})}, there is a tiling, in the binary version, whose roots at each such x avoid Z_x.

**Proof.**

(a) Monomials (or wedge monomials) are pairwise orthogonal with positive norms, and the isotypic summands are mutually orthogonal ([G] §3.4). At weight x, the summand of shape x meets the weight space exactly in V_x, so the projection π maps weight-x vectors into V_x. For v ∈ V_x we have ⟨v, π e_T⟩ = ⟨v, e_T⟩ = ‖e_T‖² v̄_T. The projections π e_T (T ∈ S) span V_x iff no nonzero v ∈ V_x is orthogonal to all of them, iff no nonzero v ∈ V_x vanishes on S. Since |S| = dim V_x, this is bijectivity of the restriction.

(b) If supp v ⊆ Z with v ≠ 0, then v vanishes on every S disjoint from Z, so no such S is admissible. Conversely, if no such v exists, the restriction V_x → ℂ^{𝒯_x \ Z} is injective and has rank g_x. Choose g_x columns giving a nonsingular minor; by (a) they form an admissible set.

(c) This restates [G] §3.4: the roots are the first nonzero monomials of highest polynomials, and row reduction picks the lexicographically first pivots. In the language of (a), that is the greedy basis of the column matroid.

(d) By Theorem 4(iii), d_x ≥ 2^{(n/3)(1−n^{−0.47})}. Apply (b) at each x. The choices at distinct shape triples are independent in [G] Thm 3.1, so they combine into one tiling. ∎

**Consequence for root selection (Q1).** A polynomial-time root-selection rule on a family of contents is the same thing as a polynomial-time membership test for some information set of each code V_x. Nwabuisi's witnesses would give one if they came with a polynomial-time injection into 𝒯_x whose image is an information set. Theorem 5(b) shows such an image is never blocked by fewer than d_x prescribed tables. No such injection is known.

## What is new relative to the sources

- **Theorem 1.** [N] defines the windows and [G] defines energy and the low-energy hardness. Neither compares the two. We prove a quantitative gap between them: n^{13/9} in the windows against O(n^{1/3}) for the hardness instances.
- **Theorem 2 / 2′.** [N] proves #P membership and positivity on A_n³. [G] proves #P-completeness on thin families (Thms 5.3, 10.1). We combine them into a single density-one family that is positive, in #P and #P-complete, and observe that the [G] Thm 10.1 queries form a polynomial-time recognisable family on which g is always positive.
- **Lemma 3.** [G] Cor. 14.6 requires a cube box and uses only the "counted once" bound. We allow unequal sides and add the variance-corrected branch, which gives rate n/3 on all rectangles.
- **Theorem 4.** [G] proves the 2^{n/3}-type lower bound only for squares. [N] notes that squares lie in its window. We extend the separation to every rectangle triple in the exterior window, with orbit counts.
- **Theorem 5.** [G] gives existence (Thm 3.1), Hall's criterion (Prop. 3.5) and an elimination procedure (Prop. 3.3). We identify the projection-admissible root sets exactly with information sets, and prove the duality between blocking sets and minimum highest-vector support.

## Errors or gaps found in the sources

- No mathematical errors were found in the parts examined: [N] §§1, 5.1–5.4 and Cor. 5.10; [G] §§3, 4.1, 5, 10 and 14.
- **[N].** The threshold "for all sufficiently large n" is ineffective ([N] §8.3). The #P membership in [N] Thm 1.1(ii), and hence in Theorem 2 here, is therefore existential: the verifier is explicit, but the finite table of exceptions below n₀ is not. [N] states this.
- **[N].** The citation of [G] in [N] says our lower bound is on "square margins". By Theorem 4 it holds on all window rectangles. This is an understatement, not an error.
- **[G].** Cor. 14.6 is stated for a common side m. Applying it to margins of different lengths by zero-padding adds the SS and A penalties of the padded zeros and weakens the bound substantially. Lemma 3 removes this loss.

## Enumeration-only data

C++ (`g++ -O2 -std=c++17`) exact computation over 𝔽_p, p = 10⁹+7, of the binary highest weight space for small weights. The dimension matched the known Kronecker coefficient in every case, and the support stayed above the Lemma 3 bound.

| binary margins (λ, μ, ν^t) | tables | dim = g | support | Lemma 3 bound |
|---|---|---|---|---|
| (2,2),(2,2),(2,2) | 8 | 1 | 6 | ≥ 2^{⌈2/3⌉} = 2 (Thm 14.5: 4) |
| (3,3),(3,3),(2,2,2) | 32 | 0 | — | g((3,3)³) = 0 |
| (2,2,2)³ | 900 | 0 | — | — |
| (4,4),(4,4),(2,2,2,2) | 148 | 1 | 140 | ≥ 4 |
| (3,3),(2,2,2),(2,2,2) | 180 | 1 | 162 | ≥ 4 |
| (2⁴),(2⁴),(4,4) | 8676 | 1 | 7092 | ≥ 2^{⌈n(1−ρ)/3⌉} = 4 |

At these small sizes the bounds are far from tight. The data only confirm that the equations and sign conventions used match [G] §14.

## Open questions

1. **(Q1)** Find a polynomial-time membership rule for an information set of V_x on a density-one Cartesian family of contents. This would be a polynomial root-selection rule. A route via [N] would map accepted tableaux injectively to tables whose projections are independent.
2. **(Q2)** Is g·1_{A_n³} #P-hard? Every known hardness instance has excess O(n^{1/3}) or a first row of length n − O(n^{1/3}), outside the windows by Theorem 1. The square coefficients g((m^m)³) are the natural test case.
3. **(Q3)** Is |supp v| ≥ 2^{Ω(n)}, or even 2^{n^{Ω(1)}}, for every nonzero binary highest vector at almost all triples? The nested-slice obstruction of §4 must be ruled out first: does a typical triple admit a pyramid lying in some highest support?
4. Is the rate 1/3 in Theorem 4 optimal for rectangles, and what is the minimum support in the multiset model? There [G] Thm 14.3 gives only exp(Θ(√n log n)).
