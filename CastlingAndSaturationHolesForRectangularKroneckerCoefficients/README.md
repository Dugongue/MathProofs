# Castling, the one-half barrier and saturation holes for rectangular Kronecker coefficients

Status: informal, for review. Crossover of V. Nwabuisi, hexagon:2612.02414v2 (§8), with D. Ganz, hexagon:2612.02507 and the repository folder VietaEvaluationOfRectangularKroneckerCoefficients, whose existence statements this package traces to Bryan–Reichstein–Van Raamsdonk (arXiv:1708.01645). Result 5 is partial; the entropy exponent of the vanishing set is open.

Sources: V. Nwabuisi, "All character-table row sums and almost all Kronecker coefficients are in #P", hexagon:2612.02414v2 (cited as [N]). D. Ganz, "Relabeling three-way tables and counting Kronecker coefficients", hexagon:2612.02507 (cited as [G]). J. Bryan, Z. Reichstein, M. Van Raamsdonk, "Existence of locally maximally entangled quantum states via geometric invariant theory", arXiv:1708.01645 (cited as [BRV]). M. Sato, T. Kimura, classification of prehomogeneous spaces (1977), source of the castling transform. Repository folders: VietaEvaluationOfRectangularKroneckerCoefficients (the previous round, cited as [V]), KroneckerTilings.

## Headline

Let λ, μ, ν be rectangles of size n with row counts a, b, c. If the whole ray g(mλ, mμ, mν), m ≥ 1, vanishes, then L_λL_μL_ν > n²/2, and 1/2 is the exact infimum (Theorem 6). By [BRV], the ray vanishes exactly when R(a,b,c) < 0. So no stable rectangular zero can push the constant of [N, Conjecture 8.1] below 1/2. Any such zero with side product at most n²/2 is a saturation hole.

For the open question on Q_3 ≤ 0 left by [V], the triples g(((yt)^x), ((xyt/3)^3), ((xt)^y)) fall into exactly four classes:
- Q_3 > 1 and Q_3 = −1 (odd-index Fibonacci pairs): the ray vanishes identically.
- Q_3 = 1: the value is identically 1.
- Q_3 = −5 (the Lucas pairs): the value is [t even].
- Q_3 ≤ −11: the quotient is positive-dimensional, and the triple has a hole only if it vanishes at the base degree (Theorem 5).

Rectangles times an arbitrary middle label of at most k rows are evaluated throughout Q_k > 0 (Theorem 2). Every two-row and two-column constituent of the product of any two rectangles is determined (Theorem 3).

The Vieta moves of [V] are the classical castling transforms. The existence half of [V, Theorem 1] and the identity of [N, §8.5] are special cases of [BRV]. This corrects the novelty claim made in [V] (Result 1).

## New results

| # | Statement (short) | Status |
|---|---|---|
| 1 | Dictionary: G_k(x,y;s,t) = dim Sym^{xyst}(ℂ^{xs}⊗ℂ^k⊗ℂ^{ys})^{SL×SL×SL}. The Vieta move y ↦ kx − y is the Sato–Kimura castling transform. Q_k(x,y) + k² = x² + y² + k² − kxy is the Markov-type castling invariant, and [BRV]'s expected dimension is Δ = 2 − (x² + y² + k² − kxy) when s = 1. The existence content of [V, Theorem 1] (k = 2: [BRV, Cor. 7.1]) and [N, §8.5] F(a,c) = 1_{(c−a)\|a} follow from [BRV] | PROVED (correction to [V]) |
| 2 | Covariant Vieta: for rectangles λ = ((yt)^{xs}), ν = ((xt)^{ys}) with gcd(x,y) = 1 and Q_k(x,y) > 0, and every μ ⊢ n with ℓ(μ) ≤ k, g(λ,μ,ν) = [Q_k(x,y) = 1]·[μ = ((n/k)^k)]. Corollary: with r = y/x > 1, the only constituent of χ^λ⊗χ^ν with fewer than r + 1/r rows is ((n/j)^j), j = (x²+y²−1)/(xy), when j is an integer, and its multiplicity is 1 | PROVED |
| 3 | Two-row and two-column constituents of any two rectangles. If λ ≠ ν, then g(λ, ν, (n−k,k)) = [k = n/2]·[y = x+1] for 0 ≤ k ≤ n/2. If λ = ν, the value is p_k(λ) − p_{k−1}(λ). Two-column labels follow by conjugation. Independent proof by Young's rule | PROVED |
| 4 | Point quotients: if P(V)//G is a point for V = ℂ^a⊗ℂ^b⊗ℂ^c, then the stretching function of the rectangular triple is exactly m ↦ [e \| m] for some period e ≥ 1, and the invariant ring is ℂ[f]. Saturation holes in such a format occur exactly when e > 1 | PROVED |
| 5 | Classification for k = 3, s = 1 (question 1 of [V]), with x < y coprime and 3 \| xyt. Q_3 > 1 or Q_3 = −1 (the orbit (1,1), (1,2), (2,5), (5,13), …): G ≡ 0. Q_3 = 1: G ≡ 1. Q_3 = −5 (Lucas): G = [t even]. Q_3 ≤ −11 (no other values occur): positive-dimensional quotient of dimension −Q_3 − 7. Here G is positive for all large admissible t, and it has no hole if and only if it is positive at the base t_0 ∈ {1, 3}. So the Lucas orbit is the only hole class among the classes I to IV of Theorem 5; whether any class V triple has a hole is open | PARTIAL (missing: base-degree positivity for class V; verified for (3,4), (4,5), (5,6), (6,7)) |
| 6 | The 1/2 barrier for stable rectangular zeros. (i) Rectangles with R(a,b,c) < 0 have L_λL_μL_ν > n²/2, with infimum exactly 1/2. (ii) Every zero g(R₁, μ, R₂) = 0 with R₁, R₂ rectangles, ℓ(μ) = j and Q_j(x,y) > 0 has L·L·L > n²/2. Consequence for question 2 of [V]: a rectangular zero with side product ≤ n²/2 must be a saturation hole in a format with R ≥ 0 | PROVED |
| 7 | Binary tables ([G] exterior model): castling is complementation of a binary table in its box. It is a bijection of table sets, so the table count N of [G, §4] is a castling invariant. In the region Q_k > 0, N = g ∈ {0, 1}: the binary-table upper bound is exact, and the single table is produced by alternating complements | PROVED |
| 8 | Entropy exponent of Z_n versus 2 + 1/√2 (question 3 of [V], [N, §8.7]) | OPEN (no improvement on [V]) |

### Preliminaries

g(λ, μ, ν) is the Kronecker coefficient. It is symmetric, and it is unchanged when two arguments are conjugated. L_λ = max(λ_1, ℓ(λ)), and p_j(R) is the number of partitions of j that fit in R.

**(P1) GL form.** If ℓ(λ) ≤ p and ℓ(μ) ≤ q, then g(λ, μ, ν) is the multiplicity of V_λ(ℂ^p) ⊗ V_μ(ℂ^q) in V_ν(ℂ^p ⊗ ℂ^q) restricted to GL_p × GL_q.

**(P2) Complementation.** Suppose λ ⊆ p × qw, μ ⊆ q × pw and ν ⊆ pq × w. Then g(λ, μ, ν) = g(λ^c, μ^c, ν^c), where each complement is taken in its box and rotated by 180°. This is [V, (P2)], with proof there: V_ν^* ⊗ det^w ≅ V_{ν^c} and det(A⊗B) = det(A)^q det(B)^p.

**(W) Weight bound.** Suppose ℓ(λ) ≤ p, ℓ(μ) ≤ q, ν_1 ≤ w and ℓ(ν) ≤ pq. If g(λ, μ, ν) ≠ 0, then μ_1 ≤ pw and λ_1 ≤ qw.

*Proof.* A weight of V_ν(ℂ^{pq}) is the content of a semistandard tableau of shape ν. Each letter occurs at most once per column, so every weight entry is at most ν_1 ≤ w. The GL_q-weight at coordinate j is the sum of the p entries at positions (i, j), so it is at most pw. A highest weight μ of a constituent is such a weight. The bound for λ is symmetric. ∎

**(P3) Normal form** [V]. Distinct rectangles λ, ν of size n can be written uniquely as λ = ((yt)^{xs}) and ν = ((xt)^{ys}) with gcd(x, y) = 1 and n = xyst. Put Q_k(x, y) = x² − kxy + y² and θ_k = (k + √(k²−4))/2.

### Result 1 (castling dictionary; correction)

**Statement.** Let a, b, c ≥ 1 and V = ℂ^a ⊗ ℂ^b ⊗ ℂ^c, with G = SL_a × SL_b × SL_c. Then dim Sym^d(V)^G = g(((d/a)^a), ((d/b)^b), ((d/c)^c)) when a, b, c all divide d, and the dimension is 0 otherwise. In particular G_k(x, y; s, t) := g(((yt)^{xs}), ((n/k)^k), ((xt)^{ys})) is the dimension of the degree-xyst invariants for the format (xs, k, ys).

The move (iii) of [V, Theorem 1], (x, y) ↦ (x, kx − y), changes the format (xs, k, ys) to (xs, k, (kx − y)s). With s = 1 this is the castling (a, b, c) ↦ (a, b, ab − c) of Sato–Kimura. Castling preserves M = a² + b² + c² − abc, and M = Q_k(x, y) + k² for the format (x, k, y). The expected dimension of [BRV] is Δ = abc − 1 − Σ(d_i² − 1) = 2 − M.

*Proof.* Apply the Cauchy formula twice: Sym^d(A⊗B⊗C) = ⊕ g(λ,μ,ν) S_λA ⊗ S_μB ⊗ S_νC. The space S_λ(ℂ^a) has nonzero SL_a-invariants exactly when λ is a rectangle with a rows, and then they form a one-dimensional space. ∎

**Consequences and correction.**
- [BRV, Theorem 1.2] decides when some positive-degree invariant exists: exactly when R(a,b,c) = abc − (a²+b²+c²) + gcd(a,b)² + gcd(a,c)² + gcd(b,c)² − gcd(a,b,c)² ≥ 0. Its algorithm, Theorem 1.3, is the Vieta descent of [V].
- [BRV, Cor. 7.1] says that format (2, d₁, d₂) has invariants iff d₁ = d₂ or d₂/d₁ = (k+1)/k. That is the existence half of [V, Theorem 1] for k = 2, and of [N, §8.5].
- What is not in [BRV] is the exact value in every degree. Theorem 4 below shows that this value follows from [BRV]'s "single point" case together with normality, but [V]'s direct proof gives it independently.
- [V] stated that "neither source has" Theorems 1 and 4. That should be read as: the castling mechanism and the existence statements are classical, and the degree-exact values and the Lucas period are the new part.
- The Lucas base format (2, 3, 3) has Δ = −2 and gmax = 3, so by [BRV, Thm 1.2] its quotient is a point. By Theorem 4 its ring is ℂ[f] with deg f = 12, which is the degree of the 2×3×3 hyperdeterminant. So the Lucas holes of [V, Theorem 4] are the castling orbit of this single invariant.

### Theorem 2 (covariant Vieta)

**Statement.** Let k ≥ 2, gcd(x, y) = 1, x ≠ y and Q_k(x, y) > 0. Let λ = ((yt)^{xs}), ν = ((xt)^{ys}), and μ ⊢ n = xyst with ℓ(μ) ≤ k. Then

  g(λ, μ, ν) = 1 if Q_k(x, y) = 1 and μ = ((n/k)^k), and 0 otherwise.

*Proof.* Exchanging λ and ν swaps x and y and fixes μ, so assume x < y. Write μ = (n/k)^k + δ with Σδ_i = 0, a rational vector. Put δ* = (−δ_k, …, −δ_1). Three cases:

- **(a) y > kx.** Here ℓ(ν) = ys > k·xs ≥ ℓ(μ)ℓ(λ), so g = 0 by (P1).
- **(b) y = kx.** Coprimality forces x = 1. Then ν = (t^{ks}) and V_ν(ℂ^{ks}) = det^t. On GL_s × GL_k this restricts to det_s^{kt} ⊗ det_k^{st} = V_{(kt)^s} ⊗ V_{(st)^k}. So g = [μ = ((st)^k)].
- **(c) x < y < kx.** Take p = xs, q = k and w = xt. The conditions λ ⊆ p × qw and ν ⊆ pq × w hold because y ≤ kx.
  - If μ_1 > pw = x²st, then g = 0 by (W).
  - Otherwise (P2) applies. It gives g(λ, μ, ν) = g(λ^c, μ^c, ν^c) with λ^c = (((kx−y)t)^{xs}) and ν^c = ((xt)^{(kx−y)s}). The complement μ^c = (x²st − μ_k, …, x²st − μ_1) has size n′ = xst(kx − y), and its deviation from (n′/k)^k is exactly δ*.
  - So the triple moves to the normal-form pair (x, kx − y) with deviation δ*. Then exchange to (kx − y, x).
  - As in [V, Theorem 1(iv)], Q_k is invariant, and Q_k > 0 makes the larger entry decrease strictly until case (a) or (b) is reached.

Along the way δ alternates between δ and δ*, and δ = 0 is preserved. At case (a) the value is 0. Case (b) happens exactly when the terminal pair is (1, k), that is when Q_k = 1, and there the value is [δ = 0]. A zero from (W) also has δ ≠ 0, because the equal-row label always fits: (n/k) = xyst/k ≤ x²st when y ≤ kx. ∎

**Corollary 2.1 (short constituents of a product of rectangles).** Let λ ≠ ν be rectangles with normal form ratio r = y/x > 1. For each j with 2 ≤ j < r + 1/r, we have Q_j(x, y) > 0, because θ_j < r is equivalent to j = θ_j + θ_j^{−1} < r + r^{−1}. So every μ with ℓ(μ) = j has g(λ, μ, ν) = [Q_j(x,y) = 1]·[μ = ((n/j)^j)]. Since Q_j(x,y) = 1 means j = (x² + y² − 1)/(xy), at most one j qualifies. Hence χ^λ ⊗ χ^ν has at most one constituent of length < r + 1/r, and it has multiplicity 1.

### Theorem 3 (two-row and two-column constituents of two rectangles)

**Statement.** Let λ ≠ ν be rectangles of size n with normal form (x, y), and let 0 ≤ k ≤ n/2. Then g(λ, ν, (n−k, k)) = 1 if k = n/2 and |y − x| = 1, and 0 otherwise. Also g(λ, λ, (n−k, k)) = p_k(λ) − p_{k−1}(λ) ([V, Theorem 2]). Since g(λ, ν, μ′) = g(λ, ν′, μ), the two-column constituents follow, and the result covers every pair of rectangles.

The case k = 2 of Theorem 2 already implies this. The following independent proof uses only Young's rule.

*Proof.* Young's rule gives χ^{(n−k,k)} = π_k − π_{k−1}, where π_k = Ind_{S_{n−k}×S_k} 1 and π_k = π_{n−k}. So N_k := ⟨χ^λχ^ν, π_k⟩ = Σ_{α ⊢ n−k, β ⊢ k} c^λ_{αβ} c^ν_{αβ}. For a rectangle R, c^R_{αβ} = 1 if α ⊆ R and β is the complement of α in R rotated by 180°, and 0 otherwise.

Let λ = (c^a) and ν = (e^f) with a < f, so c > e. Put d = f − a and δ = c − e.
- We need α ⊆ (e^a). Its complement in λ has exactly a positive parts c − α_i ≥ δ. Its complement in ν is (e^d, e − α_a, …, e − α_1).
- Equal numbers of positive parts forces α_i = e exactly for i ≤ d, and this requires 2a ≥ f.
- Entrywise equality is α_j = α_{j+d} + δ, with α_j = 0 for j > a. So α is determined, and it exists only if every residue chain j, j + d, … descends from e to δ in steps of δ. That means d | a, a = Md and e = Mδ, so c = (M+1)δ and f = (M+1)d. These are exactly the pairs with y = x + 1, where x = M, s = d and t = δ.

Hence there is at most one α in total, and N_k ≤ 1 for every k, with equality for at most one k. Then N_k = N_{n−k} forces that k to be n/2. Since g(λ, ν, (n−k, k)) = N_k − N_{k−1}, the formula follows. ∎

### Theorem 4 (point quotients have periodic stretching)

**Statement.** Let V = ℂ^a⊗ℂ^b⊗ℂ^c and G as above, and suppose P(V)//G is a single point. Then the invariant ring is S = ℂ[V]^G = ℂ[f] for one homogeneous f of degree D. Hence for any rectangular triple (λ, μ, ν) of format (a, b, c) and size n, g(mλ, mμ, mν) = [D | mn] ∈ {0, 1}, and this equals [e | m] with e = D/gcd(D, n).

*Proof.*
1. S is a finitely generated graded normal domain with S_0 = ℂ, because invariants of a reductive group on a normal ring form a normal ring. Proj S is a point, so S has Krull dimension 1.
2. The degree-0 part K_0 of the homogeneous fraction field has transcendence degree dim S − 1 = 0, so K_0 = ℂ. Hence dim S_d ≤ 1 for all d: two elements of the same degree have a ratio in K_0.
3. Let D be the generator of the group generated by the degrees occurring in S. For a multiple d of D there is a homogeneous z of degree d in the fraction field. For large N, z^N lies in K_0·S_{Nd} = S_{Nd}, because all large multiples of D occur. So z is integral over S, hence z ∈ S.
4. Thus S_d ≠ 0 exactly when D | d, and S = ℂ[f] with deg f = D.
5. By Result 1, g(mλ, mμ, mν) = dim S_{mn}. ∎

In the G-family the period in t is a castling invariant, because castling fixes s and t. This is the mechanism behind [V, Theorem 4]: the format (2, 3, 3) has D = 12 and n = 6t, so the period is e = 2.

### Theorem 5 (k = 3, s = 1: classification)

**Statement.** Let x < y be coprime, s = 1 and 3 | xyt, and write G(t) = G_3(x, y; 1, t). For s = 1, R(x, 3, y) = 1 − Q_3 if 3 | xy and R(x, 3, y) = −Q_3 − 7 otherwise, and Δ = −Q_3 − 7. The possible values of Q_3 are Q_3 ≥ 1, −1, −5, or ≤ −11.

- **I. Q_3 > 1.** R < 0, so G ≡ 0 (this is [V, Theorem 1]).
- **II. Q_3 = 1.** R = 0 and Δ = −8 < −2, so the quotient is a point. The base value is 1, so G ≡ 1.
- **III. Q_3 = −1.** This is the castling orbit (1,1), (1,2), (2,5), (5,13), (13,34), …, consecutive odd-index Fibonacci numbers. Here 3 ∤ xy, so R = −6 < 0 and G ≡ 0. These rays are never positive: they are stable zeros inside Q_3 < 0. The terminal triple is ((t), ((t/3)^3), (t)).
- **IV. Q_3 = −5.** This is the Lucas orbit of [V]. Here Δ = −2 and gmax = 3, so the quotient is a point, and G(t) = [t even] by Theorem 4 and [V, Theorem 2].
- **V. Q_3 ≤ −11.** R > 0 and Δ = −Q_3 − 7 ≥ 4, so the quotient is positive-dimensional. The set of t with G(t) > 0 is closed under addition, because the semigroup property adds the three rows. So G has no hole if and only if G(t_0) > 0, where t_0 = 1 if 3 | xy and t_0 = 3 otherwise.

Hence, among classes I–IV, the Lucas orbit is the only one that contains holes. In class V a hole exists only where the base degree vanishes.

*Proof.* Expand R and Δ with gcd(x, y) = 1. On the reduced region x ≤ y ≤ 3x/2, which every castling orbit meets, Q_3 decreases in y. For x ≥ 3 and y ≥ x + 1 this gives Q_3 ≤ −x² − x + 1 ≤ −11. For x ≤ 2 the only reduced coprime pairs are (1, 1), with Q_3 = −1, and (2, 3), with Q_3 = −5. The case Q_3 = 0 cannot occur, since φ² is irrational. Then apply [BRV, Thm 1.2] and Theorem 4 case by case, as stated. ∎

*Status.* The question "are the Lucas holes the only zeros with k = 3, s = 1?" now has a precise form: is G(t_0) > 0 for every reduced pair with x ≥ 3? It holds for (3,4), (4,5), (5,6) and (6,7) (enumeration below). In general the base value is a degree-xy (or 3xy) invariant count of the kind that appears in Alon–Tarsi-type problems for square formats. This is the missing step.

### Theorem 6 (the 1/2 barrier for stable rectangular zeros)

**Statement.**
(i) Let λ, μ, ν be rectangles of size n with row counts a ≤ b ≤ c, and suppose R(a, b, c) < 0. Then L_λL_μL_ν > n²/2. The ratio L_λL_μL_ν/n² tends to 1/2 along the row formats (2, b, b+3), realised at n = lcm(2, b, b+3), and the minimum over R < 0 at each n stays above 1/2. These are Nwabuisi's F(a, a+3).
(ii) If R₁, R₂ are rectangles with normal form (x, y), ℓ(μ) = j, Q_j(x, y) > 0 and g(R₁, μ, R₂) = 0, then L_{R₁}L_μL_{R₂} > n²/2.

By [BRV] and Result 1, (i) covers every rectangular triple whose stretching function vanishes identically. So a rectangular zero with side product ≤ n²/2 must be a saturation hole, with g(mλ, mμ, mν) > 0 for some m.

*Proof of (i).* Write R = −f(c) + E, where f(c) = c² − abc + a² + b² and E = gcd(a,b)² + gcd(a,c)² + gcd(b,c)² − gcd(a,b,c)² ≥ 2. So R < 0 forces f(c) > 0. A rectangle with r rows has L ≥ max(r, n/r) ≥ √n.

- **a = 1.** λ = (n), and g = [μ = ν]. The ratio is L_μL_ν/n ≥ 1.
- **a = 2.** L_λ = n/2, so the ratio is L_μL_ν/(2n), and L_μL_ν ≥ n. Equality would need μ = ν to be the same square, so b = c. But R(2, b, b) = b² + gcd(2,b)² − 4 > 0 for b ≥ 2. So the ratio is > 1/2.
- **a ≥ 3.** The function f is convex. f(b) = a² − (a−2)b² ≤ a²(3 − a) ≤ 0. Also f(ab/2) = a² + b² − a²b²/4 = 4 − (a²−4)(b²−4)/4 < 0. So f ≤ 0 on [b, ab/2], and f(c) > 0 forces c > ab/2. Using L_λ ≥ n/a, L_μ ≥ n/b and L_ν ≥ c, the ratio is ≥ c/(ab) > 1/2.

The family (2, b, b+3) has R = −8 and ratio → 1/2 (enumeration). ∎

*Proof of (ii).* Take x < y. Then L_{R₁}L_{R₂} ≥ yt·ys = n·y/x, and L_μ ≥ n/j. So the ratio is ≥ (y/x)/j > θ_j/j. For j = 2 this is y/(2x) > 1/2, since Q_2 > 0 forces y > x. For j ≥ 3, θ_j/j ≥ θ_3/3 ≈ 0.873. ∎

*Remark.* Part (ii) extends [V, Theorem 3] from the equal-row label to every middle label. Together, (i) and (ii) say that no mechanism based on rectangles and castling, in either the stable or the covariant form, gets below 1/2. A rectangular counterexample to the constant 1/2 in [N, §8.5] would have to be a hole in a format with R ≥ 0. Point-quotient formats with e > 1 do have periodic holes (Theorem 4), but the only such family known here, the Lucas orbit, has ratio tending to (3+√5)/6 ≈ 0.873.

### Result 7 (binary tables and castling)

**Statement.** In the exterior model of [G, §4], G(w) = g(λ, μ, ρ^t) is bounded above by the number N(w) of binary tables with margins w, inside the box of side lengths ℓ(λ), ℓ(μ), ℓ(ρ). For the triple of Theorem 2 with ρ = ν′, take the box xs × k × xt.

Complement a table in this box and reflect every coordinate. This sends tables with margins (λ, μ, ρ) bijectively to tables with margins (λ^c, μ^c, (ν^c)′). This is exactly the castling move of Theorem 2(c), so N is a castling invariant.

At the terminals:
- In case (a), λ_1 = yt exceeds the slice size k·xt, so N = 0.
- In case (b), the margins fill the box, so N = 1.
- When (W) applies, the μ-slice is too small, so N = 0.

Hence on Q_k > 0, N(w) = G(w) ∈ {0, 1}. The binary-table bound of [G] (Ikenmeyer–Mulmuley–Walter) is exact there. The witness is a single table, obtained from the full box by the reversed sequence of complements, and it uses O(n log n) bits. These coefficients therefore lie in the one-table regime of [G, Theorem 4.1] even when their energy excess is not small. Under complementation the energy changes by an explicit affine rule, E′ = N′(p+q+w−3) − E_box + E, where E_box is the total cost of the box. So the energy excess is not invariant, but the table count is.

### Result 8 (Z_n): no progress

The bound Z_n ≥ p(n)^{1+√2−o(1)} of [V] is unchanged. The stable zeros above (Results 5 III and 6) are rectangular and contribute p(n)^{o(1)} labels, so they do not affect the entropy exponent. Whether Z_n has exponent below 2 + 1/√2 remains OPEN.

## What is new relative to the sources

- **Result 1.** [N] and [V] do not mention castling or [BRV]. New: the identification, and the correction that the existence statements of [V, Thm 1], [V, Thm 3]'s certificates and [N, §8.5] are [BRV] statements.
- **Theorem 2.** [BRV] treats invariants only, which is the equal-row label. [V] treats the equal-row label only. New: every middle label of at most k rows, via covariant castling and the weight bound (W).
- **Theorem 3.** [N] has the single family F(a, c), and [V] has μ = (n/2, n/2). New: all two-row and two-column labels for every pair of rectangles, with an elementary Young-rule proof. Its novelty against the two-row rules of Lauda–Panova and Ballantine–Orellana has not been checked.
- **Theorem 4.** New: exact Hilbert functions [e | m] on point-quotient formats. This explains why [V]'s values are 0/1 and periodic.
- **Theorem 5.** New: the four-class answer to [V, question 1], the Fibonacci family of stable zeros inside Q_3 < 0, and the reduction of the remaining case to base-degree positivity.
- **Theorem 6.** [N] shows that the constant is ≤ 1/2, and [V] covers equal-row complementation certificates. New: all stable rectangular zeros and all covariant zeros in Q_j > 0 lie strictly above 1/2.
- **Result 7.** [G] gives the binary-table bound and the one-table regime at energy excess ≤ 2. New: castling acts by complementing tables, and the bound is exact on Q_k > 0.

## Errors or gaps found in the sources

- **In [V] (our previous round).** "Neither source has it" for Theorems 1 and 4 is accurate only with respect to [N] and [G]. The underlying mechanism is the castling transform (Sato–Kimura 1977). The existence statements, including the k = 2 case of [V, Theorem 1], are in [BRV] (Theorem 1.2, Cor. 7.1). The new content is the degree-exact values.
- **In [N, §8.5].** The derivation of F(a, c) = 1_{(c−a)|a} is correct, but it does not cite castling or [BRV, Cor. 7.1], where the existence part appears. This is a gap in attribution, not a mathematical error.
- No mathematical errors were found in [N, §8.4–8.5].

## Enumeration-only data

All values come from exact Murnaghan–Nakayama character sums modulo 2^61 − 1, computed in C++.

- **Theorem 3.** All 163 ordered pairs of distinct rectangles with n ≤ 30, against all two-row μ. The positive entries are exactly μ = (n/2, n/2) with y = x + 1 (38 pairs), each with multiplicity 1.
- **Theorem 2, k = 3.**
  - For λ = (8^3), ν = (3^8) (Q_3 = 1, n = 24), among all 61 labels with ≤ 3 rows only (8,8,8) occurs, with multiplicity 1.
  - For k = 2, λ = (5^3), ν = (3^5) (Q_2 = 4): no two-row constituent.
  - For contrast, in Q_3 < 0, λ = (4^3) and ν = (3^4) have the ≤ 3-row constituents (8,3,1), (8,2,2), (7,4,1), (6,6), (6,4,2)×2, (6,3,3) and (4,4,4).
- **Theorem 5.**
  - Class III: G_3(2,5;1,3) = g((15,15), (10,10,10), (6^5)) = 0.
  - Class V base values: G_3(3,4;1,1) = 1, G_3(5,6;1,1) = 5, G_3(6,7;1,1) = 112 (n = 42), G_3(4,5;1,3) = 260 (n = 60).
  - G_3(7,9;1,1) (n = 63) was not completed within the time limit.
- **Theorem 6.** Over all formats with R < 0 and n ≤ 3000, the minimal side-product ratio decreases along the rows (2, b, b+3): 0.875 (n = 28), 0.65 (n = 130), 0.5283 (n = 2968). Every value is above 1/2, as the proof requires. The Nwabuisi triple (14,14), (7^4), (4^7) has g = 0.

## Open questions

1. **Class V base degree.** For reduced coprime x ≥ 3 with y ≤ 3x/2, is G_3(x, y; 1, t_0) > 0? Equivalently, are the Lucas holes the only k = 3, s = 1 holes? What is the analogue for s ≥ 2 via R(xs, 3, ys)?
2. **Stable zeros in general.** Does every triple outside the Kronecker moment polytope (stretching ≡ 0) satisfy L_λL_μL_ν ≥ n²/2? This is Theorem 6 without the rectangle hypothesis. If so, [N, Conjecture 8.1] with constant 1/2 reduces to bounding saturation holes.
3. **Holes below 1/2.** Is there a saturation hole with ratio < 1/2 (question 2 of [V])? By Theorem 6 it must lie in a format with R ≥ 0 if rectangular. By [N, Theorem 1.2] it must have side product ≥ c₀n^{5/3}.
4. **Entropy of Z_n** versus 2 + 1/√2: unchanged.
