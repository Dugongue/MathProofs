# Cantorvals from geometric subsequences (Głąb–Prus-Wiśniowski Problem 6)

Scope: Kakeya R^3 consequences, Fourier restriction and sum-product are saturated by specialists (about 60 arXiv papers in 2025-26 on Kakeya alone), so I moved to a less-explored corner of real analysis: **achievement sets of series** (sets of subsums). The source is the open-problem survey by Głąb and Prus-Wiśniowski, *Achievement sets: current results and open problems*, arXiv 2512.17285 (Dec 2025, Real Anal. Exchange). The fresh tool is Nowakowski's Cantorval criterion, arXiv 2512.17761 (Dec 2025). K0: no hit in `research/` or the MathProofs clone. One external hit: the unsolved-science catalog record ARXM-30078, where someone disproved Problems 9, 24 and 32 of the same survey. Those are avoided here.

## Results

| # | Result | Status | Headline? |
|---|---|---|---|
| 1 | Survey Problem 6: every geometric sequence (q^n) with q in (q_1, 1), q_1 = 0.6823 (real root of q^3+q-1), has a subsequence whose achievement set is a Cantorval. The subsequence is explicit and periodic. | **PARTIAL** (PROVED on (q_1,1), using Nowakowski Thm 3.1 as a cited black box). Separately, **q = 3/4 is PROVED self-contained** with an exact integer C++ certificate. Open on (1/2, q_1]. | Borderline below #30. It answers a named survey problem on a range only, in a niche area. |
| 2 | Survey Problem 13: the constant 3 in "lim 3^n r_n = 0 implies E(x)+E(x) is a measure-zero Cantor set" cannot be lowered. | **PROVED (negative answer)**, but trivial. | No |
| - | Survey Problem 9 as literally stated is false (k=(2,2,2), n=4). | KILLED (already disproved upstream, ARXM-30078) | No |

## 1. Problem 6 (Głąb–Prus-Wiśniowski 2025, Problem 6)

**Source question.** "Does every geometric sequence (q^n), q in (1/2,1), contain a subsequence (q^{n_k}) such that E(q^{n_k}) is a Cantorval?" ([arXiv 2512.17285](https://arxiv.org/abs/2512.17285), §1, Problem 6). The survey states that the answer is unknown even for geometric sequences. The general version is Problem 5. The 2026 arXiv papers resolving Problems 4, 21 and 22 do not touch it.

Notation: for a decreasing summable positive sequence a, r_n = sum_{i>n} a_i. Two classical facts are used. **Kakeya:** E(a) is a finite union of intervals iff a_n <= r_n for almost all n. **Guthrie–Nymann trichotomy:** E(a) is a finite union of intervals, a Cantor set, or a Cantorval. So nonempty interior together with infinitely many a_n > r_n gives a Cantorval.

**Theorem A.** Let q in (q_1, 1), β = 1/q, y = β^2 - β, T_0 = max(y, 1-y). Pick an integer s >= 2 with t := q^s/(1-q) in (T_0, 1). For all sufficiently large P, the subsequence of (q^n) indexed by
X_P = { n >= s : n mod P ∈ {0, s, s+1, ..., P-1} }
(so the exponents 1, ..., s-1 are omitted in every period) has a Cantorval achievement set.

*Existence of s.* For β < φ we have y < 1. Next, y < q ⟺ β^3 - β^2 - 1 < 0 ⟺ q^3 + q - 1 > 0 ⟺ q > q_1. Also 1 - y < q ⟺ (β-1)^2(β+1) > 0, which always holds. So T_0 < q, and the open interval (T_0, 1) has multiplicative width > 1/q. It therefore contains a point of the progression q^s/(1-q). Since q/(1-q) > 1, that point has s >= 2.

*Exact quantities.* Put Q = q^P, R = P - s >= 2 and u_p = q^{pP}. The pivot q^{pP} has remainder u_p·τ, where
τ = t - Q/(1-q) + Q(1 + t - Q/(1-q))/(1-Q) → t as P → ∞.
The run element q^{pP-j} (1 <= j <= R) has δ = r - a = u_p(f_j + τ), where f_j = 1 + β + ... + β^{j-1} - β^j. The f_j increase, since f_{j+1} - f_j = β^j(2-β) > 0, and
f_1 = 1-β,  f_2 = 1-y,  f_3 = 2 - (β-1)^2(β+1).
Since β^2 - β - 1 < 0, we get β - 1 < y and (β-1)^2(β+1) < y.

Choose P with (i) τ ∈ (T_0, 1) and (ii) τ - T_0 > 2Q/(1-Q). Then the pivots are exactly the indices with a_n > r_n, because τ < 1. These violations are isolated, since every run element has δ >= u_p(τ - (β-1)) > 0. The first term is not a violation.

*Proof (Nowakowski's Star Procedure, arXiv 2512.17761 Thm 3.1, case m_n = 1).* At violation k with unit u, every list item M must satisfy either (α) u < M < 2r_k = 2uτ, or (β) M > 2u. The procedure also needs (γ) δ_{k-1} > 0. The next list consists of the left-hand sides M-u and 2uτ-M from (α), M-2u from (β), δ_{k-1} from (γ), and the new run δ's for j >= 2.
- j=2: δ = u(1-y+τ). This satisfies (α), since τ > y and τ > 1-y. Its outputs are u(τ-y) and u(τ-1+y), both >= u(τ-T_0).
- j>=3: δ >= u(f_3+τ) > 2u, so (β) holds. The output is >= u(τ-y).
- (γ): δ_{k-1} = u(τ-β+1) > 0.
- Induction: an item born at stage m has value >= (τ-T_0)u_m - 2 sum_{m<p<n} u_p at stage n. By (ii) this is > 2 sum_{p>=n} u_p >= 2u_n, so (β) holds and the bound propagates.
So the procedure never breaks, and Thm 3.1 gives a Cantorval. ∎

- The pivot violates Kakeya in every period.
- 126 consecutive level-1 digits d_0 = 3^11/4^11 < ... < d_N = 3272724/4^11 have every gap g satisfying g(4^12 - 3^12) <= 3^12(d_N - d_0). This is the IFS covering condition for J = [d_0, d_N]/(1-Q), which gives J ⊆ D + QJ ⊆ E.

So E ⊇ [0.04362, 0.80580]. By Kakeya and the trichotomy, it is a Cantorval. This case does not depend on Nowakowski.

**Evidence below q_1 (not proof).** Floating-point level-1 certificates (`chain.cpp`) find interiors for the same pattern at q = 0.63 and 0.65 (s=3, P=17) and at q = 0.67 (s=3, P=12). Nothing was found at q <= 0.62 for any tested pattern at levels 1 and 2.

**Assessment.** It is a named problem from a 2025 survey, answered on an explicit range with an explicit periodic construction, and it carries the 2025 Cantorval criterion to a question it has not been applied to. It does not resolve the whole problem. The q → 1/2 regime is the heart of it and remains open, so it is not a sharp full answer.

**Ammunition / no-gos.**
1. If x has infinitely many Kakeya violations, then no infinite subsequence of x has an interval achievement set, because tails dominate. So interior can never be inherited from a sub-achievement set.
2. Newhouse thickness applied to complementary subsequences proves too much: by Astels, the sum is an interval. Thickness only helps on non-achievable thick subsets.
3. Star Procedure barrier: for q <= 1/φ, an m_n = 1 gadget with a run before the pivot needs β(β-1) < 1, so it is impossible. With q near 1/2, single omissions create violation blocks of length about log_2(1/(2-β)), and (γ) fails. Dimension forces kept density >= log β / log 2 → 1. So q ∈ (1/2, 1/φ] needs a "many overlaps cover one gap" criterion, which Nowakowski also flags as missing. A self-contained middle-gap lemma for subsums of 1, q, ..., q^{R-1} is blocked by golden-mean-type q, where gaps equal to the smallest digit recur (Erdős–Komornik spectrum).
4. Closing the window (1/φ, q_1] needs finer tail tuning, for example tails with isolated internal omissions, valid when q^2 > 1-q. I sketched this, but not to the end.

## 2. Problem 13 (same survey)

Theorem 12 there says: if lim 3^n r_n^x = 0, then E(x)+E(x) is a Cantor set of measure zero. The survey asks whether 3 can be replaced by a smaller number. **No.** Given c < 3, pick λ ∈ (1/3, min(1/2, 1/c)) and set x_n = (1-λ)λ^{n-1}, so r_n = λ^n. Then:
- x is fast convergent, since λ < 1/2.
- c^n r_n = (cλ)^n → 0.
- E(x)+E(x) is the achievement set of the doubled sequence. Kakeya's interval condition for the second copy is x_n <= 2r_n ⟺ λ >= 1/3, so E(x)+E(x) = [0,2], an interval.

The same example (y = x) answers the two-sequence version. λ = 1/3 shows the constant 3 is exactly the boundary. The proof is trivial and does not rank.

