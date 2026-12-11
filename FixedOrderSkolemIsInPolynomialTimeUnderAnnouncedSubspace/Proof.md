# Proofs

Label: given the announced Alpöge statements (Dec 2026; proofs not public), used jointly: 13 (input) and 40 (its Skolem clauses are derived). Derivations proved here. Theorem 5 is unconditional.

## 0. Input and conventions

Heights, places and Λ_S are as in LinearHeightUnitEquationsAndTheSubspaceComplexityMap, Proof §0: K a number field of degree d, h the absolute logarithmic (projective) height, O_S^* the S-units for a finite set S of finite places, Λ_S = log|D_K| + Σ_{v∈S} log Nv.

**Theorem A (proved there from statement 13, with t = 0).** Let m ≥ 2, a ∈ (K^*)^m with max h(a_i) ≤ H, and x ∈ (O_S^*)^m with Σ a_i x_i = 0 and no vanishing proper non-empty subsum. Then h(x_1 : ⋯ : x_m) ≤ U_m(d)(1 + H + Λ_S), with log₂ U_m(d) ≤ (32m)^{3m+68}(d+1)^7(1 + ⌊log₂(d+1)⌋)^7.

We re-read that proof (Case A / Case B descent, frames built from the maximising coordinate at each place of S ∪ M_∞, product formula) and found it correct. Write Ū_N(d) for the closed bound with m = N; it dominates U_m(d) for all 2 ≤ m ≤ N.

Facts used: (F2) h(x_i/x_j) ≤ h(x) for nonzero coordinates; h(α^k) = |k|h(α); h(Σ_{i∈I} ρ_i) ≤ log|I| + Σ h(ρ_i); h(Π ρ_i) ≤ Σ h(ρ_i); h(α^{-1}) = h(α).

Recurrences. c = (c_1, …, c_N), initial values u_0, …, u_{N−1}, all integers of absolute value ≤ M; u_{k+N} = Σ_i c_i u_{k+N−i} (any fixed indexing convention; nothing below depends on it). χ(x) = x^N − c_1x^{N−1} − ⋯ − c_N. Put Θ := log(N+1) + log(M+2) and n := input length in bits, so log(M+2) ≤ n.

**Reduction to χ(0) ≠ 0.** If χ = x^e χ_0 with χ_0(0) ≠ 0, then χ_0(E)(E^e u) = 0 for the shift E, so w_k := u_{k+e} is a recurrence of order N − e whose coefficients are among the c_i and whose initial values are u_e, …, u_{N−1}; all are bounded by M. The zeros of u are those among u_0, …, u_{e−1} (e < N) and e + Z(w). From now on χ(0) = c_N ≠ 0 unless said otherwise.

## 1. The exponential-polynomial data and their heights

Let λ_1, …, λ_s be the distinct roots of χ with multiplicities m_i, K = Q(λ_1, …, λ_s), d = [K:Q] ≤ N!. Then u_k = Σ_i P_i(k)λ_i^k for all k ≥ 0 with P_i(X) = Σ_{t<m_i} p_{it}X^t ∈ K[X], where (p_{it}) solves the confluent Vandermonde system u_k = Σ_{i,t} p_{it}k^tλ_i^k (0 ≤ k < N), whose matrix V is invertible.

**Lemma 1.1.** (a) h(λ_i) ≤ Θ. (b) h(p_{it}) ≤ 6N^3Θ. (c) Λ_S ≤ 4NdΘ, where S is the set of finite places of K above primes dividing c_N; each λ_i lies in O_S^*.

*Proof.* (a) The minimal polynomial g of λ_i divides χ in Z[x] (χ monic), so the Mahler measures satisfy M(g) ≤ M(χ) ≤ ‖χ‖_1 ≤ 1 + NM. Hence h(λ_i) = log M(g)/deg g ≤ log(1 + NM) ≤ Θ.

(b) For a matrix W ∈ K^{N×N} with columns w_j, at each place |det W|_v ≤ N!·Π_j ‖w_j‖_v (archimedean) and ≤ Π_j ‖w_j‖_v (non-archimedean), so h(det W) ≤ log N! + Σ_j Σ_{entries} h(entry). An entry k^tλ_i^k of V (k, t < N) has height ≤ t log k + kΘ ≤ 2NΘ; an entry u_k has height ≤ log M ≤ Θ. So h(det V), h(det V_{it}) ≤ N log N + N^2·2NΘ ≤ 3N^3Θ, where V_{it} is V with column (i, t) replaced by (u_k). Cramer: h(p_{it}) ≤ h(det V_{it}) + h(det V) ≤ 6N^3Θ.

(c) λ_i is an algebraic integer whose norm divides a power of c_N (its minimal polynomial divides χ, constant term divides c_N), so λ_i ∈ O_S^*. Σ_{v∈S} log Nv ≤ d·Σ_{p|c_N} log p ≤ d log M ≤ dΘ. For the discriminant, K is the compositum of K_i = Q(λ_i), and D_{K'K''} divides D_{K'}^{[K'K'':K']}D_{K''}^{[K'K'':K'']}; by induction log|D_K| ≤ Σ_i [K:K_i] log|D_{K_i}|. D_{K_i} divides disc(g_i), and Mahler's bound |disc g| ≤ D^D M(g)^{2D−2} (cited by name) gives log|D_{K_i}| ≤ D_i log D_i + 2D_iΘ with D_i = deg g_i ≤ N. So log|D_K| ≤ Σ_i (d/D_i)(D_i log D_i + 2D_iΘ) ≤ N·d(log N + 2Θ) ≤ 3NdΘ. ∎

**Lemma 1.2 (roots of unity).** The number w_K of roots of unity in K satisfies w_K ≤ 2d^2.

*Proof.* φ(w_K) ≤ d, and φ(w) ≥ √(w/2) for all w ≥ 1 (multiplicativity; φ(p^a) ≥ p^{a/2} except φ(2) = 1 = √(2/2)). ∎

**Lemma 1.3 (quantitative Kronecker, elementary).** If α ∈ Q̄^* has degree D ≤ d and is not a root of unity, then h(α) ≥ c(d) := 2^{−(d+4)^2}.

*Proof.* If α is not an algebraic integer, the leading coefficient a_0 ≥ 2 of its primitive minimal polynomial gives h(α) ≥ (log 2)/D ≥ c(d). Let α be an algebraic integer with conjugates α_1, …, α_D, ρ = max|α_i|, and suppose log ρ < log 2/(D(PD+1)) with P = (2^{D+2} + 1)^D. For 1 ≤ m ≤ PD + 1 the polynomial f_m = Π_i (X − α_i^m) is monic in Z[X] with coefficients bounded by C(D, j)ρ^{mj} < 2^D·2. So the f_m lie in a set of at most P polynomials, and the PD + 1 numbers α, α^2, …, α^{PD+1}, each a root of its f_m, take at most PD values. Hence α^a = α^b with a < b, and α^{b−a} = 1, a contradiction. So log ρ ≥ log 2/(D(PD + 1)) and h(α) ≥ (1/D) log ρ ≥ log 2/(D^2(PD + 1)) ≥ 2^{−(D+4)^2}, because P ≤ 2^{(D+3)D} and (D+4)^2 − (D+3)D = 5D + 16 ≥ 2 + 2log₂D. ∎

## 2. Theorem 1 (the zero law)

Let L be any positive multiple of w_K. Group the indices i into classes c by the relation "λ_i/λ_{i'} is a root of unity". Then λ_i^L = λ_{i'}^L exactly when i, i' are in the same class (a root of unity in K has order dividing w_K | L; conversely (λ_i/λ_{i'})^L = 1 makes the ratio a root of unity). Put μ_c := λ_i^L for i ∈ c. For distinct classes, μ_c/μ_{c'} is not a root of unity, so by Lemma 1.3, h(μ_c/μ_{c'}) ≥ c(d).

For r ∈ {0, …, L−1} and j ≥ 0:

  u_{Lj+r} = Σ_c Q_{c,r}(j) μ_c^j,  Q_{c,r}(X) := Σ_{i∈c} λ_i^r P_i(LX + r) ∈ K[X], deg Q_{c,r} < N.

**Heights.** By Lemma 1.1 and the rules in §0, h(P_i(k)) ≤ log N + Σ_t (6N^3Θ + t log(k+1)) ≤ 7N^4Θ + N^2 log(k+1), and

  H_j := max_c h(Q_{c,r}(j)) ≤ (8N^5 + NL)Θ + N^3 log(L(j+1)).

**Theorem 1.** Assume statement 13. For each r exactly one of the following holds.
(i) All Q_{c,r} are the zero polynomial; then u_{Lj+r} = 0 for every j ≥ 0.
(ii) Otherwise every zero j of j ↦ u_{Lj+r} is either a *polynomial zero* (Q_{c,r}(j) = 0 for every c; at most N − 1 of them) or satisfies j ≤ J* := 2A + 8B log(4B), where

  A = Ū_N(d)(1 + (8N^5 + NL + 4Nd)Θ + N^3 log L)/c(d),  B = Ū_N(d)N^3/c(d).

*Proof.* (i) is clear. In (ii) pick c_0 with Q_{c_0,r} ≢ 0; its integer roots number at most N − 1, and every polynomial zero is one of them. Let j be a zero that is not a polynomial zero. The set C_j = {c : Q_{c,r}(j) ≠ 0} is non-empty and Σ_{c∈C_j} Q_{c,r}(j)μ_c^j = 0 with every term nonzero, so |C_j| ≥ 2 and C_j contains a minimal vanishing subsum J, |J| ≥ 2. The unknowns μ_c^j lie in O_S^* (Lemma 1.1(c)), the coefficients have height ≤ H_j, and the class count is ≤ N. Theorem A and (F2) give, for c ≠ c' in J,

  j·c(d) ≤ j·h(μ_c/μ_{c'}) = h(μ_c^j/μ_{c'}^j) ≤ Ū_N(d)(1 + H_j + Λ_S) ≤ c(d)(A + B log(j+1)),

using Lemma 1.1(c) for Λ_S. So j ≤ A + B log(j+1) with A, B ≥ 1. If j > 2A, then j ≤ 2B log(j+1), and x ↦ x − 2B log(x+1) is increasing for x ≥ 2B and positive at x = 8B log(4B) (put y = 4B ≥ 4: (y/2)log(2y log y + 1) ≤ (y/2)·3 log y < 2y log y). Hence j ≤ max(2A, 8B log 4B) ≤ J*. ∎

**Size of the constants (crude).** With d ≤ N!, L ≤ L_N := (2(N!)^2)! (a common multiple of all w_K, d ≤ N!, by Lemma 1.2), Θ ≤ 3N log(M+2): log₂ Ū_N(N!) ≤ (32N)^{10N+82}, log₂(1/c(N!)) ≤ (N!+4)^2 ≤ (32N)^{2N}, log₂ L_N ≤ (32N)^{2N+2}. Hence

  J* ≤ G(N)·log(M+2) and L(J*+1) ≤ G(N)·log(M+2),  G(N) := 2^{(32N)^{10N+90}}.

**Polynomial zeros are polynomially bounded in M.** Take L = w_K ≤ 2(N!)^2. The coefficient of X^τ in Q_{c,r} is Σ_{i∈c} λ_i^r Σ_{t≥τ} p_{it}C(t,τ)L^τ r^{t−τ}, of height ≤ H_Q := (6N^5 + N^2L + 3N^3 log L)Θ. For any archimedean embedding σ, |β|_σ ≤ e^{d·h(β)}, so Cauchy's root bound gives |j| ≤ 1 + e^{2dH_Q} for every integer root j. Since 2d(6N^5 + N^2L + 3N^3 log L) ≤ E(N) := 100N^5(N!)^3, every polynomial zero k = Lj + r satisfies

  k ≤ 4(N!)^2·((N+1)(M+2))^{E(N)}.

For N = 1 there are no polynomial zeros (P_1 is constant).

**Simple recurrences.** If χ is separable, the P_i and Q_{c,r} are constants, so (ii) has no polynomial zeros: every zero outside a vanishing class satisfies k < L(J* + 1) ≤ G(N) log(M+2).

## 3. Theorem 2 (fixed order: deterministic polynomial time)

Fix N. Input c, u_0, …, u_{N−1} of length n.

1. Strip the factor x^e (§0); test u_0, …, u_{e−1} directly.
2. Compute K* := L_N(J* + 1) with L = L_N; K* ≤ G(N) log(M+2) = O_N(n). Compute u_k exactly for 0 ≤ k ≤ K*. Since |u_k| ≤ M(1 + NM)^k, each has O_N(n^2) bits; total time poly(n). Every zero of types (i) and (ii)-bounded is found: a vanishing class r contains r < L_N ≤ K*.
3. Polynomial zeros beyond K*: factor χ over Q (Lenstra–Lenstra–Lovász), build K by successive factorisation over number fields (A. K. Lenstra; deterministic polynomial time for bounded degree; cited by name), compute λ_i and the p_{it} by exact linear algebra over K (polynomial bit size by Lemma 1.1), and for each r < L_N the polynomials Q_{c,r}. For each r with some Q_{c,r} ≢ 0, compute the integer roots of one such Q_{c_0,r} (its coordinates in a Q-basis of K are rational polynomials; integer roots by real root isolation, or LLL factoring), keep those j with Lj + r > K*, and accept iff Q_{c,r}(j) = 0 for all c (exact evaluation in K).

Correctness: by Theorem 1 a zero k > K* is either in a vanishing class (then r = k mod L_N is a smaller zero found in step 2) or a polynomial zero; conversely a polynomial zero is a zero. All steps are deterministic and polynomial for fixed N. The same data output the full zero set in the format of `SkolemZeroSet` (finite list: zeros ≤ K* outside vanishing classes plus polynomial zeros; progressions: (r, L_N) for vanishing classes) and its cardinality. ∎

## 4. Theorem 3 (order in the input: EXPSPACE)

Now N ≤ n is part of the input. Steps 1 and 3 run in time poly(N!, n) = 2^{O(n log n)} (degree of K at most N!). Step 2 cannot store u_k for k up to K* (K* has 2^{O(N log N)} bits, u_k has about K*·n bits). Instead, for each k ≤ K* (a counter of 2^{O(N log N)} + O(log n) bits), test u_k = 0 as follows: for every integer 1 ≤ q ≤ X := 4n(K* + 1) + 10, compute u_k mod q by repeated squaring of the companion matrix mod q, in space O(N^2 log q + log k) = 2^{O(N log N)}·poly(n).

*Lemma 4.1 (Nair's argument).* For 1 ≤ m ≤ X, m·C(X, m) divides lcm(1, …, X). Proof: I = ∫_0^1 x^{m−1}(1−x)^{X−m}dx = 1/(m C(X, m)); expanding (1 − x)^{X−m} gives I = Σ_k (−1)^k C(X−m, k)/(m + k) ∈ lcm(1, …, X)^{−1}Z. ∎ Taking m = ⌈X/2⌉: lcm(1, …, X) ≥ 2^X/(X + 1).

If u_k ≡ 0 mod q for all q ≤ X, then lcm(1, …, X) | u_k, while |u_k| ≤ M(1+NM)^k < 2^{2n(k+1)} < 2^X/(X+1); so u_k = 0. The whole procedure uses space 2^{O(n log n)}, so Skolem ∈ EXPSPACE (and in time 2^{2^{O(n log n)}}). ∎

## 5. Theorem 4 (statement 13 implies the Skolem clauses of statement 40)

Let N, M ≥ 0 and c, u_0 bounded by M. If M = 0 or N = 0 the sequence is identically 0 and 0 is a zero; both clauses hold trivially. Otherwise apply §0–§2 to the shifted sequence w (order N − e ≤ N, field degree ≤ N!, same bound M) with L = w_K, and put

  B'(N, M) := N + G(N) log(M+2) + [N ≥ 2]·4(N!)^2((N+1)(M+2))^{E(N)},  P(N) := skolemPeriod(N) = ((2·N!)^{N!+1})!.

*SkolemBound.* If u has a zero, it has one ≤ B': zeros below e; a vanishing class r of w gives the zero e + r ≤ N + L; the bounded zeros of (ii) are ≤ e + L(J*+1); polynomial zeros are ≤ e + 4(N!)^2((N+1)(M+2))^{E(N)} (§2).

*ZerosPeriodicFrom.* Beyond B', a zero of u is e + k with k in a vanishing class of w mod w_K, and every element of a vanishing class is a zero. w_K ≤ 2(N!)^2 ≤ (2·N!)^{N!+1} = torsionBound(N!), so w_K divides P(N). Hence for k, k' > B' with k ≡ k' mod P(N): u_k = 0 ⇔ u_{k'} = 0.

*Comparison with the Lean constant.* Write F = N!, P = ((2F)^{F+1})!. In the Lean definition, skolemExplicit(N, M) ≥ T ≥ 2^{2^{tower_4(2N + F + 440)}}·(1 + P(M+1)) + R with R ≥ (M+1)^P. Since tower_4(x) ≥ 2^{2^{2^{2^x}}}, we have 2^{2^{tower_4(2N+F+440)}} ≥ 2·G(N)·(4(N!)^2 (N+1)^{E(N)} + N), and log(M+2) ≤ P(M+1). For N = 1 there are no polynomial zeros. For N ≥ 2 and M ≥ 1, (M+2)^{E(N)} ≤ (M+1)^{2E(N)} ≤ (M+1)^P because P ≥ 64! > 2E(N) at N = 2 and P grows far faster than E(N) = 100N^5(N!)^3. Adding up, B'(N, M) ≤ skolemExplicit(N, M). Both clauses stay true when the threshold is raised, so skolemBound_explicit and skolemZerosPeriodic_explicit follow from statement 13. ∎

## 6. Theorem 5 (shape lower bounds, unconditional)

(a) u_k = 2^k − 2^m: order 2, χ = (x−1)(x−2) separable, u_0 = 1 − 2^m, u_1 = 2 − 2^m, M = 2^m; its only zero is k = m = log₂ M. So the term linear in log M in Theorem 1 cannot be removed, even for simple non-degenerate sequences.
(b) u_k = k − M: χ = (x−1)^2, u_0 = −M, u_1 = 1 − M; its only zero is k = M, a polynomial zero. So polynomial zeros of size M occur, and no first-zero bound polylogarithmic in M exists for non-simple sequences (this is Result 7 of SkolemProblemAtEveryFixedOrderInCoRP).
(c) Let p_1 < ⋯ < p_t be the primes ≤ y and s_p(k) = 1 if k ≡ −1 mod p, else 0. u_k = Σ_p s_p(k) − t satisfies the recurrence with χ = (x − 1)Π_p Φ_p(x) of order N = 1 + Σ_p(p − 1), coefficients of absolute value ≤ 2Π_p p (ℓ¹-norm of a product of 0/1 polynomials), initial values in [−t, 0]. u_k = 0 iff k ≡ −1 mod Π p, so the first zero is Π_{p≤y} p − 1 = e^{(1+o(1))y} with y ~ (N log N)^{1/2}. This is a vanishing class (case (i)) with L = w_K = 2Πp: the period, and hence the dependence of any uniform first-zero bound on N, is at least e^{(1+o(1))(N log N)^{1/2}}. ∎

## 7. Corollaries (Theorem 6)

Fix N. Let A ∈ Z^{N×N}, x ∈ Z^N, and let V be a rational subspace given by integer vectors b_1, …, b_q with V = {z : b_l·z = 0 ∀ l}. Each f_l(k) = b_l·A^k x is an integer recurrence with characteristic polynomial χ_A (Cayley–Hamilton), whose coefficients have O_N(n) bits. All f_l share K and w_K.

*Subspace reachability* (∃k: A^k x ∈ V). Run Theorem 2's analysis for every f_l with the same L. A common zero k > K* lies in a residue class r; either all f_l vanish identically on r (then r is a common zero ≤ K*) or some f_{l_0} does not, and then k is a polynomial zero of f_{l_0}. So the common zeros are: common zeros ≤ K* (exact check), plus at most (N−1)L_N candidates beyond K*, each tested by evaluating, for every l, either the Q-polynomials (if f_l is not identically zero on r) or nothing. Polynomial time.

*Ordered multiple reachability with linear targets* (point source x, subspaces V_1, …, V_m, m in the input: ∃ n_1 < ⋯ < n_m with A^{n_j}x ∈ V_j). Each Z_j is computed in the explicit form of Theorem 2 (finite list plus classes mod L_N). Greedy: n_1 = min Z_1, n_{j+1} = min(Z_{j+1} ∩ (n_j, ∞)); "least element of Z_j above t" is computable in polynomial time from the explicit form. Greedy is optimal because choosing the least admissible n_j never shrinks the later choices. Polynomial time.

## 8. Self-check

- Theorem A is used only with t = 0, at most N unknowns, coefficients Q_{c,r}(j) ∈ K^*, unknowns μ_c^j ∈ O_S^*. Minimality of J gives the no-vanishing-proper-subsum hypothesis.
- The degree bound d ≤ N! enters only through Ū_N(d), c(d), Λ_S and L; for fixed N these are constants, which is all Theorem 2 needs. Lemma 1.3 is proved from scratch; no Lehmer-type input is cited.
- The positivity clause of statement 40 is not touched.
- Possible weak point: Theorem A's own derivation from statement 13 (earlier package), which we re-read but did not re-derive line by line in this file.
