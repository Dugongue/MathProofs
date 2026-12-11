# Proofs

Label: given the 41 announced statements (Alpöge, Dec 2026; proofs not public), statements 11 and 13; the derivations are proved here.

## 0. Conventions and the statement used

K is a number field of degree d. Absolute values are normalised as in the Lean file: archimedean places w carry the multiplicity n_w ∈ {1, 2}, and finite places v carry the normalised |·|_v with |π_v|_v = Nv^{−1}, so that the product formula holds. For x ∈ K^r ∖ {0} put ‖x‖_u = max_i |x_i|_u and H_K(x) = ∏_w ‖x‖_w^{n_w} ∏_v ‖x‖_v, h(x) = (1/d) log H_K(x). This is the Lean `affineHeight`: it is the projective height. For α ∈ K put h(α) = h(1, α). S(α) is the set of finite places with |α|_v ≠ 1. For a finite set S of finite places, O_S^* = {x ∈ K^* : |x|_v = 1 for all finite v ∉ S} and Λ_S = log|D_K| + Σ_{v∈S} log Nv.

**Statement 13 (EffectiveSubspace.lean, as transcribed in Goel, Hexagon 2612.00955, Theorem 2.1, which we compared with the Lean file).** Let r ≥ 2, R, t ∈ N, forms L_1, …, L_R ∈ K^r, T a finite set of finite places, and a frame choosing at every archimedean w and every v ∈ T an index map to r linearly independent forms. If x ≠ 0 satisfies

  ∏_w ∏_i (|L_{f(w,i)}·x|_w/‖x‖_w)^{n_w} · ∏_{v∈T} ∏_i |L_{f(v,i)}·x|_v/‖x‖_v ≤ H_K(x)^{−r−1/(t+1)}

and h(x) > SB(r, R, d, t)·(1 + h(L) + log|D_K| + Σ_{v∈T} log Nv), then some y ≠ 0 has y·x = 0 and h(y) ≤ 4^r(r+1)^2(1 + h(L)). Here SB(r, R, d, t) = 2^{(16(r+R+1))^{3r+70}(d+1)^7(t+1)^6(⌊log₂((d+1)(t+1))⌋+1)^7} and h(L) = max_j h(1, L_j).

Elementary facts (each a one-line check from the definitions):

- (F1) h(x_1 : ⋯ : x_m) ≤ Σ_{j≠i_0} h(x_j/x_{i_0}), since max(1, |ρ_2|, …) ≤ ∏ max(1, |ρ_j|) at every place.
- (F2) h(x_i/x_j) ≤ h(x) for every pair of nonzero coordinates.
- (F3) h(Σ_{i∈I} ρ_i) ≤ log|I| + Σ_{i∈I} h(ρ_i).
- (F4) h(b_1x_1 : ⋯ : b_mx_m) ≤ h(x) + Σ_i h(b_i), and h(b^{−1}) = h(b).
- (F5) Σ_{v∈S(α)} log Nv ≤ 2d·h(α) (Goel, Lemma 2.2(b)).
- (F6) If y_m = −(y_1 + ⋯ + y_{m−1}), then h(y_1 : ⋯ : y_m) ≤ h(y_1 : ⋯ : y_{m−1}) + log(m − 1).

## 1. Theorem A

**Claim P(m).** For all K of degree d, all finite S, all a ∈ (K^*)^m with max h(a_i) ≤ H, and every x ∈ (O_S^*)^m with Σ a_ix_i = 0 and no vanishing proper non-empty subsum: h(x) ≤ U_m·X, where X := 1 + H + Λ_S and U_m = U_m(d) is defined by

  U_2 = 2,  U_m = max( 4dm·SB_m , 2dm^5·4^m · max_{a+b=m+1, 2≤a,b≤m−1} U_aU_b ) for m ≥ 3,

with SB_m := SB(m−1, m, d, 0).

*m = 2.* x_1/x_2 = −a_2/a_1, so h(x) = h(a_2/a_1) ≤ 2H ≤ 2X.

*m ≥ 3, assuming P(j) for 2 ≤ j < m.* Put S' = S ∪ ⋃_i S(a_i). By (F5), Λ_{S'} ≤ Λ_S + 2dmH ≤ 2dm·X. Put y_i = a_ix_i ∈ O_{S'}^*. Then Σ y_i = 0, still without vanishing proper subsum. Let r = m − 1 ≥ 2 and z = (y_1, …, y_r) ∈ K^r.

*Subspace set-up.* Forms: L_i = X_i (1 ≤ i ≤ r) and L_m = X_1 + ⋯ + X_r, so R = m and h(L) = max(h(1, e_i), h(1, 1, …, 1)) = 0. At each place u ∈ M_∞ ∪ S', let j_u be an index maximising |y_j|_u over 1 ≤ j ≤ m. If j_u = m take the coordinate forms. Otherwise take X_i for i ≠ j_u together with L_m. These are linearly independent, so this is a frame (T = S'). Since L_m(z) = −y_m, the product of the r form values at u is (∏_{i≤r}|y_i|_u)·|y_m|_u/|y_{j_u}|_u in both cases. Take the product over u with multiplicities. All y_i are S'-units, so ∏_u ∏_{i≤r}|y_i|_u = 1 and ∏_u |y_m|_u = 1 by the product formula. Also ∏_u |y_{j_u}|_u = ∏_u ‖y‖_u = H_K(y), because ‖y‖_v = 1 outside S' ∪ M_∞, and ∏_u ‖z‖_u^r = H_K(z)^r. So the left-hand side equals H_K(y)^{−1}H_K(z)^{−r} ≤ H_K(z)^{−r−1}, since H_K(y) ≥ H_K(z). This is the hypothesis of statement 13 with t = 0.

*Case A: h(z) ≤ SB_m(1 + Λ_{S'}).* By (F6) and (F4), h(x) ≤ h(z) + log m + mH ≤ SB_m(1 + 2dmX) + mX ≤ 4dm·SB_m·X.

*Case B: h(z) > SB_m(1 + Λ_{S'}).* Statement 13 gives w ≠ 0 with Σ_{i≤r} w_iy_i = 0 and h(w) ≤ β_m := 4^{m−1}m^2. Divide by a nonzero coordinate, so that h(w_i) ≤ β_m for all i (F2). Let I ⊆ supp(w) be minimal non-empty with Σ_{i∈I} w_iy_i = 0. Then 2 ≤ |I| ≤ m − 1, and this equation has no vanishing proper subsum. By P(|I|), applied with coefficients (w_i)_{i∈I}, place set S' and unknowns y_i ∈ O_{S'}^*:

  h((y_i)_{i∈I}) ≤ C_I := U_{|I|}(1 + β_m + Λ_{S'}) ≤ U_{|I|}·2dmβ_m·X.

Fix i_0 ∈ I and put ρ_i = y_i/y_{i_0}, so that h(ρ_i) ≤ C_I by (F2), and c := Σ_{i∈I} ρ_i. Since m ∉ I, the subsum Σ_{i∈I} y_i = c·y_{i_0} is proper, so c ≠ 0. By (F3), h(c) ≤ log m + mC_I. The collapsed equation

  c·y_{i_0} + Σ_{k∉I} y_k = 0

has b := m − |I| + 1 ∈ [2, m − 1] terms. It has no vanishing proper subsum. A vanishing subsum J not containing i_0 would be a proper vanishing subsum of the original equation. One containing i_0 would give (J ∖ {i_0}) ∪ I, which is proper because the whole collapsed sum is the whole original sum and J is proper. By P(b), applied with coefficients (c, 1, …, 1) of height ≤ log m + mC_I and place set S':

  h(y_{i_0} : (y_k)_{k∉I}) ≤ U_b(1 + log m + mC_I + Λ_{S'}) ≤ U_b(m + 1)C_I ≤ 2mU_bC_I =: C'.

Here we used 1 + log m + Λ_{S'} ≤ C_I. By (F1) with base i_0 and (F2), h(y) ≤ (|I| − 1)C_I + (m − |I|)C' ≤ mC'. Then by (F4), h(x) ≤ mC' + mH ≤ 2mC' ≤ 4m^2U_b·U_{|I|}·2dmβ_m·X = 2dm^5·4^m·U_{|I|}U_b·X.

Both cases give h(x) ≤ U_m X. ∎

**Size of U_m.** Put σ_m := log₂ SB_m = (32m)^{3m+67}(d+1)^7(⌊log₂(d+1)⌋+1)^7. Then log₂(4dm·SB_m) ≤ 2σ_m and log₂(2dm^5 4^m) ≤ σ_m. Let L*_m := 2σ_m, which is non-decreasing in m. By induction, log₂ U_m ≤ (2m − 3)L*_m for m ≥ 3, and log₂ U_2 = 1 ≤ L*_m. Case A gives at most L*_m. Case B gives at most L*_m + (2a − 3)L*_m + (2b − 3)L*_m = (2(a + b) − 5)L*_m = (2m − 3)L*_m (with log₂ U_2 = 1 ≤ (2·2 − 3)L*_m when a or b is 2). Hence log₂ U_m ≤ 4mσ_m ≤ (32m)^{3m+68}(d+1)^7(1 + ⌊log₂(d+1)⌋)^7. ∎

**Theorem A′.** Write a_1x_1 + ⋯ + a_mx_m − 1·x_{m+1} = 0 with x_{m+1} = 1 ∈ O_S^*. Non-degeneracy is the same notion, and h(x_i) = h(x_i : 1) ≤ h(x_1 : ⋯ : x_{m+1}) ≤ U_{m+1}(1 + H + Λ_S). ∎

## 2. Theorem B (S-unit equations over Q)

Input: nonzero integers a_1, …, a_m, an integer c, primes p_1, …, p_s, all in binary, of total length n. Unknowns: x_i = ±∏_j p_j^{e_{ij}}, e ∈ Z.

*Small solutions exist.* Take any solution and put x_0 := 1, a_0 := −c (omit index 0 if c = 0). Partition the index set into blocks such that each block sum vanishes and no block has a vanishing proper subsum. Such a partition exists: split off minimal vanishing subsums repeatedly. If c ≠ 0, the block P_0 ∋ 0 is a non-degenerate inhomogeneous equation, and Theorem A′ bounds h(x_i), i ∈ P_0, by U_{|P_0|}(1)(1 + H + Σ_j log p_j) with H = max(log|a_i|, log|c|). Every other block P is a non-degenerate homogeneous equation. Choose i_P ∈ P and replace x_i by x_i/x_{i_P} for i ∈ P. This is still a solution, because the block is homogeneous and distinct blocks share no unknowns, and by Theorem A and (F2) the new values have height ≤ U_{|P|}(1)(1 + H + Σ log p_j). U is increasing in m and 1 + H + Σ log p_j ≤ 2n, so all heights are ≤ 2U_{m+1}(1)·n. For x = ±∏p_j^{e_j} we have h(x) = max(Σ_{e_j>0} e_j log p_j, Σ_{e_j<0} |e_j| log p_j) ≥ ½ Σ_j |e_j| log p_j. So every |e_j| ≤ 2h(x)/log 2 ≤ 3h(x) ≤ 6U_{m+1}(1)n.

*Classes.* (i) Fixed m: the certificate (signs and exponents) has m·s·O(log(U_{m+1}(1)n)) = O(n log n) bits. Each x_i has bit length ≤ 2h(x_i)/log 2 + 1 = O(n). Evaluate Σ a_ix_i − c exactly in polynomial time: NP. (ii) Fixed (m, s): enumerate all (2·6Un + 1)^{ms}·2^m candidates, polynomially many: P. (iii) m, s in the input: log₂ U_{m+1}(1) ≤ (32(m+1))^{3m+71}·2^7 = 2^{O(m log m)}. The number of candidates is 2^{ms·O(log U + log n)} = 2^{2^{O(n log n)}}, and each is checked in time 2^{2^{O(n log n)}}: 2-EXPTIME. ∎

*Infinitude.* Assume s ≥ 1. The equation has infinitely many solutions iff it has a solution whose block partition contains a homogeneous block (one not containing index 0). Indeed, such a block can be multiplied by any p_1^k. Conversely, if every solution consists of the single block P_0, all solutions are non-degenerate inhomogeneous ones, finitely many by Theorem A′. Whether such a solution exists is decided by running (i)–(iii) for each partition and testing non-degeneracy of each block on the small candidates. So "infinitely many solutions?" is decidable with the same complexity. The parametrised families (blocks scaled independently by S-units) give a complete, computable description of the solution set.

## 3. Theorem C (linear descent principle)

Let a procedure perform k applications of statement 13, each with (r, R, t) ≤ (ρ, P, τ) fixed before the run, and suppose the data D_i := 1 + h(L_i) + Λ_{T_i} of step i satisfy D_i ≤ κ(1 + Y_{i−1}), where Y_{i−1} bounds all outputs before step i. Each step outputs heights ≤ max(SB·D_i, 4^ρ(ρ+1)^2 D_i) + κD_i ≤ κ'SB·D_i with SB := SB(ρ, P, d, τ). By induction, Y_k ≤ (2κκ'SB)^k(1 + Y_0). The tower height of the bound is that of SB, which is 2, whatever k is, provided k itself is at most exponential in the input. If instead t_i ≥ Y_{i−1}, then SB(·, ·, ·, t_i) ≥ 2^{Y_{i−1}^6} and each step adds one exponential, so k steps give a tower of height k. In Theorem A, k ≤ 2^m (the recursion tree has at most 2m leaves per level and depth ≤ m), t = 0 throughout, and every step feeds outputs only into h(coefficients) and Λ_{S'}. ∎

## 4. Theorem D (good approximations)

Fix d ≥ 2 and n ≥ 0 and put ε = 1/(n+1), T = rothExplicitThreshold(d, n) = 2^{2^{64}(n+1)^6(⌊log₂(d(n+1))⌋+2)^5}. T is non-decreasing in the degree, so it serves for every f of degree ≤ d. Put Y = exp(T(1 + log‖f‖₁)).

1. *No solution with y ≥ Y.* Statement 11 gives |α − x/y| > y^{−2−ε} whenever log y ≥ T(1 + log‖f‖₁).
2. *Large y are convergents of a rational proxy.* Compute β ∈ Q with |α − β| < Y^{−4}, by bisection on the isolating interval. This takes O(log Y + log‖f‖₁) = O(T(1 + log‖f‖₁)) halvings, each a polynomial evaluation. Let 4^{n+1} ≤ y < Y and |α − x/y| < y^{−2−ε} with gcd(x, y) = 1. Then y^{−ε} ≤ 1/4, so |α − x/y| < 1/(4y^2), and |β − x/y| < 1/(4y^2) + Y^{−4} < 1/(2y^2). By Legendre's theorem, x/y is a convergent of β. The convergents of β with denominator < Y are computed by the Euclidean algorithm. There are at most 2 + log_φ Y ≤ 2 + 3T(1 + log‖f‖₁) of them, because q_k ≥ φ^{k−1}.
3. *Small y.* For y < 4^{n+1}, the condition forces |αy − x| < 1, so x ∈ {⌊αy⌋, ⌈αy⌉}: at most 2·4^{n+1} candidates.
4. *Exact test.* For each candidate, decide whether |α − x/y| < y^{−2−ε}, i.e. whether γ := (α − x/y)^{2(n+1)} < y^{−2(2n+3)} =: ρ. Equality γ = ρ means that α is a common root of f and of (X − x/y)^{2(n+1)} − ρ. This is tested by a polynomial gcd over Q. Otherwise γ ≠ ρ, and a root-separation bound for the resultant (degree ≤ 2d(n+1), coefficient size polynomial in the input and in log y) gives the precision for α, polynomial in the bit lengths, at which the sign is certified.

All steps are polynomial in the bit length of f and in T, 4^{n+1} and d. For fixed (d, n) this is polynomial time. Uniformly in d, T = 2^{O_n(log^5 d)} is quasi-polynomial. The count follows from 2 and 3. ∎

*Remarks.* (a) Unconditionally only Liouville's exponent d is effective, so even the finiteness of this list was not computable for d ≥ 3. (b) With n in the input, T = 2^{poly(n)} and the procedure is exponential. (c) Using statement 12 (Ridout) instead gives the S-adic analogue with x, y S-units, which has polynomially many candidates of bounded size only for |S| fixed. The convergent trick does not apply, because S-adic approximations need not be best approximations.

## 5. Theorem E (bookkeeping of Goel's Appendix A.2)

Goel's proof of his Theorem 3.2 (opened; Appendix A.2 of Hexagon 2612.00955) uses the thresholds t_0 = ⌈2drpH/ε⌉, H_1 = (t_0 + 1)(2drH_c + 1), B_x = SB(r, r+1, d, t_0)(1 + log|D_K| + Λ_S) with Λ_S ≤ Λ_{S_0} + 2rdH_c, H_2 = ⌈d(log r + (r − 1)B_x)⌉ + 1, H_3 (the same with B_unit, linear by Theorem A), and H_4, which calls the same bound recursively for fewer terms with ε/2 and coefficient height H_c + log r + rC_max. Here C_max is a B_unit value, linear in H_c and Λ_S by Theorem A. The recursion depth is < q. Along it ε becomes ε/2^q, so t_0 ≤ 2^{q+1}drpH/ε, which depends only on the input bases and ε and never on a solution. H_c grows by an affine map per level. By Theorem C, the threshold is

  H_0 ≤ 2^{2^{O(q log q)}·(d+1)^7·(2^{q}dpH/ε)^6·polylog}·(1 + H_c + Λ_{S_0}),

which is elementary: doubly exponential in q and singly exponential in a polynomial of d and pH/ε. ∎

## 6. The map rows

- Thue and Thue–Mahler via statements 11 and 12: for F(x, y) = m of degree r ≥ 3, a solution with large |y| gives |α − x/y| ≪ |m|·c(F)/|y|^r for some real root α. Statement 11 with n = 1 (exponent 2.5 < 3 ≤ r) bounds log|y| linearly in log‖F‖ + log|m|. This recovers NP membership, already proved via statement 16 in IntegralPointsThueMahlerAndTwoUnknownComplexity. The new feature is the quasi-polynomial dependence of T on the degree.
- Effective Laurent and Pell tori: Goel's Theorem 3.4 is a recursion over partitions of the monomial set, with B_unit (Theorem A, linear) and Masser's bound for generators of the relation lattice (cited by name, not opened; it is polynomial in the heights with exponent depending on the number of generators). The recursion depth is at most the number of monomials, so Theorem C applies: elementary.
- Skolem and positivity rows: see the companion package SkolemAndSimplePositivityTowerHeightsAndHardness.
- Model checking row: see the companion package OrbitModelCheckingDataComplexityElementaryCombinedNonElementary.

## 7. Self-check

- Normalisation: the Lean left-hand side uses the multiplicities n_w at archimedean places and the normalised finite absolute values. The product-formula computation in §1 uses exactly these, and H_K(y) ≥ H_K(z) holds coordinatewise.
- The frame must be linearly independent at every archimedean place and every v ∈ T: replacing one coordinate form by the sum of all coordinates keeps independence.
- Statement 13 needs r ≥ 2, hence m ≥ 3. The case m = 2 is trivial.
- Theorem A uses no assumption on |S| beyond Λ_S. This is consistent with abc, since a linear bound in Σ log p for x + y = z is a weak abc inequality, which statement 4 gives anyway, and with the Erdős–Stewart–Tijdeman lower bounds, which concern the number of solutions and not their heights.
- Theorem D uses only the direction "no good approximation beyond Y" of statement 11. Its strict inequality matches the Lean clause.
