# Four-rich lines over finite fields: Erdős Problem #101 fails in every characteristic p > 0

Status: informal, not independently audited.

## Question

Erdős Problem #101 (open, $100): if n points in the real plane have no five on a line, is the number t₄ of lines containing exactly four of them o(n²)? The trivial bound is t₄ ≤ n(n−1)/12, since a 4-point line uses 6 pairs. The best real lower bound is n^{2−O(1/√log n)} (Solymosi–Stojaković, arXiv 1107.0327, Theorem 1).

We ask the same question over finite fields, where ordering and topology are absent, and compute the answer exactly for explicit sets.

## Results

Throughout, t_k(P) is the number of lines meeting P in exactly k points.

| | Statement | Status |
|---|---|---|
| Thm 1 | **Quartic graph, odd q.** Let q be odd and P = {(x, x⁴) : x ∈ F_q} ⊂ AG(2, q), so n = q. No five points of P are collinear and t₄(P) equals (q² − 1)/24 if p ≥ 5 and −2 is a non-square in F_q; (q − 1)(q − 11)/24 if p ≥ 5 and −2 is a square; (q − 1)(q − 3)/24 if p = 3. In particular t₄ = n²/24 + O(n). | proved (elementary, exact) |
| Thm 2 | **Characteristic 2.** For q = 4^m, P = {(x, x⁴) : x ∈ F_q} meets every line in 0, 1 or 4 points. So P has no 5 collinear and every pair lies on a 4-point line: t₄ = n(n−1)/12, the trivial maximum, and there are no ordinary lines. P is an embedded affine space AG(m, 4). | proved (elementary; almost certainly folklore) |
| Thm 3 | **Characteristic 3.** For q = 3^m, m ≥ 2, the n = (3^m − 1)/2 points [x : x³ : x⁹] (x ∈ F_q^*, up to sign) of PG(2, q) meet every line in 0, 1 or 4 points. Again t₄ = n(n−1)/12 and there are no ordinary lines. The set is a scattered F₃-linear set, an embedded PG(m−1, 3). | proved (elementary; known type of construction) |
| Thm 4 | **General prime power r**, q = r^m: the affine graph of x^r is an embedded AG(m, r) (every line meets it in 0, 1 or r points), and the projective set [x : x^r : x^{r²}] is an embedded PG(m−1, r) (0, 1 or r+1 points). | proved |
| Thm 5 | **Cubic graph, orchard.** For p ≥ 5, P = {(x, x³)} ⊂ AG(2, q) has exactly t₃ = (q−1)(q−2)/6 three-point lines, t₂ = q − 1 ordinary lines and no 4 collinear. Here (q−1)(q−2)/6 = ⌊n(n−3)/6⌋ + 1, which is exactly the Green–Tao maximum for the real orchard problem. | proved (exact) |
| Cor 6 | The finite-field version of #101 is false in every characteristic: t₄ ≥ n²/24 − O(n) for p ≥ 5 and t₄ = n(n−1)/12 (best possible) for p = 2, 3. Any proof of #101 must use characteristic 0 (or the order of ℝ). | proved |

**Why the real case is different, in one line.** A 4-subset {a₁, …, a₄} lies on a line y = mx + b of the quartic graph iff p₁ = Σaᵢ = 0 and p₂ = Σaᵢ² = 0. Over ℝ the second equation forces all aᵢ = 0. Over F_q it is a nondegenerate quadric with q² points.

## Relation to projective duality and to the Δ = 3 theorem

- **Duality.** Dualising Thm 1 gives q lines in PG(2, q), no five concurrent, with n²/24 + O(n) quadruple points. Thms 2–3 give arrangements in which every two lines meet at a quadruple point. Thm 5 dualises to arrangements with only double and triple points, exactly n − 1 double points and the real orchard number of triple points.
- **Δ = 3 / Th_∃-completeness.** The faithful realisability theorems (DesarguesForcingAndTheConcurrenceWallAtThree) decide whether a declared incidence pattern is realisable; they say nothing about how many 4-point lines a set may have. The pattern "Steiner system S(2, 4, n), every pair on a declared 4-line" is non-realisable over ℝ and ℂ for n ≥ 5 (Sylvester–Gallai, and Kelly's theorem over ℂ). Thms 2–3 realise it exactly over F_{4^m} and F_{3^m}. So the extremal patterns of #101 behave like the Hesse configuration for 3-point lines: their realisability depends on the characteristic.

## Prior art

- Erdős Problem #101 (erdosproblems.com/101, status open); Solymosi–Stojaković, arXiv 1107.0327, Theorem 1; earlier bounds of Kárteszi, Grünbaum, Ismailescu, Brass and Elkies, as listed there.
- Green–Tao, arXiv 1208.4714, Theorem 1.3 (orchard maximum ⌊n(n−3)/6⌋ + 1 over ℝ for large n).
- Graphs of additive polynomials and scattered linear sets are standard in finite geometry (linear sets, embeddings of PG(m−1, r) into PG(2, r^m)). We claim no novelty for Thms 2–4 beyond pointing out the consequence for #101.
- We did not find the exact count of Thm 1, or the coincidence of Thm 5 with the Green–Tao value, in the sources we checked. Both are short computations.

## Open questions

1. For p ≥ 5, is lim sup t₄/n² over F_q-sets equal to 1/24, or can 1/12 be approached? Neither 4 = p^a nor 4 = p^a + 1 holds, so Thms 2–4 do not apply.
2. Over ℂ the question is as open as over ℝ. Is there a family of complex sets with no 5 collinear and cn² four-point lines?
3. Over F_p, p ≥ 5, is ⌊n(n−3)/6⌋ + 1 the maximum number of 3-point lines (no 4 collinear)? Thm 5 attains it.
4. Heuristically y = x^k gives n²/k! k-point lines for p > k (Chebotarev). Exact counts for k ≥ 5 need the point count of the surface p₁ = … = p_{k−2} = 0.

## Credits

P. Erdős (problem); J. Solymosi and M. Stojaković; B. Green and T. Tao; E. Melchior; L. M. Kelly; finite-geometry literature on linear sets.
