# Multiple reachability for non-diagonalizable linear maps: the plane and dimension nine

Source paper: Dave Goel, "Multiple reachability is decidable for diagonalizable linear maps of the plane and for rotations in every dimension", Hexagon 2612.00955. Background: T. Karimov, E. Kelmendi, J. Ouaknine, J. Worrell, "Multiple reachability in linear dynamical systems", LICS 2025, arXiv 2403.06515 (cited below as KKOW).

## Headline

Goel's Question 4 in Hexagon 2612.00955 asks whether multiple reachability is decidable for a non-diagonalizable M ∈ Q^{2×2} with arbitrary semialgebraic targets. He also writes that, for such M, all three of his problems are open. We settle part of this. Infinite reachability is decidable for every non-diagonalizable planar M, so with Goel's Theorem 1.3 it is decidable for every M ∈ Q^{2×2} (Theorem 1). When the eigenvalue is ±1, two-visit multiple reachability is computably equivalent to deciding whether a planar semialgebraic set contains an integer point, and every m ≥ 2 is at least that hard, already with a target of m parallel lines (Theorem 2). A positive answer to Question 4 at eigenvalue ±1 would therefore decide Hilbert's tenth problem in two unknowns. It would also give a procedure that halts exactly on the badly approximable real algebraic numbers (Corollary 3).

The same two-line idea encodes Diophantine equations in d unknowns in dimension d, so semialgebraic-to-two-hyperplanes multiple reachability is undecidable in dimension 9 (Theorem 4). KKOW's threshold was 10, and Goel lists dimensions 2 to 9 as open.

Goel cares because his paper settles the diagonalizable plane completely and stops exactly at non-diagonalizable maps. These results separate that remaining case into a decidable part (infinite visits) and a part whose difficulty is now pinned down: two visits at eigenvalue ±1 are exactly as hard as integer points in planar semialgebraic sets, so the effective Subspace input that powers his paper cannot settle it alone. They also move the undecidability frontier he quotes from dimension 10 to 9.

## Results

| # | Statement | Source question | Status |
|---|---|---|---|
| 1 | MR_inf is decidable for every non-diagonalizable M ∈ Q^{2×2}, hence (with Goel's Thm 1.3(3)) for every M ∈ Q^{2×2}. For non-diagonalizable M whose eigenvalue λ satisfies \|λ\| ∉ {0,1}, whether x is visited infinitely often depends only on the sign class of x. | Hexagon 2612.00955, Thm 1.3 remark: non-diagonalizable planar M "remains open" | PROVED |
| 2 | For non-diagonalizable M ∈ Q^{2×2} with eigenvalue ±1: OMR_2 and MR_{≥2} are equivalent to ISP_2 (integer points in planar semialgebraic sets). For every m ≥ 2, ISP_2 many-one reduces to MR_{≥m} and to OMR_m with a fixed target of m parallel lines. Upward, OMR_m ≤ ISP_m. | Hexagon 2612.00955, Question 8.1(4) | PROVED |
| 3 | A decision procedure for Question 8.1(4) at eigenvalue ±1 would decide H10 in two unknowns, and would give a uniform procedure that halts exactly on badly approximable real algebraic α. | consequence of 2 | PROVED |
| 4 | For d ≥ 2, H10 over N with d unknowns reduces to MR_{≥d} for the d×d unipotent Jordan block, with the fixed target {x_1 = 0} ∪ {x_1 = 1} and semialgebraic sources. Hence MR_{≥9} is undecidable in dimension 9. | Hexagon 2612.00955, §8: "In dimensions 2 to 9, its decidability ... remains open" | PROVED |
| 5 | Planar non-diagonalizable M with \|λ\| ∉ {0,1}: decidability of MR_{≥m}, OMR_m | Question 8.1(4), remaining case | OPEN (reformulated) |

Throughout, "semialgebraic" means definable over the real algebraic numbers, as in Goel's paper. N = {0,1,2,...}. The problems, for M ∈ Q^{d×d} and semialgebraic S, T, T_1, ..., T_m ⊆ R^d, are the following:

- OMR_m: are there x ∈ S and 0 ≤ n_1 < ... < n_m with M^{n_j}x ∈ T_j?
- MR_{≥m}: is there x ∈ S with #{n : M^n x ∈ T} ≥ m?
- MR_inf: is there x ∈ S with infinitely many such n?

**ISP_k** is the problem: given a semialgebraic Z ⊆ R^k, decide whether Z ∩ Z^k ≠ ∅.

**Normal form.** Let M ∈ Q^{2×2} be non-diagonalizable. Its characteristic polynomial is (t − λ)^2 with λ = tr(M)/2 ∈ Q, and N := M − λI satisfies N ≠ 0 and N^2 = 0. Pick v ∈ Q^2 \ ker N. In the rational basis (Nv, v), M becomes J_λ = [[λ,1],[0,λ]]. Conjugation by P ∈ GL_2(Q) maps semialgebraic sets to semialgebraic sets computably, and M^n x ∈ T ⟺ J_λ^n (P^{-1}x) ∈ P^{-1}T. All statements below are invariant under this conjugation, so we work with J_λ. For λ ≠ 0,

  J_λ^n (x_1, x_2) = λ^n ( x_1 + n x_2/λ , x_2 ).   (∗)

---

### Theorem 1 (PROVED). MR_inf is decidable for every non-diagonalizable M ∈ Q^{2×2}

Suppose |λ| ∉ {0, 1}. Then, for each parity class of times, whether the orbit of x visits T infinitely often depends only on which of the five classes {x_2 > 0}, {x_2 < 0}, {x_2 = 0, x_1 > 0}, {x_2 = 0, x_1 < 0}, {0} contains x.

**Lemma 1.1 (log-scale germs).** Let T* ⊆ (0,∞)^2 be semialgebraic. For K ∈ N put D_K = {(r, Y) : Y > K, r > K, r^K < Y}. Then exactly one of the following holds: (a) D_K ⊆ T* for some K; (b) D_K ∩ T* = ∅ for some K. Given T*, one can decide which. Also, every curve (r(t), Y(t)) with r → ∞, Y → ∞ and log r / log Y → 0 eventually lies in every D_K.

*Proof.* The last sentence is immediate: eventually r > K, Y > K and K log r < log Y.

Apply cylindrical decomposition to T* with Y as the first coordinate (Bochnak–Coste–Roy, *Real Algebraic Geometry*, Thm 2.3.1). It gives Y_0 and continuous semialgebraic functions 0 < e_1 < ... < e_s on (Y_0, ∞) such that each graph {r = e_i(Y)} and each open band between consecutive graphs (including (0, e_1) and (e_s, ∞)) lies over (Y_0, ∞) either inside T* or disjoint from it.

A one-variable semialgebraic function is eventually monotone, so each e_i is either bounded near ∞ or tends to ∞. Because the e_i are ordered, the bounded ones are e_1, ..., e_{i_0} for some i_0. Let e_{i_0+1} be unbounded. Then its inverse is a semialgebraic function on a half-line. Semialgebraic functions of one variable are polynomially bounded (Bochnak–Coste–Roy, §2.6), so e_{i_0+1}^{-1}(s) ≤ s^{N} for large s. Hence e_{i_0+1}(Y) ≥ Y^{1/N} for large Y.

Choose K ≥ N with K > sup e_{i_0}, K > Y_0, and K beyond the threshold where e_{i_0+1}(Y) ≥ Y^{1/N}. Then each point of D_K satisfies e_{i_0}(Y) < K < r < Y^{1/K} ≤ Y^{1/N} ≤ e_{i_0+1}(Y). So D_K lies in one open band, which is inside T* or disjoint from it. If no e_i is unbounded, use the band (e_{i_0}, ∞) and the same argument. If i_0 = 0, use (0, e_1).

To decide which case holds, search K = 1, 2, ... and test both "D_K ⊆ T*" and "D_K ∩ T* = ∅" by Tarski–Seidenberg. One of them succeeds, so the search terminates. ∎

**Proof of Theorem 1.**

*λ = 0.* J_0^n = 0 for n ≥ 2. So MR_inf holds iff S ≠ ∅ and 0 ∈ T, which is decidable.

*λ ≠ 0, splitting by parity.* Put κ = |λ| and, for r ∈ {0,1}, ε_r = sgn(λ)^r. For n ≡ r (mod 2), (∗) gives J_λ^n x = Ψ_{x,r}(n) with

  Ψ_{x,r}(t) := ε_r κ^t (x_1 + t q, x_2), q := x_2/λ.

The orbit visits T infinitely often iff, for some r, infinitely many n ≡ r satisfy Ψ_{x,r}(n) ∈ T. In each case below we show that Ψ_{x,r}(t) is eventually (as t → ∞) in T or eventually outside T. So "infinitely many hits in class r" is equivalent to "the tail of Ψ_{x,r} lies in T".

*κ = 1 (λ = ±1).*
- If x_2 = 0, Ψ is the constant point ε_r(x_1, 0). It is in T or not.
- If x_2 ≠ 0, Ψ runs along the horizontal line y = ε_r x_2, and its x-coordinate tends to σ∞ with σ = sgn(ε_r q). The fiber of T on that line is a finite union of points and intervals, so the tail is in T iff ∃R ∀z (σz ≥ R → (z, ε_r x_2) ∈ T).

These are first-order conditions on x over (R, +, ·, <). So the set of x ∈ S with infinitely many visits is semialgebraic and computable, and its nonemptiness is decidable.

*κ ≠ 1, x_2 = 0.* Then Ψ(t) = ε_r κ^t (x_1, 0) moves along a ray of the x-axis, either to infinity (κ > 1) or to the origin (κ < 1); if x_1 = 0 it is the origin. The intersection of T with the x-axis is a finite union of intervals and points. So the tail is in T or out of T, and this depends only on sgn(ε_r x_1), κ and T. Each case is a Tarski sentence: for example, for κ > 1 and x_1 > 0, "∃R ∀z > R: ε_r(z, 0) ∈ T". For x = 0 the test is "0 ∈ T".

*κ ≠ 1, x_2 ≠ 0.* Write X(t), Y(t) for the coordinates of Ψ(t). Then X = ε_r κ^t (x_1 + tq) and Y = ε_r κ^t x_2. As t → ∞:
- |X|/|Y| = |x_1 + tq|/|x_2| → ∞;
- log|X| / log|Y| → 1;
- eventually sgn X = σ := sgn(ε_r q) and sgn Y = τ := sgn(ε_r x_2).

If κ > 1, put r = |X|/|Y| and Y' = |Y|, and use the semialgebraic bijection (r, Y') ↦ (σ r Y', τ Y') between (0,∞)^2 and the open (σ,τ)-quadrant. Then r → ∞, Y' → ∞, and log r / log Y' = (log|X| − log|Y|)/log|Y| → 0.

If κ < 1, put r = |X|/|Y| and Y' = 1/|Y|, with the bijection (r, Y') ↦ (σ r/Y', τ/Y'). Again r → ∞, Y' → ∞ and log r / log Y' → 0.

Let T* be the preimage of T under the relevant bijection. By Lemma 1.1, the tail of Ψ lies in T iff alternative (a) holds for T*. That alternative depends only on (T, κ ≶ 1, σ, τ), and σ, τ depend only on sgn x_2 and r. This proves the sign-class statement.

The algorithm: for each parity r and each of the five sign classes, decide by Lemma 1.1 or Tarski whether the class gives infinitely many visits. Then decide by Tarski whether S meets one of the classes that do. ∎

Combined with Goel's Theorem 1.3(3), which covers diagonalizable M ∈ Q^{2×2}: **MR_inf is decidable for every M ∈ Q^{2×2}.**

---

### Theorem 2 (PROVED). Eigenvalue ±1: equivalence with ISP_2

Let M ∈ Q^{2×2} be non-diagonalizable with eigenvalue λ ∈ {1, −1}.

(a) For every m ≥ 2 there is a fixed target T^{(m)} (m parallel lines if λ = 1, m parallel half-lines if λ = −1), and a computable map Z ↦ S_Z, such that Z ∩ Z^2 ≠ ∅ ⟺ MR_{≥m}(M, S_Z, T^{(m)}). The same holds for OMR_m with the m lines taken as the ordered targets.

(b) OMR_2(M, S, T_1, T_2) is equivalent to a disjunction of four ISP_2 instances computed from (S, T_1, T_2), and MR_{≥2} is the special case T_1 = T_2. Hence OMR_2 and MR_{≥2} for M are decidable iff ISP_2 is decidable.

(c) For every m, OMR_m(M) reduces to a disjunction of 2^m ISP_m instances.

*Proof.* By the normal form we may take M = J_λ.

*(a), λ = 1.* Then J_1^n (a, b) = (a + nb, b).

Let T^{(m)} = {(x, y) : x ∈ {0, 1, ..., m−1}}. Let Φ(a, b) = (−a/b, 1/b). This is a semialgebraic bijection from {b > 0} onto R × (0, ∞), with inverse (u, v) ↦ (−u/v, 1/v). For x = (a, b) with b > 0 and (u, v) = Φ(x), the orbit meets the line {x = j} exactly when a + nb = j, that is at the single time n = u + jv, if that number is in N.

So the number of visits is #{j < m : u + jv ∈ N}. This equals m iff u ∈ N and v ∈ Z_{≥1}. Indeed, j = 0 and j = 1 give u ∈ N and u + v ∈ N, hence v ∈ Z with v > 0, and the converse is clear. The visit times u < u + v < ... are increasing, so the same set S works for OMR_m with T_j = {x = j − 1}.

Given Z, form the four sets Z_σ = {(u, v) : (σ_1 u, σ_2 (v − 1)) ∈ Z} for σ ∈ {±1}^2. Then Z ∩ Z^2 ≠ ∅ iff some Z_σ meets N × Z_{≥1}. Put S_Z = ∪_σ Φ^{-1}(Z_σ ∩ (R × (0,∞))). The number of visits is a function of the starting point, so MR_{≥m}(J_1, S_Z, T^{(m)}) holds iff Z ∩ Z^2 ≠ ∅.

*(a), λ = −1.* Here J_{−1}^n (x_1, x_2) = (−1)^n (x_1 − n x_2, x_2).

Take sources in {x_2 > 0} and T^{(m)} = {(x, y) : y > 0, x ∈ {0, −1, ..., −(m−1)}}. A visit forces the second coordinate (−1)^n x_2 to be positive, so n = 2k is even, and then the point is (x_1 − 2k x_2, x_2). With a = x_1, b = 2x_2 > 0 and (u, v) = (a/b, 1/b), the line x = −j is reached exactly at k = u + jv. The rest of the argument is the same as for λ = 1, with the bijection (a, b) ↦ (a/b, 1/b).

*(b) and (c).* Write J_λ^n = λ^n(I + (n/λ)N), which is a polynomial in n times the sign λ^n.

For a parity pattern ρ ∈ {0,1}^m and real t, put n_j(t) = 2t_j + ρ_j and A_j(t) = (−1)^{ρ_j}(I + n_j(t) N/λ). Let Z_ρ ⊆ R^m be the set of t = (t_1, ..., t_m) such that n_1(t) ≥ 0, n_1(t) < ... < n_m(t), and some x ∈ S has A_j(t) x ∈ T_j for every j.

Each Z_ρ is semialgebraic: eliminate x by Tarski–Seidenberg. For integer t, A_j(t) = J_λ^{n_j}. So OMR_m holds iff some Z_ρ contains an integer point. For m = 2 this gives four ISP_2 instances, which is (b) together with (a). For general m it gives (c). ∎

The fixed target in (a) is as simple as possible. With a single line, the orbit of a point with b ≠ 0 meets it at most once, so MR_{≥2} is trivial. KKOW (their positive theorem for the plane, part (i)) decide halfplane targets for every planar M. So one additional parallel line already moves the problem to ISP_2.

---

### Corollary 3 (PROVED). What a positive answer at eigenvalue ±1 would decide

Suppose MR_{≥2} were decidable for some non-diagonalizable M ∈ Q^{2×2} with eigenvalue ±1. Then the following hold.

(i) Hilbert's tenth problem in two unknowns would be decidable: given F ∈ Z[u, v], decide whether F(u, v) = 0 has an integer solution. Take Z = {F = 0} in Theorem 2(a). In general this is a long-standing open problem. Decidability is known for curves of genus 0 and 1 (Poulakis; Baker–Coates), and would follow from an effective form of Siegel's theorem.

(ii) There would be an algorithm that, given a real algebraic α (minimal polynomial plus isolating interval) and a rational c > 0, decides whether q‖qα‖ < c for some integer q ≥ 1. Take Z_{α,c} = {(x, y) : x ≥ 1, ∃a (f(a) = 0 ∧ r_1 < a < r_2 ∧ x^2(xa − y)^2 < c^2)}. Running it on c = 1, 1/2, 1/3, ... gives a procedure that halts iff α is badly approximable. For α = 2^{1/3} it is a well-known open problem whether α is badly approximable.

Effective Subspace and Roth theorems, the inputs of Hexagon 2612.00955, control approximation exponents 2 + ε but say nothing about exponent 2 with a constant. So these inputs alone cannot settle Question 8.1(4) at eigenvalue ±1. ∎

---

### Theorem 4 (PROVED). Diophantine equations in d unknowns, in dimension d; undecidability in dimension 9

Let d ≥ 2, let J be the d×d unipotent Jordan block, and let T = {x ∈ R^d : x_1 ∈ {0, 1}} (two parallel affine hyperplanes). There is a computable map from Q ∈ Z[x_1, ..., x_d] to a semialgebraic S_Q ⊆ R^d such that Q has a zero in N^d iff MR_{≥d}(J, S_Q, T) holds.

Taking d = 9 and the undecidability of Hilbert's tenth problem over N with 9 unknowns (Matiyasevich; Jones, J. Symbolic Logic 47 (1982)) shows that **MR_{≥9} for the 9×9 unipotent Jordan block, with a fixed two-hyperplane target and semialgebraic sources, is undecidable.** KKOW proved undecidability in dimension 10 with one hyperplane.

*Proof.* Let J = I + N, where N is the shift N e_{k+1} = e_k. Then J^n = Σ_j C(n, j) N^j, so (J^n x)_1 = p_x(n) with

  p_x(t) := Σ_{j=0}^{d−1} C(t, j) x_{j+1}.

The map x ↦ p_x is a linear bijection from R^d onto the polynomials of degree ≤ d − 1. The visit times to T are the n ∈ N with p_x(n) ∈ {0, 1}.

*Construction.* Fix a partition P of {1, ..., d−1} into k blocks, and let Q_P(y_1, ..., y_k, x_d) be Q with the variables of each block identified. Q has a zero in N^d iff some Q_P has a zero with y_1, ..., y_k pairwise distinct.

Put ρ_i = y_i + (d−1) for i ≤ k, and add the fixed roots 0, 1, ..., d−2−k. That gives d − 1 distinct roots: the fixed ones are below d − 1 ≤ ρ_i. Let Σ be the sum of all d − 1 roots, and put z = x_d + 2Σ + 1.

Let S_P be the set of x ∈ R^d for which there exist reals y_1, ..., y_k ≥ 0 (pairwise distinct), x_d ≥ 0 and κ such that:
- p_x(t) ≡ κ · Π_{fixed} (t − j) · Π_i (t − ρ_i);
- p_x(z) = 1;
- Q_P(y, x_d) = 0.

By Tarski–Seidenberg, S_P is semialgebraic and computable. Put S_Q = ∪_P S_P.

*Counting visits.* Let x ∈ S_P. Then κ = 1/Π(z − roots) > 0, all roots lie in [0, Y] where Y is the largest root, and z ≥ 2Σ + 1 ≥ 2Y + 1.

- For t ∈ [0, Y], each factor satisfies |t − ρ| ≤ Y < Y + 1 ≤ z − ρ, so |p_x(t)| < 1.
- On (Y, ∞), p_x increases strictly from 0, so p_x(t) = 1 only at t = z.

Hence the visit times lie in {roots} ∪ {z}, which has d elements. There are d visits iff every root is in N and z ∈ N, that is, y ∈ N^k and x_d ∈ N; then Q_P(y, x_d) = 0. Conversely, a zero of Q_P with distinct y gives x ∈ S_P with d visits.

So MR_{≥d}(J, S_Q, T) holds iff Q has a zero in N^d. ∎

For d = 2, Theorem 4 gives two unknowns. Theorem 2 is stronger: there both visit-time coordinates range over arbitrary planar semialgebraic sets.

---

### 5 (OPEN). Planar non-diagonalizable M with |λ| ∉ {0, 1}

By the time reversal z = M^{n_m}x and parity splitting, it suffices to treat λ > 1. In the coordinates (ρ, ℓ) = (x_1/x_2, log_λ x_2) on {x_2 > 0}, J_λ becomes the translation (ρ, ℓ) ↦ (ρ + 1/λ, ℓ + 1). The sets become {(ρ, ℓ) : (ρ λ^ℓ, λ^ℓ) ∈ T}, which are definable in (R, +, ·, λ^x) but not semialgebraic.

So OMR_m is a lattice-point problem, as in Theorem 2, but for exp-definable sets. Its thin regions lead to exponential–polynomial inequalities such as |λ^k − f(n)| < ε(n). We expect these to be decidable from Baker's theory and an effective Subspace theorem, but we have not proved it.

## What is new relative to the sources

1. Goel's Hexagon 2612.00955 decides MR_inf for diagonalizable planar maps and states that the non-diagonalizable case is open. Theorem 1 closes it, so MR_inf is now decidable for all of Q^{2×2}.
2. KKOW decide halfplane targets in the plane and leave general targets open; Goel lists non-diagonalizable planar M as Question 8.1(4). Theorem 2 shows that at eigenvalue ±1 the question is exactly ISP_2, and that it is ISP_2-hard already with m parallel lines.
3. Corollary 3 states what a decision procedure would imply: two-unknown H10, and semi-decidability of bad approximability of algebraic numbers. Neither consequence was recorded in either source.
4. KKOW have undecidability in dimension 10 (one hyperplane), and Goel lists dimensions 2–9 as open. Theorem 4 gives dimension 9 with two parallel hyperplanes. More generally, dimension d is H10(N, d unknowns)-hard, where KKOW had d − 1 unknowns.

## Enumeration-only data

A C++ program with exact rational arithmetic, kept beside this report, sanity-checks the encodings of Theorem 2(a). It ran 200,000 random instances with λ = ±1, m ∈ {2, 3, 4}, u ∈ Q and v ∈ Q_{>0}, iterating the matrix directly for up to 200 steps. Every instance had ≥ m visits exactly when u ∈ N and v ∈ Z_{≥1}; 46,261 of them were positive and there were no mismatches. This is evidence only; the proofs are above.

## Open questions

1. **ISP_2.** Is it decidable whether a planar semialgebraic set defined over Q contains an integer point? By Theorem 2 this is equivalent to Goel's Question 8.1(4) for m = 2 at eigenvalue ±1. By Corollary 3 it contains two-unknown H10 and approximation at the Dirichlet exponent.
2. **m ≥ 3 at eigenvalue ±1.** Is OMR_m for J_{±1} reducible to ISP_2? We only have ISP_2 ≤ OMR_m ≤ ISP_m. With three visits, the visit-time vectors lie on 2-parameter families that are fibred over curves. This suggests a reduction to ISP_2 plus integer points on curves, but we have not proved one.
3. **|λ| ∉ {0, 1} in the plane** (item 5). Is OMR_m decidable, for example given an effective Subspace theorem?
4. **Dimensions 3 to 8.** Theorem 4 makes dimension d as hard as H10 over N with d unknowns. Is there undecidability below 9, for example by encoding more than d unknowns using other semialgebraic targets?
