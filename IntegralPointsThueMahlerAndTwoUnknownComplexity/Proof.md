# Proofs

Notation and conventions are as in RationalPointsOnHigherGenusCurvesInNP: h is the absolute Weil height, d = [K:Q], and n is the input length. The Lean statement used is:

- **(SG)** `Arithmetic.IntegralPoints.AllDegrees.Siegel` (EffectiveMordellSharp.lean). Let G ∈ K[x, y] with total degree ≤ δ and `Type' (map i G) g n`, meaning G is irreducible over Q̄ and its function field has genus g and exactly n places at which x or y has a pole. Suppose 2 < 2g + n, coefficient heights ≤ H, and S is a finite set of finite places. Let P ∈ K² with G(P) = 0 and v(P_j) ≤ 1 for all v ∉ S. Then

  h(P_j) ≤ δ^(2^420)·(H + (Σ_{v∈S} log N v)/d + fieldTerm K), where fieldTerm K = log|D_K|/d + (1 + log d)^(2^55).

For K = Q we have fieldTerm Q = 0 + (1 + 0)^(2^55) = 1.

## 0. Every component has a place at infinity

Let C be an absolutely irreducible component of {G = 0} ⊂ A². If x is constant on C, then C is the line x = x₀ and y is a nonconstant function on its normalisation P¹, so y has a pole. Otherwise x is a nonconstant rational function on the normalisation C̃, so x has a pole. Hence n ≥ 1. If g ≥ 1 then 2g + n ≥ 3. So the non-hyperbolic components are exactly those with g = 0 and n ∈ {1, 2}.

## 1. Result 1

The witness is the S-integral point, encoded as in Lemma 2 of RationalPointsOnHigherGenusCurvesInNP. The verifier checks G(P) = 0 and S-integrality. We take S saturated: S is the set of all primes of K above a given finite list of rational primes p_1, …, p_s, so O_{K,S} = O_K[1/N] with N = ∏ p_i. The certificate supplies an exponent k (polynomial size, because the denominator of P_j has norm ≤ e^(d·h(P_j))). The verifier checks N^k·P_j ∈ O_K by testing whether the characteristic polynomial of N^k·P_j (a d×d determinant over Q) has integer coefficients, which takes polynomial time. For a non-saturated S the membership test needs ideal arithmetic in O_K, and computing O_K needs the squarefree part of disc f. We do not claim NP membership in that case. Short witnesses exist by the argument of Lemma 3 there, with (SG) in place of (AM). The parameters satisfy Σ log N𝔭 ≤ d·Σ log p_i ≤ n², so the height bound is ≤ C·n^(2^420+O(1)).

## 2. Result 2 (Thue)

Let F ∈ Z[x, y] be homogeneous of degree r ≥ 3 with disc F ≠ 0, and m ≠ 0.

The projective closure F(x, y) = m z^r is smooth. At a singular point, ∂_z gives r m z^(r−1) = 0, so z = 0. Then F_x = F_y = 0 at a point (x : y) with F(x, y) = 0, which would make (x : y) a repeated root, contradicting disc F ≠ 0. A smooth plane curve is absolutely irreducible, of genus (r − 1)(r − 2)/2 ≥ 1. Its points at infinity are the r distinct roots of F, so n = r and 2g + n > 2.

Apply (SG) with K = Q, S = ∅, δ = r, H = log max(H(F), |m|) (the coefficients of G = F − m are those of F and −m). For integers, h(x) = log max(1, |x|), so log max(|x|, |y|) ≤ r^(2^420)(log max(H(F), |m|) + 1). The witness length is O(r^(2^420)·n), polynomial. Verification is evaluation of F.

Comparison. Bugeaud–Győry give log max(|x|, |y|) ≤ c(r)·H(F)^(2r−2)(log H(F))^(2r−1)·log|m|, which is polynomial in H(F) = e^(h(F)) and hence exponential in the bit length of F. Aubry–Poulakis remark that polynomial-type bounds are known only for special classes (a root generating a CM field).

## 3. Result 3 (Thue–Mahler)

Let F be as above, m ≠ 0, and p_1, …, p_s primes, all given in binary. Let (x, y, z) be a solution with gcd(x, y) = 1. Write z_i = r q_i + ρ_i with 0 ≤ ρ_i < r, and put w = ∏ p_i^(q_i), X = x/w, Y = y/w ∈ Z_S = Z[1/p_1⋯p_s]. Then

    F(X, Y) = m' := m ∏ p_i^(ρ_i),   with log|m'| ≤ log|m| + (r − 1) Σ log p_i.

So (X, Y) is an S-integral point on the smooth curve F = m' (Section 2). By (SG) with S = {p_i}:

    h(X), h(Y) ≤ r^(2^420)(h(F) + log|m| + r Σ log p_i + 1),

where h(F) is the max coefficient log height, bounded by H(G) ≤ max(h(F), log|m'|) ≤ h(F) + log|m'|. Since gcd(x, y) = 1,

    log max(|x|, |y|) = h((x : y)) = h((X : Y)) ≤ h(X) + h(Y).

The projective height is at most the sum of the affine heights, place by place. This gives the stated bound. Each exponent satisfies z_i ≤ log_2|F(x, y)/m| ≤ (r·log max(|x|, |y|) + h(F) + log(r + 1))/log 2, which is polynomial. The witness is (x, y, z) and the verifier checks the equation and gcd(x, y) = 1. The number r^s of residue choices ρ plays no role in the verifier.

## 4. Result 4 (Lang–Hall)

The curve y² = x³ + ax + b with 4a³ + 27b² ≠ 0 is a smooth genus-1 affine curve with n = 1. Hence 2g + n = 3 > 2. Here δ = 3 and H = log max(1, |a|, |b|). By (SG) over Q with S = ∅, h(x) ≤ 3^(2^420)(H + 1), which gives the stated bound on |x|.

Hall's examples (Danilov's infinite family with 0 < |x³ − y²| ≪ |x|^(1/2)) give |x| ≫ |k|² infinitely often for k = y² − x³. So any bound |x| ≤ C|k|^e needs e ≥ 2. The announced exponent 3^(2^420) is consistent with this, as it must be. The qualitative statement "|x| ≤ |k|^C" follows from abc (classical). The value added here is the explicit exponent with an explicit constant.

## 5. Result 5 (D_2(N) on the class 𝒞)

Hardness. Manders–Adleman: "∃ x, y ∈ N: αx² + βy = γ" is NP-complete for α, β, γ ∈ N given in binary. These instances lie in 𝒞 (degree 2), so D_2(N) restricted to 𝒞 is NP-hard.

Membership. On input G ∈ Z[x, y], the NP machine guesses one Q-irreducible factor G₁ (by Mignotte–Gelfond, its coefficients have polynomial bit length) and checks G₁ | G by division. There are three cases.

- deg G₁ ≤ 2: run Lagarias' certificate check for nonnegative solutions of a binary quadratic equation (Lagarias, FOCS 1979; arXiv math/0611209). The certificate encodes a possibly exponentially large solution in Shanks-infrastructure form.
- G₁ absolutely irreducible and hyperbolic: guess a short solution (Result 1 with K = Q, S = ∅; an N-solution is a Z-solution) and check it.
- G₁ not absolutely irreducible: its rational points lie in a finite intersection of conjugate components, so they are short (Bézout bound) and can be guessed and checked.

By the promise defining 𝒞, one of these covers every solution.

Over Z: the hyperbolic and finite cases are identical. For degree ≤ 2, Z-solvability is the disjunction of four N-instances obtained by sign changes x ↦ ±x, y ↦ ±y, each in NP.

## 6. Result 6 (the residue)

Let C be a Q-defined absolutely irreducible component with g = 0.

(i) n = 1. The single place at infinity is Galois-stable, hence Q-rational, so the normalisation C̃ ≅ P¹ over Q, and C̃ minus that place is A¹. So x = p(t), y = q(t) with p, q ∈ Q[t]. Integrality of t: Q[t] is integral over Q[x, y], so some integer c ≠ 0 makes c·t integral over Z[x, y]. At an integral point, c·t is then a rational algebraic integer, so t ∈ (1/c)Z. The integral points are therefore the t ∈ (1/c)Z, in finitely many residue classes modulo a bounded modulus, at which p and q are integer-valued (plus finitely many images of singular points). Over N, add the semialgebraic conditions p(t), q(t) ≥ 0. A nonempty solution set contains a t whose size is polynomial in the root bounds of p, q and in the modulus. This yields NP membership, provided the parametrisation (p, q, c) has polynomial bit length. We expect that (it is a standard property of adjoint-based parametrisation from a rational place) but did not check it. Status: sketch.

(ii) n = 2. If both places at infinity are Q-rational, C̃ minus them is G_m, t and 1/t are integral up to a fixed constant, and there are finitely many short integral points. If the two places are conjugate over a quadratic field L, the integral points come from u·ε^k (u from a finite set, ε a unit of an order of L). These are Pell-type solutions of possibly exponential size. Decidability is classical. NP membership requires compact representations of u·ε^k together with congruence checks, as in Lagarias. We did not carry this out, so its status is OPEN.

## 7. Self-check (adversarial, once)

(a) Integral versus rational: (SG) is stated for v(P_j) ≤ 1 at all finite v ∉ S. With S = ∅ this means P_j ∈ O_K. Correct for Z.
(b) Thue: the Lean hypothesis is `Type' (map i G) g n` with Irreducible over Q̄, which holds for smooth plane curves. The places "where x or y has a pole" are exactly the r points at infinity. ✓.
(c) Thue–Mahler: the reduction keeps the equation over Q; only S grows. The field term is 1. ✓.
(d) Uniformity: every constant is explicit and independent of the instance. NP holds uniformly in r, s, m, F.
(e) Manders–Adleman inputs are in 𝒞 and in N. Their NP-hardness is for the N-version only. Over Z, hardness is not claimed.
