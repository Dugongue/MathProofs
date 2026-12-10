# Weak width three Boolean promise CSPs: degree, complexity classes and symmetric computation

Written proof, not independently audited.

## 0. Setting and cited inputs

A Boolean promise template is a pair T = (A, B) of finite structures on D = {0,1} with the same finite relational signature and a homomorphism A → B. PCSP(T) accepts instances X with X → A and rejects instances with X ↛ B. Pol(T) is the minion of homomorphisms A^n → B, n ≥ 1. T has *weak width three* if every relation R^B is defined by a 3-CNF on its own argument positions (no auxiliary variables). Equivalently, R^B equals its 3-hull {x : pr_J x ∈ pr_J R^B for all |J| ≤ 3}. Every Boolean relation of arity r is an r-CNF on its own coordinates, so all Boolean templates of arity ≤ 3 have weak width three.

The F₂-degree deg f of f : {0,1}^n → {0,1} is the degree of its unique multilinear representation over F₂.

**Inputs from 2612.00857 (Peng–Wu).** We use these as stated there.

- **[W1]** Theorem 1.1, positive branch. Suppose there is no constant homomorphism. For a permutation h of D with h : A → B a homomorphism (an *admissible orientation*), consider the template (A, h⁻¹B). If one of the seven operations A₃ = x∧y∧z, O₃ = x∨y∨z, M₃ = majority, P₃ = x⊕y⊕z, L = x∨(y∧z), H = x∧(y∨z), T₅ = [x₁+x₂+x₃ > x₄+x₅] preserves every symbol of (A, h⁻¹B), then BLP+AIP decides PCSP(T). Otherwise PCSP(T) is NP-complete.
- **[W2]** §2, the families. In orientation h, each passing test yields polymorphisms g of (A, h⁻¹B), and hence polymorphisms h∘g of T:
  - A₃ gives AND_n for all n.
  - O₃ gives OR_n for all n.
  - M₃ gives MAJ_{2k+1} for all k.
  - P₃ gives every odd sum x_{i₁}⊕…⊕x_{i_{2t+1}}.
  - L gives the strict threshold [|x| > n/3] for every n coprime to 3, and H gives [|x| > 2n/3] for the same n (Lemma 2.2).
  - T₅ gives T_{2k+1} = [Σ_{i≤k+1} x_i > Σ_{i>k+1} x_i] for all k (Lemma 2.3).
- **[W3]** Theorem 5.1 and the "isolation of parity" argument of §5. Suppose there is no constant homomorphism, A₃, O₃ and M₃ fail in every admissible orientation, the pair {P₃, T₅} does not pass jointly in any orientation, and P₃ passes in some orientation h. Then:
  - h is the unique admissible orientation;
  - the normalized polymorphisms h⁻¹∘f are exactly the odd F₂-linear forms;
  - L, H and T₅ fail;
  - PCSP(T) is definable in rank logic FPR({2}) but not in FPC.

  The lower bound comes from a finite-copy first-order gadget reduction from 3-XOR, the CSP of {x+y+z=0, x+y+z=1}, to PCSP(T). For a right side b with satisfying row set E_b (4 rows), the gadget is A^{E_b}. Its terminals are the three column vectors, which are distinct, and the interiors are fresh for each equation.
- **[W4]** §5, the polynomial algorithms. The constant case is a first-order test. A₃ and O₃ use Horn or dual-Horn sandwiches. M₃ uses a 2-CNF sandwich. P₃ uses the F₂-affine-hull sandwich. L and H use the local-marginal LP. T₅ uses a rational affine system plus a fixed-coordinate test.

**Other cited results.**

- **[BDHM]** Buntrock, Damm, Hertrampf, Meinel (1992): feasibility of linear systems over F₂ is ⊕L-complete under logspace reductions.
- **[Hoza]** NL = UL, proved in Hoza, ECCC TR26-323, using Reinhardt–Allender. Trivially UL ⊆ ⊕L.
- **[Gri, Sch]** Grigoriev (2001) and Schoenebeck (2008): there are c > 0 and unsatisfiable 3-XOR instances X_n with n variables, O(n) equations and distinct variables in each equation, whose degree-cn sum-of-squares relaxation is feasible.
- **[DW]** Dawar–Wang (LICS 2017): CSPs without bounded width, 3-XOR among them, have counting width Ω(n). The witnessing instances have O(n) equations.
- **[AD]** Anderson–Dawar (support theorem). For every ε > 0, a symmetric threshold circuit of size s ≤ 2^{n^{1−ε}} on n-element structures has supports of size O(log s / log n). A family with supports of size k decides a C^{O(k)}-invariant class.
- **[BKM]** For every fixed nonzero bilinear B: Z^m × Z^n → Z^p, Theorem 2.1(a) of the package FeasibleManinBilinearSystems in this repository gives a polynomial map φ ↦ S_φ from 3-CNF to B-systems such that φ is satisfiable ⟺ S_φ has an integer solution ⟺ S_φ has a solution in the box [−N_B, N_B].
- **[BG]** The Brakensiek–Guruswami graph PCSP conjecture, proved in Brakensiek–Guruswami–Kozik–Ren (Hexagon 2611.01095): PCSP(H, G) is NP-hard for every non-bipartite H → G with G loopless.

---

## 1. Bounded degree forces affine or hard

**Lemma 1.1 (periodicity).** Let f(x) = F(|x|) be a symmetric Boolean function on n inputs with deg f ≤ d. Let 2^s > d. Then F(w) = F(w + 2^s) for 0 ≤ w ≤ n − 2^s.

*Proof.* The multilinear representation is unique and f is symmetric, so the representation is symmetric: f = Σ_{j≤d} c_j e_j with c_j ∈ F₂. Here e_j(x) = C(|x|, j) mod 2. By Lucas' theorem, C(w, j) ≡ Π_t C(w_t, j_t) mod 2 over binary digits. For j < 2^s only digits below s occur, so C(w, j) mod 2 depends only on w mod 2^s. ∎

**Corollary 1.2.** Let n ≥ 1 and 0 ≤ θ < n, and let s be least with 2^s > d. If n − ⌊θ⌋ ≥ 2^s, the threshold f = [|x| > θ] on n inputs has deg f > d. Consequently deg f ≥ (n − ⌊θ⌋ − 1)/2.

*Proof.* Put w = ⌊θ⌋. Then F(w) = 0 and F(w + 2^s) = 1, because w + 2^s ≤ n and w + 1 > θ. Lemma 1.1 is contradicted. For the bound, the minimality of s gives 2^s ≤ 2d + 1 when d ≥ 1. ∎

**Lemma 1.3.** Suppose A₃, O₃, M₃, L, H or T₅ passes in some admissible orientation h. Then Pol(T) contains operations of unbounded F₂-degree.

*Proof.* Postcomposing with h (the identity or negation) does not change degree, so it suffices to bound the families of [W2].
- deg AND_n = n and deg OR_n = n.
- MAJ_{2k+1} = [|x| > k] has degree ≥ k/2 by Corollary 1.2.
- [|x| > n/3] and [|x| > 2n/3] have degree ≥ (n/3 − 1)/2 along n coprime to 3.
- Setting the k negative inputs of T_{2k+1} to 0 leaves OR_{k+1}. Restriction cannot raise degree, so deg T_{2k+1} ≥ k+1. ∎

**Theorem 1 (bounded-degree trichotomy).** Let T be a Boolean template of weak width three. Suppose some d bounds the F₂-degree of every polymorphism of T. Then exactly one of the following holds.
1. T has a constant homomorphism. PCSP(T) is then first-order definable, so it is in AC⁰ and in Datalog.
2. There is no constant homomorphism, and P₃ passes in some admissible orientation h. Then:
   - h is unique;
   - Pol(T) = {h ∘ (x_{i₁}⊕…⊕x_{i_{2t+1}})} exactly, so the minion is the minion of odd F₂-affine combinations;
   - PCSP(T) is ⊕L-complete under logspace reductions;
   - it is in FPR({2}) but not in FPC;
   - it has counting width Θ(n), and sum-of-squares degree and Sherali–Adams level Ω(n) are needed (Theorem 3).
3. Otherwise PCSP(T) is NP-complete.

*Proof.* Case 1 is in [W4]. Assume there is no constant homomorphism. By Lemma 1.3, A₃, O₃, M₃, L, H and T₅ fail in every admissible orientation. If P₃ also fails everywhere, all seven tests fail, and [W1] gives NP-completeness (case 3). If P₃ passes in h, the hypotheses of [W3] hold, because T₅ fails everywhere and so {P₃, T₅} never passes jointly. [W3] gives uniqueness of h and the exact minion. The converse inclusion holds because odd sums of rows lie in the affine hull. [W3] also gives the logic statement. ⊕L-completeness is Theorem 2(b), and the width statements are Theorem 3. ∎

*Remarks.*
- 2612.01069 proves the degree ≤ 4 dichotomy for *all* Boolean templates and leaves degree 5 open. Theorem 1 settles every fixed degree d inside the weak-width-three class. It also identifies the only tractable non-constant bounded-degree minion there, namely odd affine combinations, which have degree 1.
- Contrapositive: a tractable, non-constant, non-affine weak-width-three template always has polymorphisms of unbounded F₂-degree.

---

## 2. Complexity classes of the positive rows

**Theorem 2.** Let T have weak width three.
- (a) **Upper bounds**, each with the test passing in some admissible orientation:

  | Condition | Upper bound |
  |---|---|
  | constant homomorphism | AC⁰ |
  | M₃ | NL = UL ⊆ ⊕L |
  | P₃ | ⊕L |
  | T₅ | NC² |
  | A₃, O₃, L, H | P |

- (b) **The affine row.** Assume the hypotheses of [W3] (no constant homomorphism, A₃/O₃/M₃ fail, {P₃, T₅} never passes jointly, P₃ passes). Then PCSP(T) is ⊕L-complete under logspace reductions.
- (c) Every weak-width-three template in the constant, M₃ or P₃ case is in ⊕L. NL ⊆ ⊕L holds by [Hoza].

*Proof.*
- **(a), constant.** Reject exactly when some atom uses a symbol with empty strong relation. This is a first-order test [W4].
- **(a), M₃.** Use the bijunctive sandwich of [W4]. For each atom and each projected scope, impose the unary and binary projections of pr_J R^A (relabelled by h). The instance becomes 2-SAT, which is in NL. A satisfying assignment of the sandwich lies in h⁻¹B, so applying h gives a weak solution. Strong solutions satisfy the sandwich. NL = UL by [Hoza], and UL ⊆ ⊕L.
- **(a), P₃.** For each atom and projected clause scope J, impose the F₂-affine hull of pr_J R^A (in orientation h) on x_J. An empty hull gives an inconsistent equation. Strong solutions satisfy this system. Any solution z avoids each forbidden tuple, because the affine hull is a sandwich, so h∘z is a weak solution. The system is produced in logspace, and its feasibility is in ⊕L [BDHM].
- **(a), T₅.** The test in [W4] has three parts. First, decide whether the rational affine system for the fixed supporting equations has a solution. Second, find the coordinates v that are constant on its solution space V; this is the condition e_v ∈ rowspace. Third, compute their values. All three reduce to rank computations and linear solving over Q, which are in NC² (Mulmuley; Ibarra–Moran–Rosier).
- **(a), A₃, O₃, L, H.** Horn satisfiability and LP feasibility are in P [W4].
- **(b).** Membership in ⊕L is (a). For hardness, reduce F₂-linear feasibility, which is ⊕L-complete by [BDHM], to 3-XOR with three distinct variables in every equation. The reduction is in logspace and uses three gadgets.
  - *Zero variables.* Add two fresh variables Z, Z′, each forced to 0 by its own triple of equations: Z+P+Q = 0, Z+P+R = 0, Z+Q+R = 0, with P, Q, R fresh. The sum of the three equations is Z = 0. Every value of P = Q = R extends to a solution.
  - *Short equations.* Replace x = b by x+Z+Z′ = b, and x+y = b by x+y+Z = b.
  - *Long equations.* Split x₁+…+x_k = b by a chain of fresh variables: x₁+x₂+t₁ = 0, t₁+x₃+t₂ = 0, …, t_{k−3}+x_{k−1}+t_{k−2} = 0. Close the chain with t_{k−2}+x_k+Z = b.

  Then apply the first-order gadget reduction [W3] from 3-XOR to PCSP(T). First-order reductions are logspace.
- **(c).** Combine (a) with UL ⊆ ⊕L. ∎

---

## 3. The symmetric-computation gap in the affine row

Let T satisfy the hypotheses of [W3] (equivalently case 2 of Theorem 1, without the degree hypothesis). PCSP(T) is in ⊕L, and BLP+AIP decides it, because AIP alone suffices once parity is present. The question is how it behaves in symmetric models.

**Relaxations.** For an instance Y, a degree-D pseudo-expectation relative to A is a linear functional Ẽ on multilinear polynomials of degree ≤ D in Boolean variables (a_v), v ∈ Y, with three properties:
- Ẽ1 = 1;
- Ẽ[q²] ≥ 0 for deg q ≤ D/2, after multilinear reduction;
- Ẽ[q·(1 − χ_R(a_{v̄}))] = 0 for every fact R(v̄) of Y and every q with deg q + ar(R) ≤ D, where χ_R is the multilinear indicator of R^A.

*SoS degree D solves PCSP(T)* if every Y with a degree-D(|Y|) pseudo-expectation satisfies Y → B. The level-k Sherali–Adams relaxation is defined in the same way through consistent local distributions on k-sets, supported on partial homomorphisms to A.

**Theorem 3.** Under [W3]:
- (a) Neither SoS of degree o(n) nor Sherali–Adams of level o(n) solves PCSP(T).
- (b) PCSP(T) has counting width Θ(n). This uses [DW].
- (c) Every family of symmetric threshold circuits deciding PCSP(T) has size 2^{n^{1−o(1)}}. This uses [DW] and [AD].

At the same time, PCSP(T) is in ⊕L, and BLP+AIP decides it.

*Proof of (a).* Let X = X_n be the instances of [Gri, Sch], with n variables, m = O(n) equations, and a degree-cn pseudo-expectation Ẽ_X for the 3-XOR template. Let Y be the gadget instance of [W3]. For each equation e : x+y+z = b, glue a fresh copy of A^{E_b}, identifying its three column vectors with x, y, z. Then |Y| = n + 13m = O(n).

*Y ↛ B.* Suppose g : Y → B. On the gadget of e, g restricts to a 4-ary polymorphism A^{E_b} → B. By [W3] it equals h∘ℓ_e, where h is the unique admissible orientation and ℓ_e is the sum of an odd set S_e of coordinates. The coordinates are indexed by the rows r ∈ E_b. At the terminals, h⁻¹g(x, y, z) = Σ_{r∈S_e} r. This is an odd sum of solutions of an affine equation, hence a solution. So h⁻¹∘g on the variables of X satisfies X, a contradiction.

*Lifting Ẽ.* Fix an equation e. A satisfying assignment a ∈ {0,1}³ of e equals a unique row r(a) ∈ E_b. The map ext_e(a) : w ↦ w(r(a)) is evaluation at a coordinate, so it is a homomorphism from the gadget to A, and it sends column j to a_j. For each interior w, let P_w(x, y, z) be the multilinear polynomial equal to w(r(a)) on satisfying a and 0 elsewhere. For terminals put P = the variable itself. Each P_w has degree ≤ 3 and is {0,1}-valued on the cube, so P_w² ≡ P_w modulo the Boolean ideal, and substitution v ↦ P_v respects multilinear reduction. Define

  Ẽ_Y[q] := Ẽ_X[q(P)]   for deg q ≤ D_Y := ⌊cn/6⌋ − 3.

Check the three properties:
- Ẽ_Y[1] = 1.
- Ẽ_Y[q²] = Ẽ_X[q(P)²] ≥ 0, since deg q(P) ≤ 3 deg q ≤ cn/2.
- Take a fact R(w̄) of the gadget of e. The polynomial g_R := χ_R(P_{w̄}) − 1 in (x, y, z) vanishes on the satisfying assignments of e, because ext_e is a homomorphism. Hence g_R = g_R·(1 − χ_e) as functions on {0,1}³, and therefore as multilinear polynomials. So Ẽ_Y[q·g_R] = Ẽ_X[q(P)·g_R·(1−χ_e)] = 0 by the constraint of e in X. The degrees satisfy 3 deg q + 3 + 3 ≤ cn.

So Y has a degree-Ω(|Y|) pseudo-expectation relative to A, but Y ↛ B. For Sherali–Adams with k ≤ D_Y/2 and S a k-set, put μ_S(α) := Ẽ_Y[δ_α], where δ_α is the multilinear indicator of α on S.
- Nonnegativity: δ_α ≡ δ_α², so μ_S(α) = Ẽ_Y[δ_α²] ≥ 0.
- Consistency of marginals follows by linearity.
- If α violates a fact R(v̄) with scope inside S, then δ_α = δ_α(1 − χ_R), so μ_S(α) = 0.

This gives a feasible level-k Sherali–Adams solution, so level Ω(|Y|) is needed. ∎

*Proof of (b).* The upper bound n is trivial. By [DW], there are pairs X ≡_{C^k} X′ of 3-XOR instances on O(n) elements with O(n) equations, k = Ω(n), X satisfiable and X′ not. The reduction of [W3] is a first-order interpretation of fixed dimension δ (interiors are tagged tuples of the equation's variables) with finitely many copies. Such an interpretation maps C^{δk′+c}-equivalent inputs to C^{k′}-equivalent outputs, for a constant c. The images satisfy Y → A and Y′ ↛ B, and |Y|, |Y′| = O(n). A C^{k′}-invariant separator for PCSP(T) would therefore separate X from X′ once δk′ + c ≤ k. So the counting width is Ω(n). ∎

*Proof of (c).* Let a family of symmetric threshold circuits have size s(n) ≤ 2^{n^{1−ε}} for infinitely many n. By [AD] the circuits have supports of size O(log s / log n) = O(n^{1−ε}/log n) = o(n), and so they decide a C^{o(n)}-invariant class. This contradicts (b). ∎

*Remark (the same dial as box-CSP solvability).* The package SymmetryGapForBoxCSPSolvability in this repository exhibits the same split for CFI box-CSPs: polynomial time on one side and exponential cost in symmetric models on the other. Theorem 3 shows that this split is not special to CFI encodings. Inside the Boolean weak-width-three class it is forced exactly by the third row of the logic classification. That row is also the unique tractable bounded-degree minion (Theorem 1), and it is ⊕L-complete (Theorem 2). In this class the following four properties pick out the same templates:
- tractable but not in FPC;
- tractable with linear SoS degree;
- tractable and ⊕L-complete;
- tractable with exactly the affine minion.

---

## 4. The meta-problem

**Proposition 4.** The input is a weak-width-three template, with the strong relations given as tuple lists and the weak relations given as 3-CNFs (or as tuple lists). Deciding the branch of [W1] and the logic level of [W3]/2612.00857 Theorem 5.1 takes time polynomial in the input size, indeed time linear in the number of clauses times the total strong-relation size.

*Proof.*
- Constant and permutation homomorphisms are found by checking 4 maps.
- For each admissible orientation and each of the seven operations, preservation reduces, by [W1]'s projection lemma, to the projected pairs (pr_J R^A, D^J ∖ {b}) with |J| ≤ 3. There, |pr_J R^A| ≤ 8, and an operation of arity ≤ 5 is checked on ≤ 8⁵ row tuples.
- Computing pr_J R^A is linear in |R^A| for each clause.
- If the weak relations are given as tuple lists, their 3-CNF is the set of clauses forbidding the tuples outside pr_J R^B for |J| ≤ 3. Weak width three is then checked by comparing R^B with its 3-hull, which is polynomial.

The logic level depends only on which tests pass in which orientation. ∎

---

## 5. A sharper cubic polar bound (improves Lemma 2.1 of 2612.01069)

For an order-3 tensor over F₂ on F₂^n, sr is slice rank. epr is essential partition rank: the minimum slice rank of an array agreeing with T at all pairwise distinct index triples. The completion may be nonsymmetric.

**Theorem 5.** For every symmetric alternating trilinear form T over F₂, sr(T) ≤ 12·epr(T). This improves the constant 21 of 2612.01069, Lemma 2.1.

*Proof.* Let a = epr(T) and let T′ be a completion with slice rank a.

*Step 1: symmetrize.* Put S(x, y, z) = T′(x, y, z) + T′(y, z, x) + T′(z, x, y).
- Each slice term φ(x_σ)ψ(·) of T′ contributes one term to S with its linear factor in each of the three slots. So S is a sum of 3a slice terms, exactly a with the linear factor in each slot.
- On distinct triples, S(i, j, l) = T(i, j, l) + T(j, l, i) + T(l, i, j) = 3T(i, j, l) = T(i, j, l), by symmetry of T.
- On a triple with a repeated index, the three cyclic rotations exhaust its distinct rearrangements. So S is symmetric.

*Step 2: the remainder.* Put E = T + S. Then E is symmetric and vanishes on distinct triples. Let M_{ij} = E(e_i, e_i, e_j). The following identity can be checked on basis triples (i, i, j), (i, j, i), (j, i, i), (i, i, i) and distinct triples, using symmetry of E and 3 = 1 in F₂:

  E(x, y, z) = (x⊙y)ᵀMz + (y⊙z)ᵀMx + (z⊙x)ᵀMy.

Each summand has slice rank ≤ rk M: write M = Σ_{l≤ρ} p_l q_lᵀ, so that (x⊙y)ᵀp_l is bilinear in (x, y) and q_lᵀz is linear. Hence sr(E) ≤ 3 rk M.

*Step 3: rk M ≤ 3a.* For x ∈ F₂^n we have x_i² = x_i. The terms of E(x, x, z) with i ≠ j pair up as x_i x_j z_i (E_{iji} + E_{jii}) = 0, so E(x, x, z) = xᵀMz. Since T is alternating, T(x, x, z) = 0, so

  xᵀMz = S(x, x, z).

In S(x, x, z), the 2a slice terms with the linear factor in slot 1 or 2 have the form φ(x)ψ(x, z), and the a terms with the linear factor in slot 3 have the form φ(z)ψ(x, x). Let K_x be the common kernel of the first 2a forms and K_z that of the last a. The bilinear form xᵀMz vanishes on K_x × K_z, so rk M ≤ codim K_x + codim K_z ≤ 3a.

*Conclusion.* sr(T) ≤ sr(S) + sr(E) ≤ 3a + 9a = 12a. ∎

The difference from 2612.01069 is in Step 3. There, rk M ≤ 6a comes from the common annihilator of all 3a slice covectors. Here, the slot pattern of S(x, x, z) splits the covectors between the two arguments.

---

## 6. Transfers

**Proposition 6.1 (no relaxation inside Z helps Manin systems).** Fix a nonzero bilinear B and a set K of integer vectors containing the box [−N_B, N_B]^{(·)}. The promise problem with YES = "the B-system has a solution in the box" and NO = "the B-system has no solution in K" is NP-complete. This holds in particular for K = all integers, and the same proof applies to any family of sets K_N ⊇ box inside Z.

*Proof.* It is in NP: accept exactly when a box solution exists, which is correct on both promise sides because box ⊆ K. For hardness, take S_φ of [BKM]. If φ is satisfiable, S_φ has a box solution. If φ is unsatisfiable, S_φ has no integer solution, hence none in K. ∎

*Contrast.* For Boolean promise templates the relaxation chosen on the weak side is everything: by [W1] it decides between P and NP-complete. For Manin B-systems, every relaxation between the box and Z is NP-complete, uniformly in B. This is the promise analogue of the uniformity in Manin's Conjecture 7.2, which holds for every nonzero B. Whether rational solvability (K = Q^N) admits a polynomial-time promise algorithm is open (Q3).

**Proposition 6.2 (weak width two, Boolean versus graphs).** Every Boolean template of weak width ≤ 2 is in NL (= UL). Over domains of size ≥ 3, binary weak relations are already NP-hard in general: by [BG], PCSP(H, G) is NP-hard for every non-bipartite H → G with G loopless.

*Proof.* In weak width ≤ 2, every R^B is a 2-CNF, so CSP(B) is 2-SAT, which is in NL. Decide X → B: this accepts every X → A and rejects every X ↛ B. ∎

So weak width three is the first nontrivial level on the Boolean domain, while binary weak relations are already nontrivial (and governed by [BG]) on larger domains.

---

## 7. Open questions

- **Q1.** A dichotomy for weak width four with arbitrary strong relations. This would subsume the quaternary census of the same authors.
- **Q2.** Lower bounds for the remaining rows of Theorem 2. Is some Horn-row (or L/H-row) template P-complete? Is every T₅-only template hard for a class above L (for example via rank over Q)? Is every M₃-only template NL-hard?
- **Q3.** Promise Manin systems over Q: box-solvable versus not Q-solvable, for fixed B.
- **Q4.** The optimal constant in Theorem 5. Is sr(T) ≤ c·epr(T) for some c < 12, for example c = 3?
- **Q5.** A bounded-degree trichotomy in the style of Theorem 1 beyond weak width three. 2612.01069 handles degree ≤ 4 in general, and degree 5 is open there.

## Credits

- Q. Peng and P. Wu, *A dichotomy for Boolean promise constraints with weak 3-CNF relations*, Hexagon 2612.00857.
- Q. Peng and P. Wu, *Boolean promise CSPs in degrees four and five: tensor lifting and layered hardness*, Hexagon 2612.01069.
- J. Brakensiek, V. Guruswami, M. Wrochna, S. Živný (BLP+AIP).
- D. Banakh and M. Kozik (injective layered hardness).
- J. Brakensiek, V. Guruswami, M. Kozik, A. Ren (Hexagon 2611.01095).
- G. Buntrock, C. Damm, U. Hertrampf, C. Meinel.
- W. Hoza; K. Reinhardt and E. Allender.
- D. Grigoriev; G. Schoenebeck.
- A. Dawar and P. Wang.
- M. Anderson and A. Dawar.
- A. Atserias, A. Bulatov, A. Dawar.
- K. Mulmuley; O. Ibarra, S. Moran, L. Rosier.
- F. Manin (Conjecture 7.2).
