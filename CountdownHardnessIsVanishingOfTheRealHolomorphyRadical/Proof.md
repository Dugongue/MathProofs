# Proof: countdown hardness is the vanishing of the real holomorphy radical

## 0. The countdown systems

We use the computable family e ↦ S_e of D. Ganz, Hexagon 2612.00734 (Lemma "countdown"). Fix e. Let P_e(a, b, c_1, …, c_m) ∈ ℤ[a, b, c̄] be such that, for a, b ∈ ℕ, Succ_{T_e}(a, b) ⇔ ∃c̄ ∈ ℕ^m P_e(a, b, c̄) = 0. Here T_e is the e-th computable tree, and IF = {e : T_e has an infinite path} is Σ¹₁-complete.

The unknown sequences are:
- a phase μ;
- values V_0, …, V_{m+1}, written A = V_0, B = V_1, C_j = V_{1+j};
- registers R_0, …, R_{m+1};
- decrement bits E_0, …, E_{m+1};
- a slack S;
- for each condition pos(X), four witnesses with X = w_1² + w_2² + w_3² + w_4².

For all i the system S_e consists of the following equations:

- (cd1) μ(μ − 1) = 0, E_i(E_i − 1) = 0, pos(R_i), pos(S);
- (cd2) (1 − μ)(R_i − V_i) = 0, (1 − μ)P_e(A, B, C̄) = 0;
- (cd3) (1 − E_i)R_i = 0;
- (cd4) μ^σ(R_i^σ − R_i + E_i) = 0, μ^σ(V_i^σ − V_i) = 0;
- (cd5) (1 − μ^σ)R_i = 0, (1 − μ^σ)(A^σ − B) = 0;
- (cd6) μ^σ(Σ_i R_i − 1 − S) = 0.

Here X^σ is the shifted sequence, so at coordinate k the equation (cd4) reads μ_{k+1}(R_{i,k+1} − R_{i,k} + E_{i,k}) = 0.

**Completeness** (2612.00734): if e ∈ IF, S_e has a solution in ℤ^ℕ. It therefore has a solution in K^ℕ for every field K of characteristic 0, because the four-square witnesses are integers by Lagrange.

Notation: Σ_r K² is the set of sums of r squares and ΣK² = ⋃_r Σ_r K². For a field of characteristic ≠ 2, if −1 ∈ ΣK² then ΣK² = K, since x = ((x+1)/2)² − ((x−1)/2)². By Artin's theorem, for formally real K, ΣK² is the set of elements that are ≥ 0 in every ordering.

## 1. Three forms of Q(K)

**Lemma 1.1.** For a field K of characteristic 0, the following are equivalent:
- (Q1) K is formally real and no x ∈ K^× is infinitesimal (|x| < 1/n for all n) in every ordering of K;
- (Q2) there is no H ∈ K with H − n ∈ ΣK² for all n ∈ ℕ;
- (Q3) K is formally real and Jac(H(K)) = 0, where H(K) = {x : n − x² ∈ ΣK² for some n} is the real holomorphy ring.

*Proof.*

(Q1) ⇒ (Q2). Suppose H − n ∈ ΣK² for all n. Since K is formally real, H − n ≥ 0 in every ordering by Artin's theorem. Hence H > n for all n in every ordering, so H ≠ 0 and x = 1/H is positive and infinitesimal in every ordering. This contradicts (Q1).

(Q2) ⇒ (Q1). If K is not formally real, then ΣK² = K, and H = 0 violates (Q2). If x ≠ 0 is infinitesimal in every ordering, then H = x^{−2} exceeds every n in every ordering. So H − n is totally positive, hence in ΣK² by Artin's theorem, again violating (Q2).

(Q1) ⇔ (Q3). Infinitesimals lie in H(K). By Becker's theorem, H(K) is the intersection of the valuation rings of the real places of K (places K → ℝ ∪ ∞). Its maximal ideals correspond bijectively to these real places, the maximal ideal of λ being {x ∈ H(K) : λ(x) = 0} (E. Becker, *The real holomorphy ring and sums of 2n-th powers*, LNM 959, 1982; H.-W. Schülting, *Real holomorphy rings in real algebraic geometry*, LNM 959; T. Y. Lam, *Orderings, valuations and quadratic forms*, CBMS 52, §9).

Every ordering P induces a real place λ_P, namely the standard part on the convex hull of ℚ, and every real place arises this way (Baer–Krull). For x in H(K), x is P-infinitesimal ⇔ λ_P(x) = 0. Hence x is infinitesimal in every ordering ⇔ x lies in every maximal ideal ⇔ x ∈ Jac(H(K)). ∎

## 2. Theorem A.1: soundness under Q(K)

Assume (Q2) holds, and let (μ, V, R, E, S, w) be a solution of S_e in K^ℕ. Write X_k for the k-th coordinate. By Lemma 1.1, K is formally real, so −1 ∉ ΣK².

From (cd1), μ_k, E_{i,k} ∈ {0, 1} (K is a domain), and R_{i,k}, S_k ∈ Σ₄K².

**(a) There are infinitely many boundaries (indices with μ_k = 0).** Suppose instead that μ_k = 1 for all k > k_0. For k ≥ k_0, (cd6) at k gives Σ_i R_{i,k} = 1 + S_k.

If all R_{i,k} were 0, then −1 = S_k ∈ ΣK², a contradiction. So some R_{i,k} ≠ 0, and (cd3) gives E_{i,k} = 1. Let e_k = #{i : E_{i,k} = 1} ∈ ℕ; we have shown e_k ≥ 1. By (cd4) (μ_{k+1} = 1), R_{i,k+1} = R_{i,k} − E_{i,k}.

Put H = Σ_i R_{i,k_0} and N_n = e_{k_0} + … + e_{k_0+n−1} ∈ ℕ, so N_n ≥ n. Then Σ_i R_{i,k_0+n} = H − N_n, and (cd6) at k_0 + n gives

  H − N_n − 1 = S_{k_0+n} ∈ Σ₄K².

Given m ∈ ℕ, choose n ≥ m, so that N_n + 1 − m ∈ ℕ is a sum of four integer squares (Lagrange). Then

  H − m = (H − N_n − 1) + (N_n + 1 − m) ∈ Σ₈K²

for every m. This contradicts (Q2).

**(b) At a boundary all values are natural numbers.** Let k < k′ be consecutive boundaries, which exist by (a), and fix i.
- For k ≤ j ≤ k′ − 2, (cd4) gives R_{i,j+1} = R_{i,j} − E_{i,j} with E_{i,j} ∈ {0, 1}.
- (cd5) at k′ − 1 gives R_{i,k′−1} = 0.

By downward induction, every R_{i,j} (k ≤ j < k′) is an element n·1 with n ∈ ℕ. By (cd2) at the boundary k, V_{i,k} = R_{i,k} ∈ ℕ·1. Since char K = 0, ℕ·1 ≅ ℕ.

**(c) Linking.** (cd4) keeps V constant on [k, k′ − 1], and (cd5) gives A_{k′} = B_{k′−1} = B_k. At k, (cd2) gives P_e(A_k, B_k, C̄_k) = 0 in K with arguments in ℕ·1. Since char K = 0, the integer P_e(A_k, B_k, C̄_k) is 0, so Succ_{T_e}(A_k, B_k).

With boundaries k_0 < k_1 < … and d_j = A_{k_j}, we get Succ(d_j, d_{j+1}) for all j. By the path lemma of 2612.00734, T_e has an infinite path, so e ∈ IF.

Together with completeness, e ∈ IF ⇔ S_e ∈ HT(K^ℕ, σ). Hence IF ≤_m HT(K^ℕ, σ). The not-hyperarithmetical and Π¹₁-hardness statements follow exactly as in 2612.00734 Theorem "principle". ∎

## 3. Theorem A.2: collapse

Let H ∈ K with H − n ∈ Σ₄K² for all n ∈ ℕ. For any e, define:
- μ_k = 1;
- R_{0,k} = H − k and R_{i,k} = 0 for i ≥ 1;
- E_{0,k} = 1 and E_{i,k} = 0 for i ≥ 1;
- V_{i,k} = 0;
- S_k = H − k − 1.

The four-square witnesses exist by hypothesis (and 0 = 0²). Check the equations:
- (cd1) holds.
- (cd2) and (cd5) are multiplied by 1 − μ = 0 or 1 − μ^σ = 0.
- (cd3): R_0 is multiplied by 1 − E_0 = 0, and R_i = 0 for i ≥ 1.
- (cd4): R_{0,k+1} − R_{0,k} + 1 = 0, the other registers are constant 0, and V is constant.
- (cd6): (H − k) − 1 − (H − k − 1) = 0.

So S_e is solvable for every e. Since WF = ℕ ∖ IF ≠ ∅, the map is not a reduction. ∎

## 4. Theorem A.3: exactness

If p(K) ≤ 4, then ΣK² = Σ₄K², so ¬(Q2) gives an H as in A.2. Hence P(K) fails exactly when Q(K) fails. If Q(K) holds, P(K) holds by A.1.

Examples with p(K) ≤ 4:
- real closed fields (p = 1);
- ℂ, ℚ̄ (p = 1);
- ℝ(t) and ℝ((t)) (p = 2);
- ℚ and number fields (p ≤ 4, by Lagrange and Hilbert–Siegel);
- ℚ_p (4-dimensional forms over local fields are universal).

The remaining gap concerns fields with p(K) > 4 that violate Q, where only H − n ∈ ΣK² is known. ∎

## 5. Theorem B: real function fields

**ℝ(x₁,…,xₙ).** Let f ∈ K^× and pick p ∈ ℝⁿ where f is regular with f(p) ≠ 0; such points exist since f is a nonzero rational function. Embed K into the iterated Laurent series field L = ℝ((t_n))…((t_1)) by x_i ↦ p_i + t_i. Order L lexicographically with every t_i positive and t_1 ≫ t_2 ≫ … ≫ t_n infinitesimal. This is a field ordering on L, hence on K.

Write f = g/h with h(p) ≠ 0. Then g(p + t) and h(p + t) have constant terms g(p) and h(p), and f(p + t) = f(p) + (infinitesimal). So f is not infinitesimal in this ordering. Hence (Q1) holds.

**General ℝ(V).** Let V be irreducible with a smooth real point. Then V(ℝ) is Zariski dense (Bochnak–Coste–Roy, *Real algebraic geometry*, §7.6). For f ∈ ℝ(V)^×, choose a smooth real point p where f is regular and nonzero. There is an ordering of ℝ(V) centred at p, induced by a real place λ with λ(g) = g(p) for g regular at p. Such orderings exist at smooth real points by the arc / Puiseux construction of BCR §7.6, or by the iterated Laurent embedding in local parameters as above. Then λ(f) = f(p) ≠ 0, so f is not infinitesimal. Hence (Q1) holds.

**Upper bound for ℝ(x₁,…,xₙ).** Code an element by a pair of coefficient vectors (P, Q) with Q ≠ 0, each coefficient given by a Cauchy name as in the presentation of ℝ in 2612.00734 (Lemma "presentations").
- Equality P/Q = P′/Q′ is PQ′ = P′Q coefficientwise, which is Π⁰₁.
- Q ≠ 0 is Σ⁰₁.
- The graphs of + and × are arithmetical.

So the presentation hypotheses of 2612.00734 Lemma "presentations"(1) hold, and that paper's Σ¹₁ upper bound gives HT(K^ℕ, σ) ∈ Σ¹₁. With A.1 it is Σ¹₁-complete. ∎

## 6. Remarks on the instance table

- ℝ, ℚ, ℚ(√2), ℝ_alg: Archimedean ⇒ (Q1), and Σ¹₁-completeness is 2612.00734 Theorem seqR.
- ℂ and ℚ̄: not formally real, countdown dead. Decidability for ℂ is 2612.00734 Theorem seqC; for ℚ̄ it follows from the Ovchinnikov–Pogudin–Scanlon bound for algebraically closed fields together with decidability of HT(ℚ̄).
- An ℵ₁-saturated real closed field has a positive infinitesimal, so ¬(Q1). Its level is Π⁰₁ by the cap theorem of 2612.00734.
