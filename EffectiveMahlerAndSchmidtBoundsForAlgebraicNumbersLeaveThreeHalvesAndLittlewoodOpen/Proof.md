# Proofs

Notation. ‖x‖ is the distance from x to the nearest integer. For f ∈ ℤ[X], ‖f‖₁ is the sum of the absolute values of its coefficients. h is the absolute logarithmic Weil height. For a vector y over a number field, h(y) is the projective height Σ_v (d_v/D) log max_i |y_i|_v. This is the quantity `affineHeight` of the Lean file `EffectiveSubspace`, which is scale invariant by the product formula.

## 0. Inputs (Alpöge et al., Dec 2026), quoted from the Lean statements

- **EffectiveRoth.** Let f ∈ ℤ[X] be irreducible over ℚ with deg f = e ≥ 2, α a real root of f, and n ≥ 0. Let x, y ∈ ℤ with y > 0, and suppose log y ≥ rothExplicitThreshold(e, n)·(1 + log‖f‖₁). Then |α − x/y| > y^{−2−1/(n+1)}.
- **EffectiveRidout.** Same setting with deg f = d ≥ 2, a finite set S of primes, and x ≠ 0, y > 0 coprime. Suppose log y ≥ C_{d,t}(1 + log‖f‖₁ + Σ_{l∈S} log l), where C_{d,t} = ridoutExplicit(d, t). Then y^{−2−1/(t+1)} < |α − x/y| · Π_{l∈S} |x|_l |y|_l.
- **EffectiveSubspace** (`exists_hyperplane_of_singleBound`). Let K be a number field with D = [K:ℚ], and let L : Fin R → K^r with r ≥ 2. Choose, for each infinite place w, r forms L_{w,1..r} from the list that are linearly independent over K, and take T = ∅. Suppose x ∈ K^r ∖ 0 satisfies
  Π_w Π_i ( |σ_w(L_{w,i}·x)| / max_j |σ_w(x_j)| )^{m_w} ≤ exp(−(r + ε) D h(x)),
  and singleBound(r, R, D, t)(1 + h_L + log|disc K|) < h(x), where ε = 1/(t+1) and h_L is the maximum over the forms of h(1, coefficients). Then there is y ∈ K^r ∖ 0 with y·x = 0 and h(y) ≤ 4^r (r+1)² (1 + h_L).

**Liouville (classical).** Let f ∈ ℤ[X] be irreducible of degree d ≥ 2 with real root α, and let x/y ∈ ℚ with y ≥ 1 and |α − x/y| ≤ 1. Then |α − x/y| ≥ 1/(L_f y^d), where L_f = d‖f‖₁(1+|α|)^{d−1}.

*Proof of Liouville.* Since f has no rational root, f(x/y) ≠ 0, so |y^d f(x/y)| ≥ 1. By the mean value theorem, |f(x/y)| = |f(x/y) − f(α)| ≤ |x/y − α| · max_{|z−α|≤1} |f′(z)|. Finally, |f′(z)| ≤ Σ i|a_i||z|^{i−1} ≤ d‖f‖₁(1+|α|)^{d−1}. ∎

**Nonzero algebraic numbers.** If γ ≠ 0 is algebraic of degree ≤ D, then log|γ| ≥ −D h(γ). This holds because |γ^{−1}| ≤ H(γ^{−1})^{deg γ} = H(γ)^{deg γ}.

## 1. Theorem 1

**Theorem 1.** Let ξ > 0 be real algebraic of degree d ≥ 2 with primitive minimal polynomial f ∈ ℤ[X]. Let p > q ≥ 1 be coprime, t ≥ 0 and ε = 1/(t+1). Put Y₀ = exp(C_{d,t}(1 + log‖f‖₁ + log rad(pq))) and n₁ = log(2 L_f Y₀^d)/log(p/q). For every n > n₁ we have ‖ξ(p/q)^n‖ > p^n y_n^{−1−ε} ≥ p^{−εn}, where y_n = p^n / gcd(m_n, p^n) and m_n is the nearest integer to ξ(p/q)^n.

*Proof.* Fix n > n₁.

**Step 1: m_n ≥ 1.** Since f(0) ≠ 0 (f is irreducible of degree ≥ 2), Cauchy's lower root bound gives ξ ≥ 1/‖f‖₁. Also (p/q)^n > 2 L_f Y₀^d ≥ 2d‖f‖₁ > 1/(2ξ). Hence ξ(p/q)^n > 1/2, so m_n ≥ 1.

**Step 2: the fraction.** Let g = gcd(m_n, p^n), x = m_n q^n / g and y = p^n / g = y_n. Then x and y are coprime: gcd(m_n/g, p^n/g) = 1 and gcd(q, p) = 1. Also x ≠ 0, and
  |ξ − x/y| = |ξ − m_n (q/p)^n| = (q/p)^n ‖ξ(p/q)^n‖ ≤ 1/2.

**Step 3: y ≥ Y₀.** Suppose instead y < Y₀. Liouville gives |ξ − x/y| ≥ 1/(L_f Y₀^d), so ‖ξ(p/q)^n‖ ≥ (p/q)^n/(L_f Y₀^d) > 2. This is impossible, since ‖·‖ ≤ 1/2.

**Step 4: Ridout.** Let S be the set of primes dividing pq, so Σ_{l∈S} log l = log rad(pq). By Step 3 the threshold of EffectiveRidout holds. Now estimate the S-part of x and y:
- For l | q we have |y|_l = 1, and Π_{l|q} |x|_l ≤ Π_{l|q} |q^n|_l = q^{−n}.
- For l | p we have |x|_l ≤ 1, and Π_{l|p} |y|_l = 1/y, because y | p^n.

So Π_{l∈S} |x|_l |y|_l ≤ q^{−n}/y. EffectiveRidout then gives y^{−2−ε} < |ξ − x/y| · q^{−n}/y, that is, |ξ − x/y| > q^n y^{−1−ε}.

**Step 5: conclusion.** By Step 2, ‖ξ(p/q)^n‖ = (p/q)^n |ξ − x/y| > p^n y^{−1−ε} ≥ p^n (p^n)^{−1−ε} = p^{−εn}. ∎

**Remark 3 (Mahler's 3/2 problem).** A Z-number is a ξ > 0 with {ξ(3/2)^n} ∈ [0, 1/2) for all n ≥ 0. Write g_n = ⌊ξ(3/2)^n⌋ and f_n = {ξ(3/2)^n}. Mahler's analysis gives:
- if g_n is even, then g_{n+1} = 3g_n/2 and f_{n+1} = 3f_n/2, which forces f_n < 1/3;
- if g_n is odd, then g_{n+1} = (3g_n+1)/2 and f_{n+1} = 3f_n/2 − 1/2, which forces f_n ≥ 1/3.

So g_{n+1} = ⌈3g_n/2⌉, and ξ = lim g_n(2/3)^n. The Z-number property is a condition on the position of the fractional part f_n inside [0, 1). Theorem 1 only keeps ξ(3/2)^n away from integers at distance 3^{−εn}, which every f_n ∈ [3^{−εn}, 1/2) already respects. Theorem 1 is therefore compatible with an algebraic Z-number existing and with none existing, and the entry does not move. The same holds for every other statement of the 41. Each is a lower bound for approximation by rationals, S-unit fractions or algebraic points, and none constrains the distribution of {ξ(3/2)^n} at the scale 1/2.

## 2. Theorem 2

**Setting.** Let α, β ∈ ℝ be algebraic with 1, α, β linearly independent over ℚ. Let K ⊂ ℂ be the Galois closure of ℚ(α, β), with D = [K:ℚ], and fix the inclusion σ₀ : K ⊂ ℂ. Put h₀ = max(h(α), h(β)), c₁ = 2 + |α| + |β|, ε = 1/(t+1), and R = 1 + 2D. Define the constants:

- B₁ = singleBound(3, R, D, t)·(1 + h₀ + log|disc K|).
- Y = 1024(1 + h₀). This is 4³·4², the hyperplane height bound for r = 3.
- Let ω₁..ω_D be a ℚ-basis of K with trace-dual basis ω_j^*, and h_ω = max_j h(ω_j^*). Put log A₀ = 3(D(h_ω + Y) + log D).
- κ = exp(−D(log 3 + 3 log A₀ + 2h₀)).
- N_R = max over the two numbers α, β of exp(rothExplicitThreshold(deg, 1)·(1 + log‖f‖₁)), with f the minimal polynomial.
- N₂ = max(N_R, (2A₀/κ)², e^{B₁}).
- μ = (L_α L_β N₂^{deg α + deg β})^{−1}.
- n₀ = N₂ μ^{−1/3}.

**Theorem 2.** For every integer n > n₀, n‖nα‖‖nβ‖ > (c₁ n)^{−ε}.

*Proof.* Suppose n > n₀ and P := n‖nα‖‖nβ‖ ≤ (c₁n)^{−ε}. Let p and q be the nearest integers to nα and nβ, and x = (n, p, q). Let g = gcd(n, p, q) and x′ = x/g = (n′, p′, q′), which is primitive. Put E₁ = n′α − p′ and E₂ = n′β − q′. Then P′ := n′|E₁||E₂| = P/g³ ≤ (c₁n)^{−ε} ≤ (c₁n′)^{−ε}. Let X′ = max(n′, |p′|, |q′|). Since |p′| ≤ n′|α| + 1 and |q′| ≤ n′|β| + 1, we have X′ ≤ c₁n′, and so P′ ≤ X′^{−ε} ≤ 1.

**Case n′ ≤ N₂.** Liouville applies because |α − p′/n′| ≤ 1/(2n′). It gives |E₁| ≥ 1/(L_α n′^{deg α − 1}), and similarly for E₂. Hence P′ ≥ μ. Then P = g³P′ ≥ (n/N₂)³ μ > 1 by the choice of n₀. This contradicts P ≤ 1.

**Case n′ > N₂: the subspace step.** We apply EffectiveSubspace with r = 3 and the following forms. For each infinite place w of K choose an embedding σ_w = σ₀∘τ_w with τ_w ∈ Gal(K/ℚ). At w take the three forms
  X₀,  τ_w^{−1}(α)X₀ − X₁,  τ_w^{−1}(β)X₀ − X₂.
Their coefficients lie in K because K is Galois. They are linearly independent, since the coefficient matrix is triangular with nonzero diagonal. There are at most R = 1 + 2D distinct forms, and h_L = h₀, because h(1, τ^{−1}α, −1, 0) = h(α).

Since x′ ∈ ℤ³ is primitive, max_j |σ_w(x′_j)| = X′ at every infinite place, and the finite places contribute 1. So h(x′) = log X′. The forms evaluate as
  σ_w(τ_w^{−1}(α)n′ − p′) = σ₀(α)n′ − p′ = E₁,
and similarly the third form gives E₂. Each place therefore contributes (n′|E₁||E₂|/X′³)^{m_w}. As Σ m_w = D, the left-hand side equals (P′/X′³)^D ≤ X′^{−(3+ε)D} = exp(−(3+ε) D h(x′)). The height threshold holds because log X′ ≥ log n′ > B₁.

EffectiveSubspace gives y ∈ K³ ∖ 0 with y·x′ = 0 and h(y) ≤ Y.

**Making the hyperplane rational.** Scale y so that one coordinate equals 1; this does not change h(y). Then h(y_i) ≤ h(y) ≤ Y for each i. Write y_i = Σ_j c_{ij} ω_j with c_{ij} = Tr(ω_j^* y_i) ∈ ℚ. Since x′ is rational, y·x′ = Σ_j ω_j (Σ_i c_{ij} x′_i) = 0 forces Σ_i c_{ij} x′_i = 0 for every j. Some column c_j = (c_{0j}, c_{1j}, c_{2j}) is nonzero, because y ≠ 0.

The standard inequalities h(Σ_{k≤D} z_k) ≤ Σ h(z_k) + log D, h(z z′) ≤ h(z) + h(z′) and h(σz) = h(z) give h(c_{ij}) ≤ D(h_ω + Y) + log D. Then h(c_j) ≤ Σ_i h(c_{ij}) ≤ log A₀. So the primitive integer vector (a, b, c) proportional to c_j satisfies max(|a|, |b|, |c|) ≤ A₀ and a n′ + b p′ + c q′ = 0.

**Case n′ > N₂: the hyperplane.** Substituting p′ = n′α − E₁ and q′ = n′β − E₂ gives n′γ = bE₁ + cE₂ with γ = a + bα + cβ. Since 1, α, β are independent and (a, b, c) ≠ 0, γ ≠ 0. Also γ ∈ K and h(γ) ≤ log 3 + 3 log A₀ + 2h₀, so |γ| ≥ κ. Therefore max(|E₁|, |E₂|) ≥ n′κ/(2A₀).

EffectiveRoth with n = 1 applies to both α and β, since n′ > N_R. It gives |E₁| = n′|α − p′/n′| > n′^{−3/2}, and likewise |E₂| > n′^{−3/2}. Hence
  P′ ≥ n′ · (n′κ/(2A₀)) · n′^{−3/2} = κ n′^{1/2}/(2A₀) > 1,
because n′ > (2A₀/κ)². This contradicts P′ ≤ 1. ∎

**Remark 4 (Littlewood).** Littlewood's conjecture asks for liminf n‖nα‖‖nβ‖ = 0. Theorem 2 shows that for algebraic pairs this liminf cannot be reached faster than n^{−ε}, and makes Schmidt's ineffective statement explicit. It is a lower bound and says nothing about whether the liminf is 0. Every approximation statement among the 41 has this one-sided form: the conclusion is always "|L(x)| is not too small". Littlewood for a given pair is an existence statement for good simultaneous approximations, and for badly approximable algebraic pairs outside a single cubic field it is, to our knowledge, still open. The entry does not move.

**Remark 5 (Lehmer).** Statement 31 (`LangSilvermanConjecture`: LangSilverman, OverGround, HeightGap) is about canonical heights on abelian varieties A of positive dimension over a fixed number field, with constants depending on the field degree. Lehmer's conjecture asks for h(α) ≥ c/deg α on G_m, uniformly as the degree grows. No statement among the 41 concerns G_m heights with degree uniformity, so the entry does not move.
