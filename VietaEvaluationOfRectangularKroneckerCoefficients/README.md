# Vieta evaluation of rectangular Kronecker coefficients and Lucas saturation holes

Status: informal, for review. Crossover of V. Nwabuisi, hexagon:2612.02414v2 (§8 open problems), with D. Ganz, hexagon:2612.02507 (repository folder KroneckerTilings). Novelty checked against those two papers only; wider literature not searched.

**Correction (prior work).** The Vieta moves (x, y) → (x, kx − y) used below are the classical Sato–Kimura castling transform, and Q_k + k² is its castling invariant. G_k(x, y; s, t) is the dimension of the degree-xyst SL×SL×SL invariants of ℂ^{xs}⊗ℂ^k⊗ℂ^{ys}. The existence (positive versus zero) parts of Theorem 1, the rank-inequality zeros behind Theorem 3, and Nwabuisi's §8.5 identity F(a, c) are already in M. Bryan, Z. Reichstein and M. Van Raamsdonk, arXiv:1708.01645 (Theorem 1.2, Corollary 7.1). What remains new here is the exact value of the coefficient in every degree (Theorem 1 as an evaluation, independent of s and t), the closed form [t even] of Theorem 2, the Lucas-period stretching function [m even] of Theorem 4, and Proposition 5. The follow-up package CastlingAndSaturationHolesForRectangularKroneckerCoefficients works this out and explains the Lucas holes as the castling orbit of the degree-12 invariant of 2×3×3 tensors.

Sources: V. Nwabuisi, "All character-table row sums and almost all Kronecker coefficients are in #P", hexagon:2612.02414v2 (cited below as [N]). D. Ganz, "Relabeling three-way tables and counting Kronecker coefficients", hexagon:2612.02507 (cited as [G]). Repository folders: KroneckerTilings, AtlasCounting.

## Headline

For every pair of rectangles λ, ν of size n and every middle label μ = ((n/k)^k) with k equal rows, write the pair uniquely as λ = ((yt)^{xs}), ν = ((xt)^{ys}) with gcd(x, y) = 1. Whenever Q_k(x, y) = x² − kxy + y² > 0, the Kronecker coefficient is g(λ, μ, ν) = [Q_k(x, y) = 1], whatever s and t are (Theorem 1). For k = 2 this evaluates g(λ, (n/2, n/2), ν) for every pair of distinct rectangles. It contains the identity F(a, c) = 1_{(c−a) | a} of [N, §8.5] as the special case ν = λ′.

The same invariant shows that every zero produced by rectangular complementation and the rank inequality has side product L_λL_μL_ν > n²/2, and > 0.87 n² when k ≥ 3 (Theorem 3). So the bound 1/2 on the best constant in [N, Conjecture 8.1] is exactly what this mechanism can give. The region Q_3 < 0 contains genuine holes: one orbit of them is an infinite Lucas-number family of triples whose stretching function is g(mλ, mμ, mν) = [m even] (Theorem 4).

## New results

| # | Statement (short) | Status |
|---|---|---|
| 1 | Vieta evaluation: for rectangles λ = ((yt)^{xs}), ν = ((xt)^{ys}) with gcd(x,y)=1, μ = ((xyst/k)^k), and Q_k(x,y) > 0: g = [Q_k(x,y) = 1], independent of s, t. For k = 2 this gives g(λ,(n/2,n/2),ν) = [y = x+1] for all λ ≠ ν | PROVED |
| 2 | Diagonal two-row case: g(R, R, (m−k, k)) = p_k(R) − p_{k−1}(R) for a rectangle R, k ≤ m/2. In particular g((2t)^3, (2t)^3, (3t, 3t)) = [t even] | PROVED (first part classical, proof included) |
| 3 | Mechanism bound: every rectangle-family zero obtained by rectangular complementation from the rank inequality has side product > (y/x)·n²/k > n²/2; for k ≥ 3 it exceeds ((3+√5)/6)·n² ≈ 0.873 n². The constant 1/2 of [N, §8.5] is the infimum, approached only for k = 2 | PROVED |
| 4 | Lucas holes: with (x_j, y_j) = (L_{2j}, L_{2j+2}) (even-index Lucas numbers 2, 3, 7, 18, 47, …), λ_j = ((y_j)^{x_j}), ν_j = λ_j′, μ_j = ((x_j y_j/3)^3): g(mλ_j, mμ_j, mν_j) = [m even] for all j ≥ 0, m ≥ 1. These are saturation failures in the region Q_3 < 0, which complementation cannot reach from the rank inequality | PROVED |
| 5 | Z_n (number of ordered vanishing triples, [N, §8.7]) satisfies Z_n ≥ p(n)^{1+√2−o(1)} | PROVED (elementary). Whether Z_n exceeds the exponent 2+1/√2 at which [N] notes that Cartesian domains are excluded: OPEN |
| 6 | Audit of the checkable claims in [N, §8]: the 65% plethysm figure, the Figure 15 counts, the F(a,c) identity, and the arguments of §8.7 and §8.8 | CONFIRMED; no errors found |

### Preliminaries

Write g(λ, μ, ν) for the Kronecker coefficient. It is symmetric in its three arguments and unchanged when two arguments are conjugated. p_j(R) denotes the number of partitions of j whose diagram fits inside the rectangle R. L_λ = max(λ_1, λ′_1).

**(P1) GL form and rank inequality.** If ℓ(λ) ≤ p and ℓ(μ) ≤ q, then g(λ, μ, ν) is the multiplicity of V_λ(ℂ^p) ⊗ V_μ(ℂ^q) in the restriction of V_ν(ℂ^p ⊗ ℂ^q) to GL_p × GL_q. Here V_ν(ℂ^{pq}) = 0 when ℓ(ν) > pq. This is the specialisation of s_ν(xy) = Σ g(λ,μ,ν) s_λ(x) s_μ(y) to p and q variables. In particular g(λ, μ, ν) = 0 if ℓ(ν) > ℓ(λ)ℓ(μ).

**(P2) Rectangular complementation** (the statement [N] cites as [BOR15]; a proof is included so that the argument is self-contained). Let p, q, w ≥ 1. Suppose λ fits inside the rectangle with p rows of length qw, μ fits inside q rows of length pw, and ν fits inside pq rows of length w. Put λ^c = (qw − λ_p, …, qw − λ_1), μ^c = (pw − μ_q, …, pw − μ_1) and ν^c = (w − ν_{pq}, …, w − ν_1). Then g(λ, μ, ν) = g(λ^c, μ^c, ν^c), and all three complements have size pqw − n.

*Proof.* As GL_{pq}-modules, V_ν^* ⊗ det^w ≅ V_{ν^c}. The determinant restricts as det(A ⊗ B) = det(A)^q det(B)^p. Hence V_{ν^c} restricted to GL_p × GL_q is (V_ν↓)^* ⊗ det_p^{qw} ⊗ det_q^{pw}. The multiplicity of V_λ ⊗ V_μ in V_ν↓ equals that of its dual twisted by the same characters, (V_λ^* ⊗ det_p^{qw}) ⊗ (V_μ^* ⊗ det_q^{pw}) = V_{λ^c}(ℂ^p) ⊗ V_{μ^c}(ℂ^q), in V_{ν^c}↓. By (P1) this is g(λ^c, μ^c, ν^c). ∎

**(P3) Normal form of a rectangle pair.** Let λ = (c^a) and ν = (e^f) be rectangles with ac = ef = n. Write f/a = y/x in lowest terms. From ay = fx and gcd(x, y) = 1 we get x | a. Put s = a/x = f/y. Since c/e = f/a = y/x, also t = e/x = c/y is an integer. Hence λ = ((yt)^{xs}) and ν = ((xt)^{ys}) with n = xyst. The representation is unique. Note that λ = ν exactly when x = y = 1, and ν = λ′ exactly when s = t.

For k | n define G_k(x, y; s, t) = g(((yt)^{xs}), ((n/k)^k), ((xt)^{ys})).

### Theorem 1 (Vieta evaluation)

Let k ≥ 2, x, y, s, t ≥ 1, gcd(x, y) = 1, k | xyst and Q_k(x, y) = x² − kxy + y². Then:

(i) G_k(x, y; s, t) = G_k(y, x; s, t).
(ii) G_k(x, y; s, t) = 0 if y > kx, and G_k = 1 if y = kx.
(iii) If 0 < y < kx, then G_k(x, y; s, t) = G_k(x, kx − y; s, t), and Q_k(x, kx − y) = Q_k(x, y).
(iv) If Q_k(x, y) > 0, then G_k(x, y; s, t) = 1 when Q_k(x, y) = 1 and G_k(x, y; s, t) = 0 otherwise, for all s and t.

For k = 2, Q_2 = (y − x)². Hence for distinct rectangles λ, ν of even size n,

  g(λ, (n/2, n/2), ν) = 1 if y = x + 1, and 0 otherwise,

where y/x is the ratio of the larger to the smaller number of rows, in lowest terms. The case λ = ν (x = y = 1) is Theorem 2.

*Proof.* (i) Exchange λ and ν. The form ((Yt)^{Xs}), ((Xt)^{Ys}) is preserved with (X, Y) = (y, x).

(ii) If y > kx, then ℓ(ν) = ys > k·xs = ℓ(μ)ℓ(λ), so G_k = 0 by (P1). If y = kx, coprimality forces x = 1 and y = k. Apply (P2) with p = s, q = k and w = t. All three labels fill their rectangles exactly, so the complements are empty and G_k = g(∅, ∅, ∅) = 1.

(iii) Apply (P2) with p = xs, q = k and w = xt. The hypotheses are λ_1 = yt ≤ kxt, μ_1 = xyst/k ≤ x²st, ν_1 = xt ≤ xt and ℓ(ν) = ys ≤ kxs. Each of them is equivalent to y ≤ kx or trivial. The complements are λ^c = (((kx − y)t)^{xs}), μ^c = ((x(kx − y)st/k)^k) and ν^c = ((xt)^{(kx−y)s}). This is the triple of G_k(x, kx − y; s, t). Expanding gives Q_k(x, kx − y) = x² − kx(kx − y) + (kx − y)² = Q_k(x, y). Also gcd(x, kx − y) = gcd(x, y) = 1.

(iv) By (i) assume x ≤ y. Coprimality and k ≥ 2 exclude x = y, because Q_k(1, 1) = 2 − k ≤ 0. Let θ_k = (k + √(k² − 4))/2 be the larger root of z² − kz + 1. Then Q_k(x, y) > 0 with x < y means y > θ_k x.

- If y ≥ kx, (ii) settles the value.
- Otherwise y′ = kx − y satisfies 0 < y′ < (k − θ_k)x = x/θ_k ≤ x. Move by (iii) to (x, y′), and then by (i) to (y′, x). The new pair is coprime, has the same Q_k > 0, and has strictly smaller maximum.

So after finitely many steps the process reaches a terminal pair (X, Y) with Y ≥ kX.

- If Y = kX, coprimality gives X = 1 and Q_k = 1.
- If Y > kX, then Q_k = X² + Y(Y − kX) ≥ 1 + Y > 1.

Since Q_k is invariant, the terminal value is 1 exactly when Q_k(x, y) = 1. ∎

*Corollary 1.1 (the identity of [N, §8.5], restated).* For a < c with ac even, F(a, c) := g((c^a), ((ac/2)^2), (a^c)) equals 1 if c − a = gcd(a, c) and 0 otherwise. This is equivalent to [N]'s 1_{(c−a) | a}. Here ν = λ′, so s = t = gcd(a, c) and y − x = (c − a)/gcd(a, c).

*Corollary 1.2 (the coprime solutions).* The coprime pairs with Q_k = 1 are the consecutive terms (u_j, u_{j+1}) of the sequence u_0 = 0, u_1 = 1, u_{j+1} = k u_j − u_{j−1}. For k = 3 these are the even-index Fibonacci numbers 1, 3, 8, 21, 55, …. Thus G_3(x, y) = 1 when y/x ∈ {3, 8/3, 21/8, …}. G_3(x, y) = 0 for every other coprime pair with y > φ²x, where φ² = (3 + √5)/2.

### Theorem 2 (two-row label in the tensor square of a rectangle)

For a rectangle R of size m and 0 ≤ k ≤ m/2, g(R, R, (m − k, k)) = p_k(R) − p_{k−1}(R). In particular, for t ≥ 1,

  g((2t)^3, (2t)^3, (3t, 3t)) = 1 if t is even, and 0 if t is odd.

*Proof.* By Young's rule χ^{(m−k,k)} = π_k − π_{k−1}, where π_k is the permutation character on k-subsets. Restricting to S_{m−k} × S_k gives ⟨χ^Rχ^R, π_k⟩ = Σ_{α⊢m−k, β⊢k} (c^R_{αβ})². For a rectangle, c^R_{αβ} ∈ {0, 1}, and it equals 1 exactly when α ⊆ R and β is the 180° complement of α in R. So the sum is p_{m−k}(R) = p_k(R). This is the formula used by Pak and Panova; the proof is included for completeness.

For R = 3 × 2t and k = 3t, partitions into at most three parts give p_j(R) = P_3(j) − Σ_{i=0}^{j−2t−1}(⌊i/2⌋ + 1) for 2t ≤ j ≤ 4t + 2. Here P_3 counts partitions into at most three parts: when the largest part exceeds 2t, the other two parts are automatically no larger. Also P_3(j) − P_3(j − 1) counts the solutions of 2u + 3v = j. Hence

  D = p_{3t} − p_{3t−1} = #{2u + 3v = 3t} − (⌊(t − 1)/2⌋ + 1) = (⌊t/2⌋ + 1) − (⌊(t−1)/2⌋ + 1) = [t even]. ∎

### Theorem 3 (what complementation can certify)

Call a zero of G_k *complementation-certified* if a chain of the moves (i) and (iii) of Theorem 1 takes it to a pair with y > kx. Every such zero has

  L_λL_μL_ν > θ_k · n²/k,

where θ_2 = 1 and θ_k/k ≥ (3 + √5)/6 ≈ 0.873 for k ≥ 3. The infimum of L_λL_μL_ν/n² over all certified zeros, over all k, is exactly 1/2. It is approached only by k = 2 and only with y/x → 1, which is [N]'s family a = 3r + 1, c = a + 3.

*Proof.* By invariance, a certified zero has Q_k(x, y) = Q_k(terminal) > 0. With x < y this means y > θ_k x. For any rectangles, L_λ ≥ yt, L_ν ≥ ys and L_μ ≥ n/k. Hence L_λL_μL_ν ≥ y²st·n/k = (y/x)·n²/k > θ_k n²/k. For k = 2 the ratio is y/(2x) when s = t, and the family x = 3r + 1, y = x + 3 drives it to 1/2. ∎

*Remark.* Theorems 1 and 3 explain the constant 1/2 in [N, §8.5]. To find zeros below n²/2 one must look in the region Q_k ≤ 0 with k ≥ 3, where the values are genuine Kronecker coefficients that complementation does not reduce. Theorem 4 shows that this region does contain holes, but the ones found sit at ratio ≈ (3 + √5)/6.

### Theorem 4 (an infinite family of Lucas holes)

Let L_i denote the Lucas numbers (2, 1, 3, 4, 7, 11, 18, 29, 47, …) and put (x_j, y_j) = (L_{2j}, L_{2j+2}): (2, 3), (3, 7), (7, 18), (18, 47), …. For t ≥ 1,

  G_3(x_j, y_j; 1, t) = g(((y_j t)^{x_j}), ((x_j y_j t/3)^3), ((x_j t)^{y_j})) = [t even].

Since the triple at t = m is m times the triple at t = 1, this says that the stretching function of the triple (λ_j, μ_j, ν_j) = ((y_j^{x_j}), ((x_j y_j/3)^3), (x_j^{y_j})) is exactly m ↦ [m even]. In each of these triples ν_j = λ_j′, and λ_j has aspect ratio tending to φ².

*Proof.* Divisibility: L_{2j} ≡ 0 (mod 3) for odd j, so x_j y_j ≡ 0 (mod 3) for every j. The even-index Lucas numbers satisfy L_{2j+4} = 3L_{2j+2} − L_{2j}. So (x_{j+1}, y_{j+1}) = (y_j, 3y_j − x_j), and Theorem 1(i) and (iii) give G_3(x_{j+1}, y_{j+1}) = G_3(y_j, x_j) = G_3(x_j, y_j). The moves need y ≤ 3x at the pair (y_j, x_j), which holds. By induction it remains to compute G_3(2, 3; 1, t) = g(((3t)^2), (2t)^3, (2t)^3). Conjugating the first two labels and using symmetry, this is g((2t)^3, (2t)^3, (3t, 3t)) (conjugating the first and third gives the same). Theorem 2 gives [t even]. ∎

*Remark.* Q_3 = −5 on this orbit, so Theorem 3 shows these zeros are not obtained from the rank inequality by complementation. g = 0 at m = 1 and g = 1 at m = 2 makes each triple a saturation failure. The two-row analogue (k = 2) has no such holes off the diagonal, by Theorem 1.

### Proposition 5 (a lower bound for Z_n)

Let Z_n be the number of ordered triples of partitions of n with g = 0. Then Z_n ≥ p(n)^{1+√2−o(1)}.

*Proof.* Dvir's theorem [N, Dvi93] gives max{ν_1 : g(λ, μ, ν) ≠ 0} = |λ ∩ μ|, so g ≠ 0 forces λ_1 ≤ |μ ∩ ν|. If ν_1 = n − t, then |μ ∩ ν| ≤ μ_1 + t. Take any μ with μ_1 ≤ √n log n, which is a (1 − o(1)) fraction of P_n. Take ν = (n − t, ·) and λ = (n − u, ·) with t, u ≤ n/2 and u + t < n − √n log n. All such triples vanish. Counting gives at least (1 − o(1)) p(n) · p(⌊n/2⌋ − √n log n)² = p(n)^{1+√2−o(1)}. ∎

The exponent 1 + √2 ≈ 2.414 is below 2 + 1/√2 ≈ 2.707, the omission exponent that [N, §8.7] proves for any density-one positive cube. So this bound does not decide [N]'s alternative "if Z_n has a smaller entropy exponent, optimal counting requires a joint domain".

### Result 6 (audit of [N, §8])

- §8.3: "At N = 24, about 65% of the shapes λ with L ≤ 9 and ℓ(λ) ≤ 8 have [s_λ]h_8[h_3] = 0". Exact count: 323 of 495 shapes, 65.25%. Confirmed.
- Figure 15 (μ = (4,3,2,2,1), n = 12): 4767 positive entries, 1098 zeros explained by Dvir inequalities (914 in the two caps of the pair and 184 others), and 64 remaining zeros. Recomputed exactly; all four numbers confirmed. The example g((6,6), μ, (2^6)) = 0 is confirmed.
- §8.5: the identity F(a, c) = 1_{(c−a) | a} is re-derived (Corollary 1.1) and confirmed numerically (F(4,5) = 1, F(4,6) = 1, F(4,7) = 0). The rank-inequality zeros at n = m³ are correct.
- §8.7: the cube-omission argument (Dvir with μ_1 = o(n), λ_1 > (n + μ_1)/2, giving p(n)^{1/√2−o(1)} omitted labels) is correct.
- §8.8: the interchange obstruction is correct. If every g_+ − g_− were ≥ 0, then σ ↦ χ^λ(σ²) would be a character whose value at a transposition equals its degree. That makes it trivial, so every square, and hence every 3-cycle, acts trivially; A_n then acts trivially and f^λ = 1.

## What is new relative to the sources

(See the correction at the top: existence statements, castling moves and the F(a, c) identity are in Bryan–Reichstein–Van Raamsdonk, arXiv:1708.01645. The lines below compare only against [N] and [G].)

- **Theorem 1.** [N] evaluates the single family ν = λ′, μ = (n/2, n/2). [G] has no rectangle evaluation of this kind. New: the evaluation for all rectangle pairs and every equal-row middle label throughout Q_k > 0, through the invariant Q_k. For k = 2 this covers all distinct rectangle pairs.
- **Theorem 2.** The first part is classical (Pak–Panova). The closed form [t even] for the 3 × 2t box is our computation.
- **Theorem 3.** [N] gives zeros at ratio 1/2 and conjectures a positive constant. New: complementation together with the rank inequality can never certify a zero below n²/2. So any improvement of 1/2 must come from holes in Q_k ≤ 0.
- **Theorem 4.** Neither source has it. New: an infinite family of Kronecker saturation failures with a three-row label and stretching function [m even], generated from one hole by the Vieta moves.
- **Proposition 5.** [N] bounds cube omissions and asks for the size of Z_n. New: an explicit lower bound for Z_n.
- **Result 6.** Confirms [N]'s finite claims. AtlasCounting (an exact finite rule: rooted kernel-echelon graphs on three-way tables, the table-model counterpart of [G, Theorem 14.7]) agrees with [N] wherever they overlap, since both count g. AtlasCounting gives no size bound, and [G, Theorems 14.3 and 14.5] give large supports on square margins, which lie inside [N]'s product window. On that window [N] supplies polynomial witnesses that AtlasCounting does not. AtlasCounting's growth statistic (its Theorem 2, first-row extension) and its semigroup excess (Theorem 3) do not conflict with any result of [N].

## Errors or gaps found in the sources

- No mathematical errors were found in [N, §8], and its finite claims check out exactly.
- One point of reading, not an error. In our text copy of [N, §8.5] the inequality sign in "the hook bound f^λf^μf^ν/n! … (n!)²/(L_λL_μL_ν)^n" is lost. It must be read as ≥, matching f^λ ≥ n!/L_λ^n in [N, §3] (arithmetic–geometric mean on hook lengths). Read as ≤ it fails for λ = μ = ν = (n).
- A pitfall in small data. For rectangles R with 2 to 4 rows and at most 20 columns, g(R, R, (n/2, n/2)) vanishes exactly when n ≡ 2 (mod 4). This is false in general: g = 5 for R = 10^9 (n = 90). It agrees with Pak–Panova strict unimodality.

## Enumeration-only data

All computed with exact modular character sums (prime 2^61 − 1, values below the prime), C++.

- Theorem 1, k = 2: all 216 off-diagonal rectangle pairs with n ≤ 36 match [y = x + 1]. Further checks at larger n: (10^4) vs (8^5) gives 1 at n = 40; (6^8) vs (4^{12}) gives 1 at n = 48; (14^4) vs (8^7) gives 0 at n = 56.
- k = 3, with F_3(a, c) = g((c^a), ((ac/3)^3), (a^c)): F_3(3,4) = 1, F_3(3,5) = 1, F_3(4,6) = 4, F_3(3,3) = 1, F_3(5,6) = 5, F_3(6,6) = 58, F_3(3,7) = 0, F_3(3,8) = 1. The Lucas case t = 2, g((14^3), (14^3), (6^7)) = 1, is confirmed at n = 42. In the search over the reduced region x ≤ y ≤ 3x/2 with n ≤ 40, the only zeros with two or more rows were (x, y) = (2, 3) with s = 1 or t = 1 and the other parameter odd, exactly as Theorem 2 predicts.
- Smallest side-product ratios of zeros at small n: 0.4444 at n = 9 and n = 12, and 0.3125 at n = 16 (for (5,5,2,2,2), (4^4), (4^4)). These are pre-asymptotic: [N, Theorem 1.2] excludes all zeros below c_0 n^{5/3} for large n.
- Z_n variational heuristic, using Dvir's bound λ_1 > |μ ∩ ν| with entropies of shapes of bounded width:
  - box-overlap version: exponent ≈ 2.26;
  - true-overlap version on a partial grid: ≥ 2.428, slightly above 1 + √2.
  - Both are well below 2 + 1/√2.

## Open questions

1. Evaluate G_k in the region Q_k ≤ 0 (k ≥ 3), the "reduced" pairs x ≤ y ≤ kx/2. Are the Lucas holes of Theorem 4 the only zeros there with k = 3, s = 1?
2. Is there, for large n, a zero with L_λL_μL_ν < n²/2? By Theorem 3 it would have to be a hole outside the reach of complementation.
3. The entropy exponent of Z_n. Lower bound 1 + √2 (Proposition 5), and probably about 2.43 using Dvir zeros alone. Is it below 2 + 1/√2, which would make Cartesian optimal counting impossible by [N, §8.7]?
4. [G]'s central question, a uniform #P verifier for all triples, is unchanged. The new families of Theorems 1 and 4 have 0/1 values computable by the Euclid-type algorithm, so they add to the covered regimes, but they have density zero.
