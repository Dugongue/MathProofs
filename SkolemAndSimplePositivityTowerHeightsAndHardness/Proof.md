# Proofs

Label: given the 41 announced statements (Alpöge, Dec 2026; proofs not public), statement 40 (SkolemProblem.lean) for Results 1–3. Results 4–7 are unconditional.

tower_0(x) = x and tower_{k+1}(x) = 2^{tower_k(x)}. Input length n: an instance (N, c, u0) with |c_i|, |u0_i| ≤ M has n ≥ N and n ≥ log₂(M + 2). Results 4–5 use 3-CNF formulas with k clauses over N' variables.

## 1. The Lean definitions (SkolemProblem.lean)

With F = N!:

- P = ((2F)^{F+1})!;
- R = N^2 (M+1)^P (2P)^N (F·(N^N(M+1)^N)^N);
- T = (N+1)·((F+1)·2^{2^{tower_4(N+N+F+440)}})·(1 + P(M+1) + NR + (N+1)((F+1)(2F^3))(M+2)) + R + 1;
- skolemExplicit(N, M) = (N+1)(P(T+1)) + N + P;
- skolemPeriod(N) = (torsionBound(N!))! with torsionBound(d) = (2d)^{d+1}, so skolemPeriod(N) = P;
- signsExplicit(k, H) = tower_7(k! + H + 490) (the 7-fold iterate of x ↦ 2^x).

## 2. Result 1

*P.* Put X = (2F)^{F+1}. Since 1 + log₂F ≤ F for F ≥ 1, log₂X ≤ (F+1)F ≤ 2F^2. Then P = X! ≤ X^X, so log₂P ≤ X log₂X ≤ 2^{2F^2}·2F^2 ≤ 2^{4F^2}. Hence P ≤ tower_2(4F^2) =: P*. Also 4F^2 ≤ 4N^{2N} = 2^{2N log₂N + 2}, so P* ≤ tower_3(2N log₂N + 2).

*The other factors.* Put μ = log₂(M + 2) and Z_5 = tower_5(F + 2N + 440). Then 2^{2^{tower_4(·)}} = 2^{Z_5}. Term by term:

- log₂R ≤ Pμ + N^2μ + N(1 + log₂P) + N^2 log₂N + log₂F + 2log₂N;
- log₂T ≤ Z_5 + log₂R + log₂P + μ + O(log N + log F);
- log₂ skolemExplicit ≤ log₂T + log₂P + O(log N).

The terms N·log₂P ≤ N·2^{4F^2}, N^2 log₂N and log₂F are far below Z_5. Hence

  log₂ skolemExplicit(N, M) ≤ 2Z_5 + (P + N^2 + 1)μ ≤ 2·tower_5(N! + 2N + 440) + 3P*·log₂(M + 2).

*In the input length.* N! ≤ N^N ≤ 2^{n^2}, so N! + 2N + 440 ≤ 2^{n^2+9} and Z_5 ≤ tower_6(n^2 + 9). Also P*·μ ≤ tower_3(2n^2 + 2)·n, which is far smaller. So log₂ skolemExplicit ≤ 3·tower_6(n^2 + 9) ≤ tower_6(n^2 + 10), and skolemExplicit(N, M) ≤ tower_7(n^2 + 10). ∎

## 3. Result 2

Let B = skolemExplicit(N, M). By `skolemBound_explicit`, a recurrence with a zero has one at an index k ≤ B. Compute u_0, …, u_B exactly. Since |u_{k+1}| ≤ N·M·max_{j≤k}|u_j|, every u_k has at most 3n(k+1) bits. Each step costs O(N(nB)^2) bit operations, so the total is B^3·poly(n) ≤ tower_7(n^2 + 11). This is deterministic 7-EXPTIME.

Zero set. By `skolemZerosPeriodic_explicit`, for k, k' > B with k ≡ k' (mod P), u_k = 0 iff u_{k'} = 0. Compute u_k for k ≤ B + P. Output the zeros in [0, B] together with the progressions {k > B : k ≡ r (mod P)} for each r ∈ (B, B + P] with u_r = 0. This is the `SkolemZeroSet` format. Since P ≤ tower_3(·) ≪ B, this is again 7-EXPTIME. ∎

## 4. Result 3

Let the instance be a simple recurrence: recurrence coefficients a, initial values init, separable characteristic polynomial with nonzero constant term. Put k = order and H = max(|a_i|, |init_i|), so that IsSimpleRecurrence k H a u holds. By `PositivityFiniteWith signsExplicit`, if u_m ≥ 0 for all m ≤ N_0 := tower_7(k! + H + 490), then u_m ≥ 0 for all m. The converse is trivial, so positivity holds iff u_0, …, u_{N_0} are all ≥ 0. With k ≤ n and H ≤ 2^n we get k! + H + 490 ≤ 2^{n^2+2}, so N_0 ≤ tower_8(n^2 + 2). Exact computation of the first N_0 terms costs N_0^3·poly(n) ≤ tower_8(n^2 + 3). This is 8-EXPTIME. For fixed k the threshold is still tower_7(H + O(1)) with H up to 2^n, so the bound does not improve. ∎

## 5. Result 4 (simple Skolem is NP-hard)

Reduction from 3-SAT. Let φ have variables v_1, …, v_{N'} and clauses C_1, …, C_k. Let p_1 < ⋯ < p_{N'} be the first N' primes, so p_{N'} = O(N' log N') and they are found in polynomial time. An integer t ≥ 0 determines the assignment v_i := [t ≡ 0 (mod p_i)]. By the Chinese remainder theorem every assignment arises from some t ≥ 0.

For a clause C on variables i, j, l, let g_C(t) ∈ {0, 1} indicate that the assignment of t satisfies C. Then g_C depends only on t mod q_C := p_ip_jp_l, so (E^{q_C} − 1)g_C = 0, where E is the shift. Put

  u_t := Σ_{C} (1 − g_C(t)) = the number of clauses violated by the assignment of t.

So u_t ≥ 0, and u_t = 0 iff the assignment of t satisfies φ. Hence φ is satisfiable iff u has a zero.

*The recurrence.* Let Q := lcm_C (X^{q_C} − 1) = ∏_{e ∈ E} Φ_e, where E is the set of all divisors of the q_C and Φ_e is the e-th cyclotomic polynomial. Then Q is monic, Q(0) = ±1, and Q is separable, because distinct cyclotomic polynomials are coprime and each is separable over Q. Each X^{q_C} − 1 divides Q, and so does X − 1. Hence Q(E) annihilates every g_C and every constant sequence, so Q(E)u = 0. The order is D = deg Q ≤ Σ_C q_C ≤ k·p_{N'}^3, which is polynomial. All roots of Q lie on the unit circle, so its Mahler measure is 1 and every coefficient is at most binom(D, i) ≤ 2^D in absolute value: O(D) bits. Q is computed by forming the Φ_e (e ≤ p_{N'}^3) and multiplying. The initial values u_0, …, u_{D−1} ∈ [0, k] are computed directly. In the Lean format, a_i := −[X^i]Q for i < D, so `recurrenceCharPoly a` = Q, which is separable with nonzero constant coefficient: IsSimpleList holds.

The map φ ↦ (a, init) is polynomial-time, and φ is satisfiable iff the simple recurrence has a zero. So Skolem for simple recurrences is NP-hard. ∎

## 6. Result 5

With u as in §5, put w_t := u_t − 1. Q(E) annihilates constants, so w satisfies the same simple recurrence (initial values w_0, …, w_{D−1}). Then w_t ≥ 0 for all t iff every assignment violates some clause iff φ is unsatisfiable. UNSAT is coNP-complete, so positivity of simple recurrences is coNP-hard. Since w is periodic, w is ultimately non-negative iff it is non-negative everywhere, so ultimate positivity of simple recurrences is coNP-hard as well. This is consistent with the PSPACE upper bound of Ouaknine–Worrell (cited by name). ∎

## 7. Results 6 and 7 (corrections)

e_N = P + N^2 ≤ P* + N^2 ≤ tower_3(2N log₂N + 2) + N^2 ≤ tower_3(2N log₂N + 3). So e_N is triple exponential in N log N, hence elementary. The earlier text "non-elementary in N" is wrong.

Two-sided size: P = X! with (X/e)^X ≤ X! ≤ X^X, so X(log₂X − 2) ≤ log₂P ≤ X log₂X and log₂log₂P = log₂X + O(log₂log₂X). Here log₂X = (F+1)log₂(2F), so log₂log₂P = Θ(F log F) with F = N!. So P is triple exponential in N log N, not "faster than a tower of factorials". The coRP procedure of the earlier package uses witnesses of length about e_N·ℓ(M). It is polynomial iff log₂ e_N = O(log n), i.e. iff log₂log₂P ≤ log₂log₂n + O(1), i.e. iff N! log N! ≤ log₂log₂n + O(1). That is triple-logarithmic order (N ≈ log log log n / log log log log n), not log*. ∎

## 8. Self-check

- `skolemBound_explicit` is stated for all integer recurrences (no simplicity), with B(N, M) depending on the order N and on a common bound M for the coefficients and the initial values. Result 2 uses it with M = max of all absolute values. ✓
- `skolemZerosPeriodic_explicit` asserts periodicity beyond B with period skolemPeriod N > 0, for all recurrences. ✓
- `positivity_explicit` includes `PositivityFiniteWith`, which is exactly the clause used. Its hypothesis IsSimpleRecurrence requires a separable characteristic polynomial and a nonzero constant coefficient, which is the Lean meaning of "simple" here. ✓
- In §5 the recurrence convention of the Lean `listRecurrence` is u(m + D) = Σ_{i<D} a_i u(m + i), which is matched by a_i = −[X^i]Q. ✓
- The hardness instances have order D polynomial in |φ|, so they say nothing about fixed order, consistent with the earlier fixed-order coRP result.
