# Explicit abc: concrete certificate bounds and the exponent each family needs

Status: **conditional on Baker's explicit abc conjecture (2004) for Theorems 2–5; Theorem 6 is about pure-exponent forms c ≤ K·rad^η of abc and states exactly which η each family needs. Lemma 1 is an unconditional deduction from Baker's form. One remark (Brocard, A = 1) additionally cites a published computer search and is labelled as such. Informal, not independently audited.**

Companion packages: EffectiveABCPutsHyperbolicThreeTermFamiliesInNP (ec1326f) proves the class drops under effective abc with unspecified constants; DividingLinesOfComplexityUnderABC (db91ea4) maps what cannot move. Here every constant is made explicit.

## The hypothesis

**Baker's explicit abc (Baker 2004).** For coprime positive integers a + b = c, with N = rad(abc) and ω = ω(N) the number of distinct primes of N,

  c < (6/5) · N · (log N)^ω / ω!.

Laishram and Shorey (2012) deduced c < N^{7/4} from it. We need a form with exponent close to 1.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Baker's form implies c < 1.2 N² always, and c < 1.2 N^{1+ε(N)} for N ≥ 55, with ε(N) = 1.3841 (0.675 + log log log N)/log log N, decreasing to 0 | PROVED from Baker's form + Robin's bound for ω |
| 2 | Mordell curves: every integer point of y² = x³ + k has log abs(x) ≤ 48 log abs(k) + 7.2·10¹² | PROVED from Baker's explicit abc |
| 3 | Perfect-power differences: every solution of x^p − y^q = k, (p, q) ≠ (2, 2), has log max(x^p, y^q) ≤ 143 log abs(k) + 2.2·10¹³ | PROVED from Baker's explicit abc |
| 4 | n! + A = y^m (m ≥ 2): every solution has n ≤ max(6000, 5 log abs(A) + 2). For A = 1 (Brocard): n ≤ 6000 | PROVED from Baker's explicit abc; the completion for A = 1 cites a computer search |
| 5 | S-unit equations αu + βv = γ: h(u), h(v) ≤ 2 log(N_S · abs(αβγ)) + log abs(αγ) + 0.19 | PROVED from Baker's explicit abc (only c < 1.2 N² is used) |
| 6 | Exponent thresholds: abc with exponent η controls a x^p + b y^q = c iff η(1/p + 1/q) < 1; Mordell, the elliptic conductor problem and the (2,3) part of PPD need η < 6/5; Brocard needs η < 2; S-units need nothing beyond some η. The 7/4 form controls exactly the signatures with 1/p + 1/q < 4/7 | PROVED (sufficiency); the "only if" is for this method, since the inequality is vacuous at or above the threshold |

Every bound in 2–5 is linear in the input length, with a large additive constant. So each problem has certificates of at most c₁·n + c₂ bits with c₁ and c₂ explicit, and the decision procedures of the companion become explicit algorithms.

## Lemma 1 (Baker's form in exponent shape)

(a) Since (log N)^ω/ω! is one term of the series for e^{log N}, it is ≤ N. Hence c < 1.2 N² for every abc triple.

(b) Let L = log N and u = log L, and assume N ≥ 55, so L ≥ 4 and u ≥ 1.386. Robin (1983): ω(N) ≤ 1.3841 L/u for N ≥ 3. Stirling's lower bound ω! ≥ (ω/e)^ω gives (log N)^ω/ω! ≤ (eL/ω)^ω = exp g(ω) with g(w) = w log(eL/w). g is increasing on (0, L], because g′(w) = log(L/w) ≥ 0, and both ω and w₀ = 1.3841 L/u lie in (0, L] since u ≥ 1.3841. Therefore

  log((log N)^ω/ω!) ≤ g(w₀) = (1.3841 L/u)(1 + log(u/1.3841)) = L · 1.3841(0.675 + log u)/u = L·ε(N),

using log 1.3841 < 0.3250. So c < 1.2 N^{1+ε(N)}. The function (0.675 + log u)/u decreases for u > e^{0.325}. ∎

| u = log log N | 10 | 20 | 28 | 30 | 50 | 100 |
|---|---|---|---|---|---|---|
| ε(N) ≤ | 0.412 | 0.254 | 0.199 | 0.189 | 0.128 | 0.074 |

## Theorem 2 (explicit Mordell)

Let y² = x³ + k with k ≠ 0 and xy ≠ 0. Put H = max(abs(x)³, y²), let g = gcd(x³, y²), which divides k, and let N′ be the radical of the coprime triple (x³/g, y²/g, k/g). As in the companion's Theorem 1, N′ ≤ abs(x)·abs(y)·abs(k)/g.

*Case N′ ≥ exp(e^{30}).* Lemma 1 gives the abc inequality for this triple with K = 1.2 and η = 1.19, since ε(N′) ≤ 0.189. The compression inequality with σ = 5/6 has 1 − ησ = 1/120 and gives log H ≤ 120 (log 1.2 + 1.19 log abs(k)) ≤ 142.8 log abs(k) + 21.9. Hence log abs(x) ≤ 47.6 log abs(k) + 7.3.

*Case N′ < exp(e^{30}).* By Lemma 1(a), H/g < 1.2 N′², so log H < log abs(k) + 0.19 + 2e^{30} < log abs(k) + 2.14·10¹³, and log abs(x) < (1/3) log abs(k) + 7.2·10¹².

Together: log abs(x) ≤ 48 log abs(k) + 7.2·10¹². ∎

So MORD has certificates of at most 48n + 1.1·10¹³ bits, where n is the bit length of k. The leading constant 48 is far from Hall's 2. That is the price of ε(N) ≈ 0.19 at the point where the threshold 6/5 is first crossed (Theorem 6); taking larger N′ brings the constant down towards 2 at the cost of a larger additive term.

## Theorem 3 (explicit perfect-power differences)

The same two cases with a = 1, b = −1, c = k and σ ≤ 5/6 for every allowed (p, q) give log max(x^p, y^q) ≤ max(142.8 log abs(k) + 21.9, log abs(k) + 2.14·10¹³) ≤ 143 log abs(k) + 2.2·10¹³. The exponents therefore satisfy p, q ≤ 207 log abs(k) + 3.2·10¹³. ∎

## Theorem 4 (explicit Brocard–Dąbrowski)

Let n! + A = Y with Y = y^m, m ≥ 2, A ≠ 0, and n! ≥ 2 abs(A). (Otherwise n ≤ log₂(2 abs(A)) + 1, which is within the bound.) Let g = gcd(n!, A) and let N′ be the radical of the coprime triple, N′ ≤ e^{θ(n)}·abs(y)·abs(A)/g with θ(n) < 1.01624 n.

*Case N′ ≥ exp(e^{10}).* Here ε(N′) ≤ 0.412, so η = 1.412. As in the companion's Theorem 3, using abs(y) ≤ Y^{1/2}: Y^{1 − η/2} ≤ 1.2 (e^{θ(n)} abs(A))^η, and 1 − η/2 = 0.294. So log Y ≤ (0.183 + 1.412·1.01624 n + 1.412 log abs(A))/0.294 ≤ 4.89 n + 4.81 log abs(A) + 0.63. With log Y ≥ n log n − n − 0.7 this gives n (log n − 5.89) ≤ 4.81 log abs(A) + 1.33. So either n < e^{6.89} < 983 or n ≤ 4.81 log abs(A) + 1.33.

*Case N′ < exp(e^{10}).* Y < g·1.2·N′² gives log Y < log abs(A) + 0.19 + 2e^{10} < log abs(A) + 44053, hence n (log n − 1) < log abs(A) + 44054. If n ≥ 6000 then log n − 1 > 7.69, and this forces log abs(A) > 2000 and then n < 3 log abs(A).

Together: n ≤ max(6000, 5 log abs(A) + 2). ∎

**Remark (Brocard's problem; uses a cited computation).** For A = 1 the bound is n ≤ 6000. Berndt and Galway (2000) searched n! + 1 = y² for all n < 10⁹ and found only n = 4, 5, 7. Combined with that search, Baker's explicit abc implies that the solutions of Brocard's equation are exactly n = 4, 5, 7. The proof part is Theorem 4; the search is cited, not redone.

## Theorem 5 (explicit S-unit bound)

In the companion's Theorem 7, replace effective abc by c < 1.2 N² (Lemma 1(a)). Then h(αu/γ) ≤ log 1.2 + 2 log(N_S abs(αβγ)), so h(u) ≤ 2 log(N_S abs(αβγ)) + log abs(αγ) + 0.19, and the same for v. Every exponent of every S-unit solution is at most this bound divided by log 2. ∎

No threshold is involved: the radical of an S-unit relation does not grow with the solution, so *any* abc exponent η gives a linear height bound. For comparison, the best unconditional abc-type bound, log c < K N^{1/3} (log N)³ (Stewart–Yu 2001), gives only exponents exponential in n here, which is no better than Baker's method.

## Theorem 6 (which exponent each family needs)

Suppose abc holds in the pure form c ≤ K·rad^η for some fixed η ≥ 1. The companion's compression inequality gives a height bound for a x^p + b y^q = c exactly when η·(1/p + 1/q) < 1. Hence:

| abc exponent η | signatures (p, q) controlled | families |
|---|---|---|
| any η | none needed (radical independent of the solution) | S-units; Pillai with given bases |
| η < 2 | Brocard-type n! + A = y^m (factorial radical negligible, abs(y) ≤ Y^{1/2}) | BROC |
| η = 2 (the trivial consequence of Baker's form) | 1/p + 1/q < 1/2: (3, ≥ 7), (4, ≥ 5), (5, ≥ 5), … | high-signature part of PPD only |
| η = 7/4 (Laishram–Shorey consequence) | 1/p + 1/q < 4/7: (2, ≥ 15), (3, ≥ 5), (4, ≥ 4), … | binomial Thue x^p, y^p with p ≥ 4 |
| 6/5 ≤ η < 4/3 | every hyperbolic signature except (2, 3) | (2, 4), (3, 3), … |
| η < 6/5 (in particular every 1 + ε form) | every hyperbolic signature, including (2, 3) | Mordell curves, elliptic conductors (c₄³ − c₆² = 1728Δ), all of PPD |

*Proof.* The compression inequality is H^{1 − ησ} ≤ K abs(abc)^η. For ησ < 1 it bounds H; for ησ ≥ 1 it holds for every sufficiently large H, so it is vacuous. For Brocard, the companion's Theorem 3 with general η reads Y^{1 − η/2} ≤ K (e^{θ(n)} abs(A))^η, which bounds n exactly when η < 2. For S-units the bound h ≤ log K + η log(N_S abs(αβγ)) + log abs(αγ) holds for any η. ∎

**The 6/5 barrier.** Mordell curves, the elliptic-conductor problem and the (2, 3) part of perfect-power differences all sit on the signature (2, 3), where σ = 5/6. They need abc with exponent strictly below 6/5. The fixed-exponent consequence 7/4 of Baker's form does not reach them. Baker's form itself does, through Lemma 1(b), once the radical is large enough that ε(N) < 1/5, which is the origin of the large additive constants in Theorems 2 and 3. It is the signature (2, 3) of c₄³ − c₆² = 1728Δ that underlies the equivalence of abc with the modified Szpiro conjecture: abc with exponent η gives max(abs(c₄)³, c₆²) ≪ N^{η/(1 − 5η/6)}, which is N^{6+O(ε)} at η = 1 + ε and blows up as η → 6/5.

## Open questions

1. Lower the additive constants 7.2·10¹² and 2.2·10¹³. They come from the point where ε(N) first falls below 1/5. Can a sharper bound for (log N)^ω/ω! at moderate N, which Baker's form permits, bring the crossing down to N of a few hundred digits?
2. An explicit modified Szpiro inequality from Baker's form, handling the primes 2 and 3, would make ELLCOND's certificates explicit.
3. Is there a natural explicit abc of the form c ≤ K N^η with η < 6/5 that is consistent with the known high-quality abc triples and with a modest K?

## Credits

Explicit abc: A. Baker; its 7/4 consequence: S. Laishram and T. N. Shorey. The bound for ω(N): G. Robin. Chebyshev bound: J. B. Rosser and L. Schoenfeld. Unconditional abc-type bound: C. L. Stewart and K. Yu. Brocard's equation: H. Brocard, S. Ramanujan; abc and Brocard: M. Overholt; general A: A. Dąbrowski; search to 10⁹: B. Berndt and W. Galway. Hall's conjecture: M. Hall; modified Szpiro: J. Oesterlé, L. Szpiro.
