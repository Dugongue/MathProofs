# Rank of Diophantine encodings of threshold circuits: an artefact of the encoding

## 0. Question and answer

A proposed route to circuit lower bounds runs as follows. Encode a TC⁰ circuit C, parsimoniously, as an integer polynomial system in a box, so that the number of solutions in the box equals the number of accepted inputs. Estimate that number by the Hardy–Littlewood circle method. Control the error by a rank dichotomy: where the system has high rank (Schmidt strength, Birch's singular-locus codimension, analytic rank over F_p), the main term should be accurate; where it has low rank, recurse on fewer effective variables.

This note asks what the rank of such an encoding actually is, and whether it carries information about the circuit. The answer is no. Rank is a property of the chosen encoding and not of the circuit, and both extremes are reached for every circuit at polynomial cost.

- **Theorem 1 (natural encoding: minimal rank, independent of depth).** In the gate-by-gate encoding, every equation has a top-degree form of rank at most 2 (strength at most 1). Hence Schmidt's h-invariant of the system is at most 1, Birch's singular locus has codimension at most 2, and after homogenisation these become at most 2 and at most 4. These bounds do not depend on the depth or the size. Birch's condition fails for every number of equations.
- **Theorem 2 (encoding freedom).** Every Boolean circuit with s gates and integer threshold weights of absolute value at most W has polynomial-time computable parsimonious encodings of each of the following kinds, with N = O(s log(sW)) unknowns and coefficients of poly(s, log W, log B) bits:
  - (a) a system of *linear* equations over the box [0, B)^N, for any B ≥ 2;
  - (b) a system of quadratic equations of strength 1 over the box [−B, B]^N, for any B ≥ 1 (Theorem 1);
  - (c) a *single* quadratic equation over the box [−B, B]^N whose top-degree form is a nonsingular quadratic form in all N unknowns, with any prescribed signature. Its strength over C is ⌈N/2⌉, its Birch singular locus is {0}, and its analytic rank over F_p is N for every prime p outside a set of poly(s, log W, log B) primes;
  - (d) for each k ≥ 3, a single degree-k equation over [−B, B]^N whose top-degree form is diagonal, Σ c_v v^k with all c_v ≠ 0, hence nonsingular.
- **Corollary 3 (the high-rank branch is #P-complete).** For each fixed B ≥ 1 and each fixed degree k ≥ 2, counting the zeros in [−B, B]^N of integer polynomials whose top-degree form is nonsingular is #P-complete under parsimonious reductions. So is the additive ±2^n/10 approximation of that count, in the sense that it is as hard as CAPP for general polynomial-size circuits. No criterion that looks only at the top-degree form can make the main term accurate at fixed height without approximately counting general circuits.
- **Proposition 4 (local densities of the high-rank encoding are featureless).** For the encoding (c), at every odd prime p not dividing its determinant, the local density is σ_p = 1 + O(p^{1−N/2}). It depends on the circuit only through two invariants of the quadratic polynomial (the discriminant class and the value at the centre).
- **Proposition 5 (low-rank recursion on the natural encoding is exhaustive search).** If the recursion splits each form of strength 1 into the values of its two linear factors, then on the natural encoding it fixes every input bit, so it visits 2^n cells.
- **Seed check.** "Every gadget has strength ≤ 2 and strength is subadditive, so the system has bounded strength per equation and Birch fails" is true but for a simpler reason (one equation of strength 1 suffices; subadditivity plays no role). "The system has bounded strength" is false for the generic member of the linear system, which has rank N. "Random combinations raise strength only up to the number of equations" is true, but the number of equations is at least N (one Booleanity equation per unknown), so this is no obstruction: Theorem 2(c) reaches it.

The sequel to this note, [BooleanSphereCircleMethodOvershoot](../BooleanSphereCircleMethodOvershoot/), shows that high rank fails to make the main term accurate even at coefficient height 1 and with no circuit at all.

## 1. Definitions

All polynomials have integer coefficients. For a polynomial F, F^top denotes its homogeneous part of top degree.

- **Strength** (Schmidt's h-invariant; Ananyan–Hochster call it strength). For a form f of degree k ≥ 2 over a field K, str_K(f) is the least r such that f = Σ_{i=1}^r g_i h_i with g_i, h_i forms over K of positive degree. For a system of forms of the same degree, h(f_1, …, f_R) is the minimum of str over nonzero K-linear combinations.
- **Birch's singular locus.** For forms f_1, …, f_R of the same degree in N variables, V* = {x ∈ C^N : the Jacobian matrix (∂f_i/∂x_j)(x) has rank < R}.
- **Analytic rank.** For a quadratic polynomial E over F_p (p odd) with quadratic part given by the symmetric matrix A, the bias is |E_{v ∈ F_p^N} e_p(E(v))|. If A has rank r, the bias of the quadratic part is p^{−r/2} (Gauss sums), and the analytic rank, −2 log_p(bias of the quadratic part), equals r.
- **Parsimonious encoding.** For a circuit C on n inputs, a system F_1, …, F_R ∈ Z[v_1, …, v_N] and a box 𝔅 ⊂ Z^N form a parsimonious encoding if there is a polynomial-time bijection, with polynomial-time inverse, between {v ∈ 𝔅 : F_1(v) = … = F_R(v) = 0} and C^{−1}(1).

Two standard facts are used.

- **(Q) Quadratic forms.** Over C a quadratic form of rank r has strength ⌈r/2⌉; over any field of characteristic ≠ 2 its strength is at least r/2, because a product of two linear forms has rank at most 2.
- **(S) Strength bounds singular codimension.** If f = Σ_{i=1}^r g_i h_i then the singular locus of f contains {g_1 = h_1 = … = g_r = h_r = 0}, of codimension at most 2r. So codim Sing(f) ≤ 2 str(f). For a single form, V* = Sing(f).

**KNOWN, cited.** Birch (1962): if N − dim V* > R(R+1)(k−1)2^{k−1}, then the number of zeros of f_1, …, f_R in a box of side B is 𝔖𝔍B^{N−Rk} + O(B^{N−Rk−δ}) as B → ∞. Schmidt (1985) gives the same with h large in place of N − dim V*. Later work (Browning–Heath-Brown for differing degrees, Rydin Myerson for systems of quadrics and cubics with linear dependence on R) improves the constants but keeps the shape: a lower bound on a rank invariant of the top-degree forms, uniform in nothing else except the fixed polynomial, as B → ∞.

## 2. Gadgets

The unknowns are the input bits x_1, …, x_n, one output unknown y_g for each gate g, and slack bits for threshold gates. Each unknown v has the **Booleanity equation**

 β_v := v² − v = 0.

Over Z, v² − v = v(v − 1) = 0 iff v ∈ {0, 1}, whatever the box.

- **AND:** y − ab = 0. **OR:** y − a − b + ab = 0. **NOT:** y − 1 + a = 0 (or substitute y = 1 − a).
- **Threshold.** THR_{w,θ}(a_1, …, a_m) = 1 iff L := Σ w_i a_i − θ ≥ 0, with integer weights, |L| ≤ W on Boolean inputs. MAJ is the case w_i = 1, θ = ⌈m/2⌉. Take b = ⌈log₂(W + 1)⌉ slack bits u_0, …, u_{b−1}, put u = Σ_j 2^j u_j, and impose

 G := L + 1 + u − 2yu − y = 0.

- **Output:** y_out − 1 = 0. Wiring is identification of unknowns: the inputs of a gate are the unknowns of earlier gates or input bits. Fan-out costs nothing.

**Lemma 2.1 (parsimony of the threshold gadget).** For Boolean a, the Boolean solutions (y, u_0, …, u_{b−1}) of G = 0 are exactly one: y = THR(a), and u = L if y = 1, u = −1 − L if y = 0.

*Proof.* If y = 1, G = L − u, so u = L, possible with u ∈ [0, 2^b) iff L ≥ 0. If y = 0, G = L + 1 + u, so u = −1 − L, possible iff L ≤ −1. Since |L| ≤ W < 2^b, in each case exactly one value of y admits a u, and u has a unique binary expansion. ∎

**Remark (square-sum comparison is not parsimonious).** Writing L ≥ 0 as L = c_1² + c_2² + c_3² + c_4² (Lagrange) has r_4(L) witnesses, which is 8 times the sum of the divisors of L not divisible by 4 when L ≥ 1. The count then depends on L, so this gadget is excluded.

**Proposition 2.2 (natural encoding).** The system consisting of all gate equations, all Booleanity equations and the output equation, over any box containing {0, 1}^N, is a parsimonious encoding of C. The witness is (x, the gate values, the slack bits).

*Proof.* Booleanity forces every unknown into {0, 1}. Gates are processed in topological order; each gate equation determines the gate value and its slack bits uniquely (Lemma 2.1 for threshold gates, directly for the others). The output equation selects accepted inputs. ∎

**Top-degree forms.**

| equation | top form | rank | strength | homogenised rank |
|---|---|---|---|---|
| v² − v | v² | 1 | 1 | 2 (v² − v v_0) |
| AND, OR | ∓ab | 2 | 1 | ≤ 4 |
| NOT, output | linear | — | — | — |
| THR | −2y·(Σ 2^j u_j) | 2 | 1 | ≤ 4 |

The homogenised threshold equation is −2yu + v_0(L + u − y) + v_0². Its matrix lies in the span of the outer products built from the four vectors e_y, Σ 2^j e_{u_j}, e_{v_0} and the coefficient vector of L, so its rank is at most 4.

## 3. Theorem 1: composition does not raise rank

**Theorem 1.** Let C be any Boolean circuit of AND, OR, NOT and threshold gates, of any depth d and size s. In its natural encoding, after the linear equations are eliminated by integral substitution:
1. every equation is quadratic with top-degree form of rank ≤ 2, so of strength ≤ 1 over every field;
2. Schmidt's h-invariant of the system is ≤ 1;
3. Birch's singular locus V* of the system of top-degree forms has codimension ≤ 2, and Birch's condition N − dim V* > R(R+1)2 fails for every R ≥ 1;
4. after homogenisation, the h-invariant is ≤ 2 and codim V* ≤ 4;
5. over F_p, every equation has analytic rank ≤ 2, so the system's analytic rank (minimum over nonzero combinations) is ≤ 2;
6. on the other hand, the generic member Σ μ_i F_i^top of the linear system has rank N.

*Proof.* Elimination. NOT equations and the output equation are linear with a coefficient ±1 on the eliminated unknown. The output threshold equation becomes linear after y_out = 1, namely L − Σ 2^j u_j = 0; it has coefficient −1 on u_0, so u_0 can be eliminated integrally. Substituting linear forms for unknowns cannot raise the rank of a quadratic form, so every remaining top form has rank ≤ 2 (the table in §2). By (Q) the strength is ≤ 1, which gives 1 and 2. For 3, V* contains {x : ∇F_1^top(x) = 0}, the kernel of the matrix of F_1^top, of codimension rank(F_1^top) ≤ 2, while Birch needs more than R(R+1)(k−1)2^{k−1} = 2R(R+1) ≥ 4. Item 4 is the same argument with the homogenised ranks of the table. Item 5 is the definition of analytic rank with rank ≤ 2. For 6, the determinant of Σ_v μ_v e_v e_vᵀ + Σ_g μ_g A_g, as a polynomial in the μ's, contains the monomial ∏_v μ_v with coefficient 1 (one Booleanity equation per unknown), so it is not identically zero. ∎

So no rank invariant of the natural encoding grows with depth. The invariants that the circle method uses (minima over the system) equal their smallest possible nonzero values. The invariant that is large (the generic combination) is large for every circuit, including depth 1.

**Substitution instead of auxiliary unknowns.** If gates are composed by substitution, the circuit becomes one multilinear polynomial P_C, and #C^{−1}(1) = Σ_{x ∈ {0,1}^n} P_C(x). On the Boolean cube, P_C can be replaced by P_C + Σ_i q_i(x)(x_i² − x_i) for arbitrary polynomials q_i without changing any value. So the top-degree form of a polynomial counted on the cube is completely arbitrary. Rank on the cube is meaningful only after fixing a normal form, such as the multilinear one, and for the multilinear normal form of a function of full degree the top-degree form is a single monomial c·x_1⋯x_n, of strength 1.

## 4. Theorem 2: encoding freedom

**Theorem 2.** Let C have s gates and threshold weights of absolute value at most W. Then C has parsimonious encodings (a)–(d) of §0, computable in polynomial time.

*Proof of (a): linear equations over [0, B)^N, B ≥ 2.* Every unknown is in N.
- Booleanity: v + s_v = 1 forces v, s_v ∈ {0, 1}, with s_v = 1 − v determined.
- AND, y = a ∧ b: a − y = s_1, b − y = s_2, y − a − b + 1 = s_3, with Boolean slacks s_1, s_2, s_3 (each with its own Booleanity equation). On each of the four Boolean inputs exactly one y makes all three slacks Boolean, and the slacks are then determined.
- OR and NOT similarly.
- Threshold, y = [L ≥ 0]: L + (W + 1)(1 − y) = σ and (W + 1)y − 1 − L = σ', with σ and σ' given by their binary digits (Boolean, linear). If y = [L ≥ 0], both are in [0, 2W + 2) and are determined; if y ≠ [L ≥ 0], one of them is negative.

The count is unchanged because every slack is determined by the inputs.

*Proof of (b).* Theorem 1.

*Proof of (c).* Start from the natural encoding of Proposition 2.2 over 𝔅 = [−B, B]^N. List its quadratic equations as F_1, …, F_{R_g} (gate equations) followed by F_{R_g+1}, …, F_{R_g+N} (Booleanity equations, one for each unknown v, written β_v). Let H be the maximum of |F_i(v)| over i and v ∈ 𝔅; it is at most (B² + B) + 2^{b+1}(2B² + B) + W B + |θ| + B + 1 = poly(B, W). Let S be the sum of the absolute values of all entries of the symmetric matrices of F_1^top, …, F_{R_g}^top. Fix

 β ≥ max(2H + 1, S + 1), and signs ε_1, …, ε_{R_g+N} ∈ {±1},

and put

 E := Σ_{i=1}^{R_g+N} ε_i β^{i−1} F_i.

*Parsimony.* On 𝔅 each digit ε_i F_i(v) lies in [−H, H] with 2H < β. A balanced base-β expansion with digits of absolute value < β/2 is unique, so E(v) = 0 iff every F_i(v) = 0. The zero set of E in 𝔅 equals that of the system, with the same witnesses.

*Size.* E has coefficients of (R_g + N) log₂ β + O(1) = poly(s, log W, log B) bits.

*Top-degree form.* Let A be the symmetric matrix of E^top, so A = A_gate + D, where D = diag(ε_{R_g+j(v)} β^{R_g+j(v)−1}) comes from the Booleanity equations and A_gate = Σ_{g ≤ R_g} ε_g β^{g−1} A_g. Every row of A_gate has absolute row sum at most β^{R_g−1} S < β^{R_g}, which is at most |D_vv|. So A is strictly diagonally dominant, hence nonsingular (Lévy–Desplanques). The same holds for D + tA_gate for every t ∈ [0, 1], so no eigenvalue crosses 0 along the path and the inertia of A equals that of D. The signature is therefore the sign pattern (ε_{R_g+1}, …, ε_{R_g+N}), which is arbitrary.

*Invariants.* By (Q), str_C(E^top) = ⌈N/2⌉. Sing(E^top) = ker A = {0}, so Birch's condition for one quadratic form, N > 2, holds as soon as N ≥ 3. Over F_p with p odd and p ∤ det A, A stays nonsingular, so the analytic rank is N. Since 0 < |det A| ≤ (N β^{R_g+N})^N, at most N log₂(N β^{R_g+N}) = poly primes divide det A.

*Proof of (d).* Replace each Booleanity equation by v^{k−1}(v − 1) = 0, which over Z still holds iff v ∈ {0, 1}, and redo the construction of (c) with H enlarged by B^{k−1}(B + 1). All gate equations have degree ≤ 2 < k, so E^top = Σ_v ε_v β^{R_g+j(v)−1} v^k, a diagonal form with nonzero coefficients. Its gradient (k c_v v^{k−1})_v vanishes only at 0, so Sing = {0}, and by (S) its strength over C is at least N/2. ∎

**What changed hands.** From (b) to (c), the rank went from its minimum to its maximum and the cost moved into the coefficient height: ‖E‖ ≈ β^{R_g+N}, exponential in the number of equations. Linear aggregation of this kind is classical in integer programming (Mathews 1897; Anthonisse 1970; Bradley 1971; Glover 1975). The consequence for the rank of the top-degree form is not found in the literature.

**The box.** In (c) and (d), Booleanity holds only on the box: β depends on B. This cannot be avoided for indefinite top forms: if E^top has positive and negative inertia indices both ≥ 2 and N ≥ 7, every integer zero of E lies on a line of integer zeros. See Proposition 3 of [BooleanSphereCircleMethodOvershoot](../BooleanSphereCircleMethodOvershoot/). Definite top forms can enforce Booleanity on all of Z^N, and the cheapest example, Σ(v² − v), is analysed there.

## 5. Corollary 3: the high-rank branch is as hard as everything

**Corollary 3.** Fix B ≥ 1 and k ≥ 2. Let 𝒦 be any class of integer polynomials defined only by a condition on the top-degree form that holds for every nonsingular form of degree k in N ≥ N₀ variables (for instance strength ≥ T, codim V* ≥ T, analytic rank ≥ T outside few primes, with T ≤ N/2). Then:
1. counting the zeros in [−B, B]^N of E ∈ 𝒦 is #P-complete under parsimonious polynomial-time reductions;
2. estimating that count within ±2^n/10, where n is the number of inputs of the source circuit, is at least as hard as CAPP for general polynomial-size circuits;
3. deciding whether the count is nonzero is NP-complete.

*Proof.* Membership: guess v in the box, evaluate. Hardness: Cook–Levin turns any NP relation into a circuit with AND, OR, NOT gates parsimoniously; pad it with N₀ dummy unknowns fixed to 0 by an extra gate equation if needed; apply Theorem 2(c) (k = 2) or (d) (k ≥ 3). The resulting E has nonsingular top form and the same zero count in the box as the circuit has accepted inputs. ∎

**Reading.** Step 4 of the programme says: high rank, so the main term is accurate. Corollary 3 shows that any such statement, if it is uniform in the coefficient height, approximately counts general circuits in the time it takes to evaluate the main term. It therefore cannot use any feature of TC⁰: after the polynomial-time re-encoding (c), every NP circuit lies in the high-rank branch. Any correct version must lose a factor depending on the height ‖E‖ relative to the box side B. For the Boolean box, B = O(1) while ‖E‖ = 2^{poly}, which is the opposite of the circle-method regime B → ∞ with E fixed. The companion note shows that even with ‖E‖ = 1 the main term is off by an exponential factor.

## 6. Proposition 4: the local densities of (c) are featureless

**Proposition 4.** Let E be as in Theorem 2(c) and p an odd prime with p ∤ det A. Then

 σ_p := lim_{m→∞} p^{−m(N−1)} #{v mod p^m : E(v) ≡ 0} = 1 + O(p^{1−N/2})

with an absolute implied constant for N ≥ 4. The leading correction depends only on the Legendre symbol of (−1)^{⌊N/2⌋} det A and on whether p divides E(c), where c is the centre of the quadric.

*Proof.* Since 2A is invertible mod p, complete the square: E(v) = Q(v − c) − m₀ over Z_p, with Q(w) = wᵀAw, and c and m₀ are p-adic. The count of zeros mod p of a nonsingular quadratic form in N variables taking the value m₀ is p^{N−1} + O(p^{N/2}), with the leading error given by a Gauss sum depending only on the quadratic character of the discriminant and on whether p | m₀ (classical; see e.g. Lidl–Niederreiter, Thms 6.26–6.27). Every zero mod p other than v ≡ c (when p | m₀) is nonsingular and lifts to exactly p^{(m−1)(N−1)} zeros mod p^m by Hensel. The lifts of the single singular point are v = c + pw with E(v) = p²Q(w) − m₀. They contribute nothing unless p² | m₀, and otherwise p^{−m(N−1)} · p^N · #{w mod p^{m−2} : Q(w) ≡ m₀/p² mod p^{m−2}}. This is p^{2−N} times the analogous density for Q and m₀/p², which is O(1) by the same argument applied recursively (a geometric series). So it is O(p^{2−N}). ∎

So for the high-rank encoding the singular series, outside the poly-many primes dividing 2 det A, is a product of factors 1 + O(p^{1−N/2}) that know nothing about the circuit beyond two numbers. This is the "Booleanity by box" horn of the local-density dilemma. All information about the count sits in the bad primes, the real density, and the error terms.

## 7. Proposition 5: recursion on low rank in the natural encoding

**Proposition 5.** Call a *factor split* of a system with top forms of strength 1, F_i^top = g_i h_i, the partition of the box according to the values of all linear factors g_i, h_i. For the natural encoding, the factor split is at least as fine as the partition by the input bits x_1, …, x_n. So it has 2^n nonempty cells.

*Proof.* The Booleanity equation of x_i has top form x_i², with factors g = h = x_i, and every input x ∈ {0,1}^n extends to a point of the box (pad the other unknowns arbitrarily). ∎

So the literal reading of "low rank: recurse on fewer effective variables" is brute force on the natural encoding. Savings would have to come from stopping the recursion before all factors are fixed, that is, from a regularity statement about partially split systems. That is a different and harder claim, and it is not addressed here.

## 8. What is and is not proved; weakest step

- Theorem 1, Theorem 2, Corollary 3, Proposition 5: PROVED (elementary). The aggregation step in Theorem 2(c) is KNOWN in integer programming. Its use to make the top form nonsingular, with prescribed signature, is not found in the literature.
- Proposition 4: PROVED modulo the classical count of zeros of a nonsingular quadratic form over F_p (KNOWN, cited). The weakest step is the bookkeeping of the singular-point contribution, where only an O-bound is given.
- Seed checks in §0: decided as stated.

**Not covered.** We did not prove a lower bound on the height of every high-rank parsimonious encoding. A pigeonhole bound applies to fixed linear aggregations whose value vectors contain {0, ±1}^R: distinct signed subset sums force the largest coefficient to be at least about 2^R/R. Nonlinear compressions are not covered. Nor did we analyse polynomial-regularity decompositions over F₂, where Booleanity is free; that is the setting of the PRG literature for low-degree polynomials (Viola, Bogdanov–Viola, Lovett).

## References

- B. J. Birch, Forms in many variables, Proc. Roy. Soc. A 265 (1962).
- W. M. Schmidt, The density of integer points on homogeneous varieties, Acta Math. 154 (1985).
- T. D. Browning, D. R. Heath-Brown, Forms in many variables and differing degrees, JEMS 19 (2017).
- S. L. Rydin Myerson, Quadratic forms and systems of forms in many variables, Invent. Math. 213 (2018).
- T. Ananyan, M. Hochster, Small subalgebras of polynomial rings and Stillman's conjecture, JAMS 33 (2020).
- G. B. Mathews, On the partition of numbers, Proc. London Math. Soc. 28 (1897).
- G. H. Bradley, Transformation of integer programs to knapsack problems, Discrete Math. 1 (1971).
- F. Glover, New results on equivalent integer programming formulations, Math. Programming 8 (1975).
- R. Lidl, H. Niederreiter, Finite Fields, ch. 6.
- S. A. Cook (1971), L. Levin (1973): parsimonious NP-completeness of circuit satisfiability.
