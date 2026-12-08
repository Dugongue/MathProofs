# Proofs: polynomial–factorial equations under the announced abc inequality

Notation. tower(0, x) = x, tower(k+1, x) = 2^tower(k, x); K_m = tower(3, 12m + 90), ε_m = 1/(m+1). For
P = Σ_{i=0}^d c_i x^i ∈ Z[x], c_d ≠ 0, d ≥ 2: H = max(1, |c_i|), h = log H. ‖R‖₁ is the sum of the absolute values of
the coefficients of R. log is natural.

## 0. The announced statement, read exactly

**AbcInequalityRationals.lean** (L. Alpöge and coauthor, December 2026, alpo.ge/statements_only.tar.gz; full proof not
yet public): for every m ≥ 0 and all a, b, c ∈ N with a, b > 0, gcd(a, b) = 1, a + b = c:
c ≤ K_m · rad(abc)^(1 + ε_m).

Signed form used below. If A + B = C with A, B, C non-zero integers and gcd(A, B) = 1, then two of A, B, −C have the
same sign, and moving terms gives a + b = c with {a, b, c} = {|A|, |B|, |C|}, a, b, c > 0 coprime. Hence
max(|A|, |B|, |C|) ≤ K_m·rad(ABC)^(1+ε_m). If g = gcd(A, B) > 1, apply this to A/g + B/g = C/g:
max(|A|, |B|, |C|) ≤ g·K_m·rad(ABC)^(1+ε_m).

## 1. P(x) = M·n!

**Lemma 1.1** (Tschirnhaus). Put y = d c_d x + c_{d−1} and M' = d^d c_d^(d−1) M. Then P(x) = M n! iff
y^d + Q(y) = M' n!, where d^d c_d^(d−1) P(x) = y^d + Q(y), Q ∈ Z[y], deg Q ≤ d − 2, and
log‖Q‖₁ ≤ 2d(h + log 2d).

Proof. d^d c_d^(d−1) c_i x^i = d^(d−i) c_d^(d−1−i) c_i (y − c_{d−1})^i for i ≤ d − 1, and for i = d it is
(y − c_{d−1})^d. The y^(d−1) coefficients are −d c_{d−1} (from i = d) and +d c_{d−1} (from i = d − 1); they cancel. All
coefficients are integers. ‖Q‖₁ ≤ Σ_i d^d H·H^(d−i)·(1 + H)^i ≤ (d + 1) d^d H (2H)^d, whose log is
≤ log(d+1) + d log 2d + (d+1)h ≤ 2d(h + log 2d). ∎

**Lemma 1.2** (pure power, unconditional). If Q ≡ 0, every solution has n ≤ max(10^4, 10L·log(L+2)),
L = log_2|M'| + 1.

Proof. y^d = M' n!. For n ≥ 10^4, the Rosser–Schoenfeld bounds for π give π(n) − π(n/2) > n/(3 log n). M' has fewer
than L prime factors. If n/(3 log n) > L there is a prime p ∈ (n/2, n] with p ∤ M'; then v_p(M' n!) = 1 (as 2p > n),
not divisible by d ≥ 2. For n = 10L log(L+2), log n ≤ 3 log(L + 2) (since 10L log(L+2) ≤ (L+2)^3 for L ≥ 1), so
n/(3 log n) ≥ 10L/9 > L; the function n/log n is increasing for n ≥ 3. ∎

**Theorem 1.3** (uses AbcInequalityRationals.lean). If Q ≢ 0, every solution has
n ≤ max(e^(5.55d+2), d·L_1 + 1), L_1 = 2·2^(2^(24d+90)) + 10d^2(h + log 2d) + 4 log|M|.
Together with 1.2 this gives the bound of README Result 1.

Proof. Write Q(y) = y^j R(y) with R(0) ≠ 0, 0 ≤ j ≤ d − 2, e = d − j ≥ 2, deg R ≤ e − 2, ‖R‖₁ ≤ ‖Q‖₁. The equation is
y^j·(y^e + R(y)) = M' n!.

Put A = y^e, B = R(y), C = A + B. Then C ≠ 0 (its product with y^j is M' n! ≠ 0), and y ≠ 0 when j ≥ 1; if j = 0 and
y = 0 then n! ≤ |R(0)|, covered by the final bound. C·y^j = M' n!, so every prime of C divides M' n! and
rad(C) ≤ |M'|·∏_{p ≤ n} p < |M'|·4^n.

If B = 0 then y is an integer root of R, |y| ≤ |R(0)| ≤ ‖R‖₁, and |M'| n! = |y|^d gives n log n − n ≤ d log‖R‖₁:
covered.

gcd. A prime p dividing g = gcd(A, B) divides y and hence R(0). If v_p(y) > v_p(R(0)) then v_p(R(y)) = v_p(R(0)); if
v_p(y) ≤ v_p(R(0)) then v_p(g) ≤ v_p(y^e) ≤ e·v_p(R(0)). In both cases v_p(g) ≤ e·v_p(R(0)), so
g ≤ |R(0)|^e, log g ≤ e·log‖Q‖₁ ≤ 2d^2(h + log 2d).

Large |y|. Assume |y| ≥ 2‖R‖₁ + 2. Then |R(y)| ≤ ‖R‖₁|y|^(e−2) ≤ |y|^(e−1)/2, and
rad(ABC) ≤ |y|·|R(y)|·|M'|4^n ≤ ‖R‖₁|M'|4^n·|y|^(e−1).
Take m = 2e, ε = 1/(2e+1). The signed abc gives
|y|^e ≤ g K_{2e} (‖R‖₁|M'|4^n)^(1+ε) |y|^((e−1)(1+ε)).
Now e − (e−1)(1+ε) = e − 2(e^2 − 1)/(2e+1) = (e + 2)/(2e + 1) ≥ 1/2, so with 1 + ε ≤ 2:
(1/2) log|y| ≤ log g + log K_{2e} + 2(log‖R‖₁ + log|M'| + n log 4).
Also |M'| n! = |y|^j |y^e + R(y)| ≤ 2|y|^d, so log n! ≤ d log|y| + log 2. With log n! ≥ n log n − n,
log K_{2e} = 2^(2^(24e+90))·log 2 ≤ 2^(2^(24d+90)), log|M'| ≤ d log d + dh + log|M|, and Lemma 1.1:
n log n − n ≤ d·(2 log g + 2 log K_{2e} + 4 log‖R‖₁ + 4 log|M'|) + 4d·log 4·n + 1
          ≤ d·L_1 + 5.55 d·n + 1,
using 4d^2 + 8d + 4d ≤ 10d^2 for d ≥ 2 in the coefficient of (h + log 2d). If n ≥ e^(5.55d+2) then
log n − 1 − 5.55d ≥ 1 and n ≤ d L_1 + 1.

Small |y|. If |y| < 2‖R‖₁ + 2 then n log n − n ≤ log 2 + d log(2‖R‖₁ + 2) ≤ 1 + d(2d(h + log 2d) + 2), again below
the bound. ∎

**Theorem 1.4.** For fixed d ≥ 2, "given P (degree d) and M, is P(x) = M n! solvable in integers?" is in P.

Proof. Let s be the input length; h, log|M| ≤ s. By 1.2–1.3, n ≤ N = c_d + 10d^3·s·(1 + log 2d)·4, with c_d a constant
depending only on d. For each n ≤ N, M n! has O(N log N) bits; deciding whether P(x) − M n! has an integer root is
polynomial time (factor over Q by Lenstra–Lenstra–Lovász, or bisection on the real roots inside the Cauchy bound).
Total time poly(s) for fixed d. ∎

Remark. With d in the input the bound contains 2^(2^(24d+90)), so this argument gives only a primitive-recursive
algorithm (open question 2 of the README).

## 2. n! + A = y^m with all of y, m, n unknown

**Theorem 2.1** (uses AbcInequalityRationals.lean, m-index 2, K_2 = tower(3, 114)). Let A ≠ 0. Every solution with
|y| ≥ 2, m ≥ 2, n ≥ 1 has n ≤ 2·2^(2^114) + 6 log|A| + 5200, and m ≤ log(n! + |A|)/log 2.

Proof. If n! < 2|A| then n log n − n < log 2|A|, so n ≤ 2 log|A| + 6. Otherwise |y|^m = |n! + A| ≥ n!/2.
Triple n! + A = y^m, g = gcd(n!, A) ≤ |A|, rad(n!·A·y^m) ≤ 4^n|A||y|. With ε = 1/3:
|y|^m ≤ |A|·K_2·(4^n|A||y|)^(4/3), so |y|^(m − 4/3) ≤ K_2|A|^(7/3)4^(4n/3). Since m ≥ 2, m − 4/3 ≥ m/3, so
(1/3)·log(n!/2) ≤ (m/3) log|y| ≤ log K_2 + (7/3) log|A| + 1.85n,
n log n − n − log 2 ≤ 3 log K_2 + 7 log|A| + 5.55n.
If n ≥ e^(8.55) (< 5200) then n log n − 6.55n ≥ 2n, so n ≤ (3 log K_2 + 7 log|A| + 1)/2 ≤ 1.05·2^(2^114) + 3.5 log|A| + 1,
using log K_2 = 2^(2^114) log 2. The bound on m follows from |y| ≥ 2. ∎

**Corollary 2.2.** "Given A, is n! + A a perfect power (|y| ≥ 2, m ≥ 2) for some n?" is in P: n ranges over
O(log|A|) + O(1) values, and perfect-power testing of a number of b bits takes time poly(b). For A = 0 the answer is NO
(n! for n ≥ 2 has a prime p ∈ (n/2, n] to the first power; n = 1 gives 1). ∎

## 3. General sequences

**Theorem 3.1.** Let u_n be non-zero integers with log rad(u_n) ≤ αn and log|u_n| ≥ βn log n for n ≥ n_0 (α, β > 0).
Let P have degree d ≥ 2 and suppose its Tschirnhaus remainder Q (Lemma 1.1) is not identically 0, i.e. P is not a
constant times a d-th power of a linear form. Then every solution of P(x) = M u_n has n bounded by an explicit
function that is linear in h and log|M| for fixed (d, α, β, n_0); the decision problem is in P for fixed d whenever u_n
is computable in time polynomial in its bit length.

Proof. Repeat the proof of 1.3 with ∏_{p ≤ n} p < 4^n replaced by rad(u_n) ≤ e^(αn) and log n! by log|u_n|:
βn log n ≤ d·(L_1 + 4αn) + 1 + log 2 for large n, whence the bound. ∎

Remark. For pure powers (Q ≡ 0) an extra hypothesis is needed: y^2 = M u_n with u_n = (n!)^2, M = 1 has infinitely
many solutions. For u_n = n! Lemma 1.2 supplies it. Example satisfying 3.1: the superfactorial ∏_{k ≤ n} k!
(rad ≤ 4^n, log ≈ (n^2/2) log n).

## Self-check (adversarial)

- Consistency: x^2 − 1 = n! has the solutions n = 4, 5, 7 (Brocard–Ramanujan); x(x+1) = n! has n = 2, 3 (1·2, 2·3);
  all far below the bounds.
- d = 1 is correctly excluded: 2x = n! has infinitely many solutions; the proof uses e ≥ 2 exactly in
  e − (e−1)(1+ε) ≥ 1/2.
- Pure powers with general u_n behave differently (Remark after 3.1); for n! they are handled unconditionally.
- Weakest step: the gcd lemma inside 1.3 and the crude (but linear) height estimate of Lemma 1.1.
