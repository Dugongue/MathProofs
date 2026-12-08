# Proofs

h denotes the absolute logarithmic Weil height. It is `absoluteLogHeight` in the Lean files (logHeight₁ divided by the degree). Throughout we use h(xy) ≤ h(x) + h(y) and h(x^n) = |n|·h(x).

## 1. Range of `Superelliptic`

Let f be squarefree of degree m. The cover s^N = f(t) is totally ramified with exponent 1 at each root of f. At ∞ the exponent is −m mod N. So all branch exponents are equal to 1 (and ∞ is unbranched or has exponent 1) iff m ≡ 0 or −1 mod N. This is the Lean condition m = aN or m + 1 = aN.

There are b = aN branch points, each with ramification index N. Riemann–Hurwitz gives 2g − 2 = −2N + aN(N − 1), so g = (N − 1)(aN − 2)/2.
- N = 2: g = a − 1, and g ≥ 2 iff a ≥ 3 iff a(N − 1) ≥ 3.
- N = 3: a = 1 gives g = 1 and a = 2 gives g = 4. So g ≥ 2 iff a ≥ 2 iff a(N − 1) ≥ 3.
- N ≥ 4: every a ≥ 1 gives g ≥ (N − 1)(N − 2)/2 ≥ 3, and a(N − 1) ≥ 3 always holds.

So the Lean side condition is exactly genus ≥ 2 within the class.

For s³ = q(t) with q a quartic, the exponents are (1, 1, 1, 1) at the roots and 2 at ∞. No unit multiple mod 3 makes them all equal, so no model of this curve lies in the class.

For the Fermat-type curve G = aX^N + bY^N − cZ^N with abc ≠ 0, the partial derivatives are multiples of X^(N−1), Y^(N−1), Z^(N−1). They vanish together only at 0, so `Smooth N G` holds.

## 2. Unit equations

Let x, y ∈ Γ satisfy ax + by = 1, and write x = ζ^k ∏γ_i^(n_i). Put n_i = 4q_i + e_i with 0 ≤ e_i ≤ 3, α = ζ^k ∏γ_i^(e_i) and u = ∏γ_i^(q_i). Then x = αu⁴ and h(α) ≤ 3Σh(γ_i). Likewise y = βv⁴ with h(β) ≤ 3Σh(γ_i).

The point P = (u, v, 1) lies on G = aαX⁴ + bβY⁴ − Z⁴, which is smooth of degree 4. Then

h_P(G) ≤ h(a) + h(α) + h(b) + h(β) ≤ h(a) + h(b) + 6Σh(γ_i).

Apply `SmoothPlane` with N = 4, i = 2 (P_2 = 1 ≠ 0) and j = 0. This gives h(u) ≤ A(1 + h_P(G) + log|D_K|) + B, where A = (15·4·d)^(2·10^8·d) and B = (15·4·d)^(4·10^15·d). Then h(x) ≤ h(α) + 4h(u). This proves Result 2, and y is symmetric.

Result 2' takes K = Q, Γ = ⟨−1, p ∈ S⟩ and x = a/c. Coprimality gives h(x) = log max(|a|, |c|).

The comparison constants are read from the Lean files:
- AbcInequalityRationals gives K = tower(3, 12n + 90) at ε = 1/(n + 1);
- AllDegrees.Siegel, applied to the curve X(1 − X)Y = 1 (genus 0, n = 3, δ = 3), gives slope 3^(2^420).

## 3. Counting

Write x = αu² and 1 − x = βv⁵ with α ∈ Γ/Γ² and β ∈ Γ/Γ⁵. Then βv⁵ = 1 − αu², so the solutions give points on the curve αu² = 1 − βv⁵. Its right-hand side has 5 distinct roots in v, so the curve is hyperelliptic of genus 2. The point (u, v) determines x.

There are at most |Γ/Γ²|·|Γ/Γ⁵| ≤ 2^(r+1)·5^(r+1) pairs (α, β). Each twisted curve has at most ack(11, 2 + d + 5) K-points by `UniformMordellCountSharp.Count`, where the argument is genus + [K:Q]. Multiplying gives Result 3.

Why base 10 is the least for this method: the cover with x a p-th power and 1 − x a q-th power has orbifold base (P¹; p at 0, q at 1, lcm(p, q) at ∞). It is hyperbolic iff 1/p + 1/q + 1/lcm < 1. The pairs (2, 3), (2, 4) and (3, 3) are Euclidean, and (2, 5) is hyperbolic with pq = 10.

## 4. Thue–Mahler

Write z_i = r·q_i + ρ_i with 0 ≤ ρ_i < r, and put c = ±m∏p_i^(ρ_i) and W = ∏p_i^(q_i). Let t = x/y and s = W/y. Then s^r = F(t, 1)/c.

The degree of F(t, 1) is r, or r − 1 when F(1, 0) = 0. In both cases the Lean condition holds with N = r and a = 1, and a(N − 1) = r − 1 ≥ 3. The nonzero discriminant of F makes F(t, 1) squarefree.

h_U(F(t, 1)/c) ≤ h_U(F) + (r + 1)h(c), and h(c) ≤ log|m| + (r − 1)Σ log p_i. Since gcd(x, y) = 1, h(t) = log max(|x|, |y|). Apply `Superelliptic` with d = 1.

The variant F = c·z^r is identical with W = z.

## 5. Euclidean blindness

For an orbifold-étale cover Y → (P¹, Δ) of degree n, the orbifold Riemann–Hurwitz formula gives χ(Y) = n·χ(P¹, Δ), where punctures count as multiplicity ∞. If χ = 0, then 2g − 2 + n_∞ = 0, so (g, n_∞) is (1, 0) or (0, 2). Both have 2g + n_∞ ≤ 2.

The listed types all have χ = 0:
- affine (2, 2): 2 − 1 − ½ − ½ = 0;
- projective (2,2,2,2): 2 − 4·½ = 0;
- projective (3,3,3), (2,4,4), (2,3,6): 2 minus the sum of (1 − 1/μ_i) is 0 in each case.

## 6. Slope barrier

Write a powerful F(t) as A²B³ with B squarefree. Then B·F(t) = (AB²)², and |B|³ ≤ |F(t)|, so h(B) ≤ (deg F/3)·h(t) + O(1).

Suppose a bound h(t) ≤ λ·h(B) + C holds on the twist family. Substituting gives h(t) ≤ λ(deg F/3)·h(t) + C′. This bounds t only if λ·deg F/3 < 1.

In `Superelliptic` the coefficient of h_U, which contains h(B), is at least (15(r+1))^(2·10^8) > 1. So nothing follows.

For quadratic F, each twist s² = B·F(t) is a conic with two places at infinity whenever B·disc is not a square. These are Pell conics, which is the residue already isolated in the companion packages.
