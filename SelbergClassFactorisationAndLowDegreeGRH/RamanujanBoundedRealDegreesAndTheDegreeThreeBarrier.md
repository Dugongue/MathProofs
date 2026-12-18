# Ramanujan-bounded real degrees and the degree-three barrier

## Headline

The degree-3 barrier for the sampling construction of real-degree members of the Selberg class is not a barrier of the construction. It comes from one Cauchy–Schwarz step. With a pointwise Bessel-kernel estimate in its place, the same operators give the following. The extended class S# contains Ramanujan-bounded members (indeed |a(n)| ≤ 1 and a(n) → 0) of every real degree d > 1+√2 ≈ 2.414, with any single gamma factor Γ(ds/2 + μ), Re μ ≥ 0, and any root number (Theorem 3). If, for some θ < 1/3, every interval [x, x + x^θ] contains ≫ x^θ/log x primes, then S contains primitive entire members of every non-integer degree in (D(θ), 3), where D(θ) → 1+√2 as θ → 0 (Theorem 4). So the Kaczorowski–Perelli degree conjecture restricted to (2.42, 3) would force infinitely many prime-deficient intervals of length x^θ, for every θ < 1/3.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Every single gamma factor occurs: for d > 2 (S#) or d > 80/19 (S), every μ ∈ ℂ with Re μ ≥ 0, every ω with \|ω\| = 1, and every large Q, there is an entire F with Λ(s) = Q^s Γ(ds/2 + μ) F(s) = ω \overline{Λ(1 − s̄)}. Hence every (d, ξ, ω) with Re ξ ≥ −1 occurs in those degrees | PROVED |
| 2 | Kernel lemma and refined coefficient estimate: the coefficient at n in a cell at scale X is ≪ ‖E B e_n‖ ≪ M^{−1}(X/M²)^{E(α,ρ)} + (terms decaying in X), with E(α,ρ) = [2dα + 1 − (d−1)(dρ−1)] / (2d(dρ−1)) | PROVED |
| 3 | S# with Ramanujan bound below 3: every real d > 2 occurs with a(n) ≪ n^{κ(d)+ε}, κ(d) = (1+2d−d²)/(2d(d−1)); for d > 1+√2 the coefficients satisfy \|a(n)\| ≤ 1 and a(n) → 0 (any single gamma factor, any ω) | PROVED |
| 4 | Under P(θ) (primes in all intervals [x, x+x^θ]), S contains entire members with completely multiplicative coefficients of every real degree d > D(θ) = max(2/(1−θ), d_θ); D(θ) < 3 iff θ < 1/3, D(0⁺) = 1+√2, D(1/2) = 4, D(0.525) = 80/19 | CONDITIONAL (P(θ)); the case θ = 0.525 is PROVED |
| 5 | Consequences for (2,3): under P(θ), θ < 1/3, every non-integer degree in (D(θ), 3) occurs, primitively, with every ω and every ξ with Re ξ ≥ −1. Contrapositive: if S has no element of non-integer degree in (D(θ), 3), then P(θ) fails | CONDITIONAL (P(θ)); the contrapositive is PROVED |
| 6 | Correction of the barrier in [DS]: the method's constraint set with the refined estimate is nonempty iff d > D(θ) (S), and gives bounded coefficients in S# iff d > 1+√2. The barrier "no prime input reaches below 3" of [DS] Proposition 4 is an artefact of one estimate | PROVED (about the method) |
| 7 | Multiple gamma factors: every finite family (λ_j, μ_j) with Re μ_j ≥ 0 and every λ_j > 1 (S#), resp. λ_j > 40/19 (S), occurs, together with arbitrary automorphic factors, with any ω | PROVED (by products) |
| 8 | Degrees in (2, 1+√2] \ ℕ for S# with Ramanujan bound, in (2, 80/19] \ ℕ for S unconditionally; multi-factor data with some λ_j ≤ 1 not obtained by Gauss multiplication | OPEN |

Sources. "Unrefereed December 2026 preprint" refers to: A. Shaibat, "Real degrees in the Selberg class", Hexagon 2612.03803; Q. Gu, "Counterexamples to Selberg's orthogonality conjectures", Zenodo record 25302608. Neither is used beyond what the repository note below already verifies. The base of everything here is the unrefereed repository note SelbergClassCounterexampleCrossings, file DegreeSpectrumOfTheExtendedSelbergClass.md, cited as [DS] with its numbering: Lemma 1.2 (derivative and point values), Lemma 1.3 (trace), Proposition 1.4 (error operator), §1.4–1.5 (coefficients, functional equation), Lemma 2.1 (cell mass), Proposition 2.2, Lemma 2.3 (composite terms), Theorem 3, Proposition 4 (barrier), Proposition 6 (primitivity), Open question Q5. Classical inputs: Weber's first exponential integral and the standard bounds for Bessel functions (G. N. Watson, A Treatise on the Theory of Bessel Functions, §3.31, §7.21, §13.3); unitarity of the Hankel transform of order ≥ −1/2 on L²((0,∞), p dp) (E. C. Titchmarsh, Introduction to the Theory of Fourier Integrals, Ch. VIII); the Brun–Titchmarsh inequality (Montgomery–Vaughan, Mathematika 20 (1973)); Baker–Harman–Pintz, Proc. London Math. Soc. 83 (2001).

## Notation and setting (as in [DS])

S# and S are as in [DS]: Dirichlet series with a functional equation Λ(s) = Q^s ∏Γ(λ_j s + μ_j) F(s) = ω \overline{Λ(1 − s̄)}, λ_j > 0, Re μ_j ≥ 0, |ω| = 1; S adds a(1) = 1, a(n) ≪ n^ε, and an Euler product with log-coefficients b(p^k) ≪ p^{kθ}, θ < 1/2. Invariants: d = 2Σλ_j, q = (2π)^d Q² ∏λ_j^{2λ_j}, ξ = 2Σ(μ_j − 1/2).

Fix real d > 2 and M > 1, Y = √M, D = d/2, ν = d/2 − 1, r(x) = (x/M)^{1/d}, ℓ(x) = 1 + max(0, log x), μ_c(dr) = r^{c−1} dr, e_t(r) = exp(−π t r²). Dyadic scales X ∈ {2^j Y}, J_X = [X, 2X). Parameters: ρ ∈ (2/d, 1), h = 1 − ρ, α ∈ (1/(2d), 1/d). Cells: each J_X with X ≥ Y is cut into ⌈X^ρ⌉ equal half-open cells of length H = H_X ∈ [X^h/2, X^h]. For S#: the Hilbert space ℋ = L²(x^{2α}dx) ⊕ ℓ²({1} ∪ [Y,∞)∩ℕ, n^{2α}), sample space 𝒫 = ℓ²(n ≥ Y, n^{2α}), N_I = number of integers in the cell I. For S: ℋ = L²(dm) with dm = x^{2α}ℓ(x)^{−4}dx + Σ_n n^{2α}ν(n)δ_n, ν completely multiplicative with ν(p) = 1_{p>Y}ℓ(p)^{−3}, sample space 𝒫 = ℓ²(primes p > Y; p^{2α}ν(p)), N_I = number of primes in I. The operator B (cell means of the samples, put on the whole cell, continuous part and all atoms of positive mass, zero below Y and at the atom 1), the restriction S, the evaluation ev at the atom 1, the error operator E (continuous part −u on (0,Y), ū_I − u on cells; atomic part −u(1) at 1 and ū_I − u(n) at atoms n ∈ I, where u = T b_c and ū_I is the mean of u over the sample points of I) and 𝒦 = (I − E)^{−1}B are exactly those of [DS] §1.2–1.4 and §2.

---

## 1. Theorem 1 (PROVED). Every single gamma factor

**Theorem 1.** Let μ ∈ ℂ with Re μ ≥ 0 and ω ∈ ℂ with |ω| = 1.

(a) For every real d > 2 there is M₀ such that for every M ≥ M₀ there is an entire F ∈ S# with a(1) = 1, a(n) = 0 for 1 < n < √M, and

  Λ(s) = (Mπ^{−d/2})^s Γ(ds/2 + μ) F(s) = ω \overline{Λ(1 − s̄)}.

(b) The same holds in S for every real d > 80/19, with completely multiplicative coefficients, a(p) = 0 for p ≤ √M and |a(p)| ≤ C p^{−β} for some β > 0.

In both cases q_F = d^d M², ξ_F = 2μ − 1, and the root number is ω. So every triple (d, ξ, ω) with Re ξ ≥ −1, |ω| = 1 and d in these ranges occurs, with every conductor q ≥ q₀(d, ξ).

*Reduction to real μ.* Write μ = μ₀ + iγ with μ₀ ≥ 0 real and put τ = 2γ/d. If G has data (Q, Γ(ds/2 + μ₀), ω_G), then F(s) = G(s + iτ) has coefficients a_G(n)n^{−iτ}, which keeps a(1) = 1, the Ramanujan bound and the Euler product, and Λ_F(s) = Q^{−iτ}Λ_G(s + iτ). This gives the gamma factor Γ(ds/2 + μ) and root number ω_G Q^{−2iτ}. Since ω_G is arbitrary below, so is ω_F. From now on μ ≥ 0 is real.

### 1.1 The transform with a shift

Put c = d + 4μ ≥ d > 2. Let T_c be the isometric involution of L²(μ_c) from [DS] §1.1, determined by T_c e_t = t^{−c/2} e_{1/t}. Define, for B on (0,∞),

  𝒯B = r^{2μ} T_c(r^{−2μ}B).

The map B ↦ r^{−2μ}B is unitary from L²(μ_d) onto L²(μ_c), since r^{−4μ} r^{c−1} = r^{d−1}, and from L²(μ_{d+2}) onto L²(μ_{c+2}). Hence 𝒯 is an isometric involution of L²(μ_d), 𝒯(r^{2μ}e_t) = t^{−c/2} r^{2μ} e_{1/t}, and the span of {r^{2μ}e_t} is dense in L²(μ_d) and in L²(μ_d + μ_{d+2}). (This is the density statement of [DS] §1.1 for c in place of d, transported by the unitary map.) In the variable x = M r^d write (Tb)(x) = (𝒯B)(r) for b(x) = B(r); T is an isometric involution of L²(dx). Put g_t(x) = r(x)^{2μ} e_t(r(x)), so T g_t = t^{−c/2} g_{1/t}.

For ω with |ω| = 1 let R_ω b = ω \overline{T b}. T has a real kernel (Lemma 2.1 below; on the Gaussian span this is visible from T g_t = t^{−c/2} g_{1/t}), so T commutes with complex conjugation. Hence R_ω is real-linear, R_ω² b = ω \overline{T(ω \overline{Tb})} = ω ω̄ T²b = b, and R_ω is an isometry of L²(dx) viewed as a real Hilbert space with inner product Re∫ f ḡ dx.

**Lemma 1.1** (the analogue of [DS] Lemma 1.2). Let b ∈ L²(dx) be supported in J_Z, X > 0, v = (XZ/M²)^{1/d}, u = Tb (or u = R_ω b, which has the same modulus). Then u has a locally absolutely continuous representative with

  ‖x u′‖_{2,X} ≤ C v ‖b‖₂,  sup_{J_X} |u| ≤ C X^{−1/2} v ‖b‖₂,  ‖u‖_{2,X} ≤ C min(1, v) ‖b‖₂.

*Proof.* Write B(r) = b(Mr^d), B₁ = r^{−2μ}B and w = T_c B₁, so u = r^{2μ} w. By [DS] (1.1) with c in place of d, w′ = −2πr G with G = T_{c+2}B₁, and by isometry in dimension c+2,

  ‖G‖²_{μ_{c+2}} = ∫|B|² r^{−4μ} r^{c+1} dr = ∫ r²|B|² dμ_d ≤ (2Z/M)^{2/d} ‖b‖₂²/(Md) =: β².

On a dyadic shell [R, 2R], Cauchy–Schwarz gives ∫_R^{2R}|w′| dr ≤ 2π(∫|G|² r^{c+1} dr)^{1/2}(∫_R^{2R} r^{1−c} dr)^{1/2} ≤ Cβ R^{1−c/2}. This is summable over R ≥ r₀ because c > 2. So w has a limit at ∞, which is 0 because w ∈ L²(μ_c), and |w(r)| ≤ Cβ r^{1−c/2}. Then |u(r)| ≤ Cβ r^{2μ+1−c/2} = Cβ r^{1−d/2}. At r_X = (X/M)^{1/d} this is C X^{−1/2} v ‖b‖₂, the same number as in [DS]. The L²-bound follows from the sup bound and ‖u‖₂ = ‖b‖₂.

For the derivative, x u′ = (r/d) du/dr = (2μ/d) u + (1/d) r^{2μ+1} w′. The first term has ‖·‖_{2,X} ≤ C min(1,v)‖b‖₂ ≤ C v ‖b‖₂. For the second, dx = Md r^{d−1}dr and r^{4μ+2} · r² · r^{d−1} = r² · r^{c+1}, so

  ‖r^{2μ+1} w′‖²_{2,X} = 4π² M d ∫_{shell} r² |G|² r^{c+1} dr ≤ 4π² M d (2X/M)^{2/d} β² = C v² ‖b‖₂². ∎

### 1.2 Proof of Theorem 1

Repeat [DS] §1 (for (a)) and §2 (for (b)) with these changes.

- The test functions are, for t > 0, f_t^{(1)} = g_t − R_ω g_t and f_t^{(2)} = i g_t − R_ω(i g_t). Both lie in Fix(−R_ω) = {f : R_ω f = −f}, because R_ω is an involution. Both are bounded near 0 (μ ≥ 0) and decay like exp(−c x^{2/d}), so they lie in ℋ.
- All spaces are real Hilbert spaces of complex functions, with inner products Re⟨·,·⟩. E is defined with u = R_ω b_c, so it is real-linear. ev is b ↦ Re b(1). Lemma 1.1 replaces [DS] Lemma 1.2 verbatim, so Proposition 1.4 and Proposition 2.2 of [DS] hold. The identity E ιf = ιf − B S ιf for f ∈ Fix(−R_ω) is proved as [DS] (1.4): there u = R_ω f = −f, and the identification step uses convergence in L²(μ_d + μ_{d+2}), which the two unitary maps of §1.1 transport to the isometries of T_c and T_{c+2}.
- Riesz representation over ℝ on 𝒫 produces complex coefficients c_n with ev 𝒦 s = −Re Σ c_n s_n. The conclusion of [DS] (1.6) becomes Re Σ_n a(n) f(n) = 0 for f = f_t^{(1)}, f_t^{(2)}. In case (b), [DS] Lemma 2.3 and the contraction hold verbatim for complex c (the bounds use only moduli).
- Let Θ(t) = Σ a(n) g_t(n). Write P = Θ(t) and z = ω̄ t^{−c/2} Θ(1/t). The two test identities say Re(P − z) = 0 and Im(P + z) = 0, so P = z̄, that is

  Θ(t) = ω t^{−c/2} \overline{Θ(1/t)} = ω t^{−d/2−2μ} \overline{Θ(1/t)}.

- Mellin transform. For Re s > 1, ∫₀^∞ g_t(n) t^{ds/2+μ} dt/t = r^{2μ}(πr²)^{−ds/2−μ}Γ(ds/2+μ) = π^{−μ}(Mπ^{−d/2})^s Γ(ds/2+μ) n^{−s}, with r = r(n). Hence

  Λ(s) := π^{−μ}(Mπ^{−d/2})^s Γ(ds/2+μ)F(s) = ∫₁^∞ [Θ(t) t^{ds/2+μ} + ω \overline{Θ(t)} t^{d(1−s)/2+μ}] dt/t.

  Θ(t) decays exponentially as t → ∞ (as in [DS] §1.5; the factor r^{2μ} is polynomial), so the right side is entire of order ≤ 1. It satisfies \overline{Λ(1 − s̄)} = ω̄ Λ(s). Dividing by Γ gives F entire of finite order.

The constant π^{−μ} does not affect Q. Conductor: (2π)^d (Mπ^{−d/2})²(d/2)^d = d^d M². ∎

---

## 2. The kernel and the refined coefficient estimate (PROVED)

**Lemma 2.1** (kernel). Let μ ≥ 0, ν′ = ν + 2μ = c/2 − 1, and for x, y > 0 let z = (xy/M²)^{1/d}. For b ∈ L²(dx) bounded with compact support in (0,∞),

  (Tb)(x) = ∫₀^∞ K(x,y) b(y) dy,  K(x,y) = (2π/(Md)) z^{−ν} J_{ν′}(2πz),

with absolute convergence, and Tb is continuous. Moreover, with a constant C = C(d, μ),

  |K(x,y)| ≤ (C/M) min(1, z^{−(d−1)/2}),  |x ∂_x K(x,y)| = |y ∂_y K(x,y)| ≤ (C/M) max(1, z) min(1, z^{−(d−1)/2}).

*Proof.* The Hankel transform H_c B(r) = 2π r^{1−c/2} ∫₀^∞ B(p) J_{c/2−1}(2πrp) p^{c/2} dp is, after the substitution B(p) = p^{(1−c)/2}·(function in L²(dp)), the Hankel transform of order c/2 − 1 ≥ −1/2. It is therefore unitary on L²(μ_c) (Titchmarsh, Ch. VIII), and its value on bounded compactly supported B is the absolutely convergent integral. Weber's integral ∫₀^∞ e^{−πtp²}J_{ν′}(2πrp)p^{ν′+1}dp = (2πr)^{ν′}(2πt)^{−ν′−1}e^{−πr²/t} (Watson §13.3) gives H_c e_t = t^{−c/2}e_{1/t}. So H_c = T_c on a dense span, hence everywhere. Then 𝒯B(r) = 2π r^{2μ−ν′} ∫ p^{−2μ}B(p) J_{ν′}(2πrp) p^{ν′+1} dp. Substituting y = Mp^d (dp = dy/(Md p^{d−1})) and using r^{2μ−ν′} = r^{−ν} and p^{ν′+1−2μ−(d−1)} = p^{−ν}, we get the formula for K.

Bounds. For order κ > −1 one has |J_κ(t)| ≤ C_κ min(t^κ, t^{−1/2}) (power series near 0, Watson §3.31; Hankel asymptotics, §7.21). With κ = ν′ > 0 this gives |z^{−ν}J_{ν′}(2πz)| ≤ C min(z^{2μ}, z^{−ν−1/2}) ≤ C min(1, z^{−(d−1)/2}). Next, J′_{ν′} = J_{ν′−1} − (ν′/t)J_{ν′} with ν′ − 1 > −1, so

  z ∂_z [z^{−ν}J_{ν′}(2πz)] = −(ν+ν′) z^{−ν}J_{ν′}(2πz) + 2π z^{1−ν} J_{ν′−1}(2πz).

For z ≤ 1 both terms are ≤ C z^{2μ} ≤ C. For z ≥ 1 both are ≤ C z^{1−ν−1/2} = C z · z^{−(d−1)/2}. Finally x∂_x z = y∂_y z = z/d. ∎

**Proposition 2.2** (refined estimate). Assume, besides the constraints of [DS] (ρ > 2/d, 1/(2d) < α < 1/d, and for S: h > θ in a prime hypothesis that gives N_I ≍ H/ℓ(X)), the additional constraint

  ρ > α + 3/(2d).

Put E = E(α,ρ) = [2dα + 1 − (d−1)(dρ−1)] / (2d(dρ−1)). Let n be a sample point (an integer ≥ Y for S#, a prime > Y for S) in a cell I ⊂ J_X, and let e_n be its unit coordinate vector (or z e_n with |z| = 1). Then, with κ_I = H/N_I (≤ 4/3 for S#, ≤ Cℓ(X) for S),

  (a) |ev E B e_n| ≤ C κ_I M^{−1} min(1, (X/M²)^{−(d−1)/(2d)});
  (b) ‖E B e_n‖_ℋ ≤ C κ_I Ψ_M(X), where

  Ψ_M(X) = M^{−1/2} min(1, (X/M^{3/2})^{−(d−1)/(2d)}) + M^{−1/4}·1[X ≤ M^{3/2}] + M^{−1}(X/M²)^{E}.

*Proof.* (B e_n)_c = (1/N_I)1_I, so u = T(B e_n)_c is given by Lemma 2.1:

  |u(x)| ≤ Cκ_I M^{−1} min(1, w^{−(d−1)/2}),  |x u′(x)| ≤ Cκ_I M^{−1} max(1,w) min(1, w^{−(d−1)/2}),

where w = w(x) = (xX/M²)^{1/d} (the factor 2^{1/d} from y ∈ [X, 2X] goes into C). For the operator R_ω the same bounds hold.

(a) ev E B e_n = −Re(z u(1)), and w(1)^d = X/M².

(b) We bound the three parts of E B e_n.

*Below Y.* ∫₀^Y |u|² x^{2α} dx ≤ Cκ_I² M^{−2} ∫₀^Y min(1, (xX/M²)^{−(d−1)/d}) x^{2α} dx. Since 2α − (d−1)/d > −1, this is ≤ Cκ_I² M^{−2} Y^{1+2α} min(1, (XY/M²)^{−(d−1)/d}). With Y = M^{1/2} and α < 1/2, the square root is ≤ Cκ_I M^{−1/2} min(1, (X/M^{3/2})^{−(d−1)/(2d)}). The atom 1 contributes |u(1)|, which is smaller (part (a)).

*At scales X′ ≥ Y.* On a cell I′ ⊂ J_{X′} every output value (continuous or atomic) is ū_{I′} − u(·), where ū_{I′} is a mean of values of u on the closure of I′. So its modulus is ≤ min(2 sup|u|, H_{X′} sup|u′|) ≤ 2 sup|u| · min(1, X′^{−ρ}·C max(1,w)), using H_{X′}/x ≤ X′^{−ρ} on J_{X′}. The weighted mass of J_{X′} (continuous plus atoms) is ≤ C X′^{1+2α}. Hence the part of ‖E B e_n‖ on J_{X′} is at most

  t(X′) := C κ_I M^{−1} X′^{α+1/2} min(1, w^{−(d−1)/2}) min(1, X′^{−ρ} max(1,w)),  w = (X′X/M²)^{1/d}.

*Scales with w ≤ 1.* These exist only if XY ≤ M², i.e. X ≤ M^{3/2}, and then X′ ≤ M²/X ≤ M^{3/2}. Here t(X′) ≤ Cκ_I M^{−1}X′^{α+1/2−ρ}. Summing dyadically over Y ≤ X′ ≤ M^{3/2} gives ≤ Cκ_I M^{−1} M^{(3/2)(α+1/2−ρ)₊} log M. Since α + 1/2 − ρ < 1/2 − 1/d, this is ≤ Cκ_I M^{−1/4}.

*Scales with w ≥ 1.* Use min(1, s) ≤ s^λ for λ ∈ [0,1]:

  t(X′) ≤ Cκ_I M^{−1} (X/M²)^{(λ−(d−1)/2)/d} X′^{σ(λ)},  σ(λ) = α + 1/(2d) − λ(ρ − 1/d).

Let λ* = (α + 1/(2d))/(ρ − 1/d). Then λ* ∈ (0,1) exactly because ρ > α + 3/(2d). Fix δ > 0 with λ* ± δ ∈ [0,1], and let X₀ = (X/M²)^{1/(dρ−1)}, so that (X/M²)^{1/d} = X₀^{ρ−1/d}. Use λ = λ* − δ for X′ ≤ X₀ (then σ = δ(ρ−1/d) > 0) and λ = λ* + δ for X′ > X₀ (then σ < 0). Both dyadic sums are geometric and dominated by their terms at X₀. The two resulting bounds coincide:

  Σ t(X′) ≤ Cκ_I M^{−1} (X/M²)^{(λ*−(d−1)/2)/d} = Cκ_I M^{−1}(X/M²)^{E}.

(If X₀ < 1, only the second branch occurs and the bound is the same or smaller.) One checks (λ* − (d−1)/2)/d = E by clearing denominators. ∎

*Remark.* The bound of 2612.03803 and [DS] was |c_n| ≤ ε(M)‖𝒦‖ ‖B e_n‖ with ‖B e_n‖ ≍ X^α H^{−1/2}κ_I^{1/2}. That is a Cauchy–Schwarz estimate which treats B e_n as an arbitrary vector of that norm. Proposition 2.2 uses that B e_n is one cell indicator, whose image under T has the explicit Bessel profile. All of the gain is at the output scale X₀ ≪ X, where the cells of J_{X₀} can no longer resolve u.

---

## 3. Theorem 3 (PROVED). S# with Ramanujan bound below degree 3

**Theorem 3.** Let d > 2, μ ∈ ℂ with Re μ ≥ 0, |ω| = 1. For all large M, the function F ∈ S# of Theorem 1(a) can be taken with

  a(n) ≪_{M,ε} n^{κ(d)+ε},  κ(d) = (1 + 2d − d²)/(2d(d−1)),  and sup_{n>1} |a(n)| ≤ C M^{−1/4}.

In particular, for every real d > 1 + √2 there are entire F ∈ S# of degree d, with any single gamma factor Γ(ds/2 + μ), any root number and every large conductor, such that a(1) = 1, |a(n)| ≤ 1 for all n and a(n) → 0 polynomially. They satisfy the Ramanujan axiom of S.

*Proof.* As in [DS] §1.4, c_n = −ev E 𝒦 e_n (with z e_n, |z| = 1, for the real-linear case: |c_n| = max_z |ev E 𝒦(z e_n)|). Since 𝒦 = (I−E)^{−1}B = B + (I−E)^{−1}E B and ev B = 0,

  ev E 𝒦 e_n = ev E B e_n + ev E (I−E)^{−1} E B e_n.

By [DS] Proposition 1.4, ‖ev E‖ ≤ ε(M) → 0 and ‖(I−E)^{−1}‖ ≤ 2. Proposition 2.2 with κ_I ≤ 4/3 gives |c_n| ≤ C Ψ_M(n). As n → ∞, Ψ_M(n) ≪_M n^{max(E, −(d−1)/(2d))} = n^E, since E + (d−1)/(2d) = (2dα+1)/(2d(dρ−1)) > 0. Uniformly, Ψ_M ≤ C M^{−1/4}: for X ≥ M² the last term is ≤ M^{−1}(X/M²)^E, which is ≤ M^{−1} when E ≤ 0. For Y ≤ X < M² it is ≤ M^{−1}M^{(3/2)|E|} ≤ M^{−1/4}, because |E| ≤ (d−1)/(2d) < 1/2 when E < 0, and it is ≤ M^{−1} when E > 0. (When E > 0 the coefficients may grow, which is the case d < 1+√2.)

It remains to optimise E over the admissible region 1/(2d) < α < 1/d, 2/d < ρ < 1, ρ > α + 3/(2d). The region is nonempty for every d > 2. E increases in α. It decreases in ρ, because E = −(d−1)/(2d) + (2dα+1)/(2d(dρ−1)). The infimum, as α ↓ 1/(2d) and ρ ↑ 1, is

  [2 − (d−1)²]/(2d(d−1)) = κ(d),

and κ(d) < 0 iff d > 1+√2. For d > 1+√2 choose admissible (α, ρ) with E < 0; then |a(n)| ≤ C M^{−1/4} ≤ 1 for large M, and a(n) ≪ n^E. ∎

*Comparison.* [DS] Theorem 1 gives a(n) ≪ n^{3/(2d)−1/2+ε}. Since (1+2d−d²)/(d−1) < 3 − d for d > 2, κ(d) is smaller for every d > 2. The threshold for bounded coefficients moves from 3 to 1+√2. This answers [DS] Q5 ("does S# contain non-integer degrees d ∈ (2,3] with a(n) ≪ n^ε?") affirmatively on (1+√2, 3].

*Consistency.* The coefficients satisfy Kaczorowski–Perelli's standard-twist necessary condition ([DS] Proposition 7): divergence of Σ|a(n)|n^{−σ} for σ < (d+1)/(2d) needs only a(n) not to decay faster than n^{−(d−1)/(2d)}, and −E < (d−1)/(2d).

---

## 4. Theorem 4 (CONDITIONAL on P(θ); PROVED for θ = 0.525). Real degrees in S below 3

Hypothesis P(θ): there are c, x₀ > 0 with π(x + x^θ) − π(x) ≥ c x^θ/log x for x ≥ x₀. It is known for θ = 0.525 (Baker–Harman–Pintz), it follows from RH for every θ > 1/2, and it is conjectured for every θ > 0. Nothing below θ = 1/2 is known, even under RH.

For θ ∈ [0,1) put k = 1 − θ,

  d_θ = [(1+k) + √((1+k)² + 4k)]/(2k)  (the larger root of (d−1)(kd−1) = 2),  D(θ) = max(2/(1−θ), d_θ).

Values: D(0⁺) = 1 + √2 ≈ 2.414; D(0.2) ≈ 2.711; D(1/3) = 3 (both entries equal 3); D(1/2) = 4; D(0.525) = 80/19 ≈ 4.211 (here 2/(1−θ) dominates, d_θ ≈ 3.68). D(θ) < 3 iff θ < 1/3.

**Theorem 4.** Assume P(θ). Let d > D(θ) be real, μ ∈ ℂ with Re μ ≥ 0, |ω| = 1. For all large M there is an entire F ∈ S with completely multiplicative coefficients, a(p) = 0 for p ≤ √M, |a(p)| ≤ ½ p^{−β}ℓ(p)^{−3/2} for some β = β(d,θ) > 0, and

  Λ(s) = (Mπ^{−d/2})^s Γ(ds/2 + μ) F(s) = ω \overline{Λ(1 − s̄)}.

**Feasibility.** We need α, ρ with 1/(2d) < α < 1/d, 2/d < ρ < 1 − θ, ρ > α + 3/(2d) and E(α,ρ) < 0, i.e. 2dα + 1 < (d−1)(dρ−1). Letting α ↓ 1/(2d) and ρ ↑ 1−θ, the conditions become 2/d < 1 − θ and 2 < (d−1)(d(1−θ)−1). The second holds iff d > d_θ, because the quadratic has positive leading coefficient and its smaller root is negative. By strictness we may fix admissible (α, ρ) and put h = 1 − ρ > θ. Fix β with 0 < β < min(1/8, −E).

**Lemma 4.1** (composites, square-root weights). Under P(θ), for every cell I ⊂ J_X (X ≥ Y), N_I ≥ c′H/ℓ(X), and

  Σ_{n ∈ I, Ω(n) ≥ 2, ν(n) > 0} ν(n)^{1/2} ≤ C H ℓ(X)^{−5/2}(δ_Y + ℓ(X)^{−1/2}),  δ_Y = ∏_{p>Y}(1 − ℓ(p)^{−3/2}/p)^{−1} − 1 → 0.

*Proof.* The bound for N_I follows from P(θ) as in [DS] Lemma 2.1, since h > θ. For the sum we argue as in that lemma, with ν^{1/2} in place of ν; ν^{1/2} is completely multiplicative with ν^{1/2}(p) = ℓ(p)^{−3/2}. Fix δ ∈ (0, h/2). First take composites n = qp with p ≥ X^{1−δ} prime, so 1 < q ≤ 2X^δ. Here p lies in an interval of length ≥ X^{h−δ}/4, and Brun–Titchmarsh gives ≤ CH/(qℓ(X)) choices of p for each q. Since ν^{1/2}(qp) ≤ ν^{1/2}(q) Cℓ(X)^{−3/2}, these contribute ≤ CHℓ(X)^{−5/2} Σ_{q>1} ν^{1/2}(q)/q = CHℓ(X)^{−5/2}δ_Y. The sum Σ_p 1/(pℓ(p)^{3/2}) converges, so δ_Y → 0. In the remaining composites every prime factor is < X^{1−δ}. Group the prime factors into n = rs with r, s ≥ X^{δ/2}; then ν^{1/2}(n) ≤ ℓ(r)^{−3/2}ℓ(s)^{−3/2} ≤ Cℓ(X)^{−3}. There are ≤ H + 1 integers in I. ∎

*Proof of Theorem 4.* We use the setting of [DS] §2 with P(θ) in place of Baker–Harman–Pintz, and with Theorem 1's operator R_ω. [DS] Proposition 2.2 gives ‖E‖, ‖ev E‖ = o(1) and ‖B‖, ‖𝒦‖ ≤ C. Proposition 2.2 above applies with κ_I ≤ Cℓ(X). For sequences c = (c_p)_{p>Y} put

  N₁(c) = ‖c‖_* = (Σ_p |c_p|²/(p^{2α}ν(p)))^{1/2},  N₂(c) = sup_p |c_p| p^β ν(p)^{−1/2},

and work on 𝔅 = {N₁ ≤ r, N₂ ≤ η} with η = 1/2 and r ≤ 1/2 the radius of [DS] §2. 𝔅 is complete for N = N₁/r + N₂/η. For c ∈ 𝔅 the completely multiplicative a_c satisfies |a_c(n)| ≤ η^{Ω(n)} n^{−β} ν(n)^{1/2} ≤ 1. Let Φ(c)_p = −(ev + L_c)(𝒦 e_p) (real-linear version: the maximum over z e_p as in §3), with L_c from [DS] Lemma 2.3. Exactly as above,

  (ev + L_c)(𝒦 e_p) = ev E B e_p + L_c(B e_p) + (ev E + L_c)(I−E)^{−1} E B e_p.

*N₁.* As in [DS]: N₁(Φ(c)) ≤ (‖ev E‖ + Cr²)‖𝒦‖ ≤ r for small r and large M, and N₁(Φ(c) − Φ(c′)) ≤ Cr‖𝒦‖ N₁(c − c′).

*N₂, the linear terms.* By Proposition 2.2, |ev E B e_p| + (‖ev E‖ + Cr²)·2‖E B e_p‖ ≤ Cℓ(p)Ψ_M(p). After multiplying by p^β ν(p)^{−1/2} = p^β ℓ(p)^{3/2}, each of the three terms of Ψ_M tends to 0 uniformly in p ≥ Y as M → ∞:
- M^{−1/2}min(1,(p/M^{3/2})^{−(d−1)/(2d)}) p^β ℓ(p)^{5/2} is largest near p = M^{3/2} and is ≪ M^{−1/2+3β/2}(log M)^{5/2};
- M^{−1/4}1[p ≤ M^{3/2}]p^βℓ(p)^{5/2} ≪ M^{−1/4+3β/2}(log M)^{5/2};
- M^{−1}(p/M²)^E p^β ℓ(p)^{5/2} is decreasing for p ≥ M² (E + β < 0) and is ≪ M^{−1+(3/2)|E|+2β}(log M)^{5/2} on [Y, M²], with (3/2)|E| < 3/4 and 2β < 1/4.

*N₂, the composite term.* L_c(B e_p) = N_I^{−1} Σ_{m ∈ I, Ω(m) ≥ 2, ν(m)>0} a_c(m). Here |a_c(m)| ≤ η² m^{−β}ν(m)^{1/2} ≤ η² X^{−β}ν(m)^{1/2}. By Lemma 4.1 and N_I ≥ c′H/ℓ(X),

  |L_c(B e_p)| ≤ Cη² X^{−β}ℓ(X)^{−3/2}(δ_Y + ℓ(X)^{−1/2}) ≤ (η/4) p^{−β} ν(p)^{1/2}

once Y = √M is large. For differences, telescoping over the Ω(m) prime factors gives |a_c(m) − a_{c′}(m)| ≤ Ω(m)η^{Ω(m)−1} m^{−β}ν(m)^{1/2} N₂(c−c′) ≤ m^{−β}ν(m)^{1/2}N₂(c−c′), because Ω 2^{1−Ω} ≤ 1 for Ω ≥ 2. So the same bound holds with a factor C(δ_Y + ℓ(Y)^{−1/2}) N₂(c − c′). The remaining difference term is ≤ Cr N₁(c−c′)·2‖E B e_p‖, which is o(1)·p^{−β}ν(p)^{1/2}N₁(c−c′) by the linear-term estimate.

Hence Φ(𝔅) ⊂ 𝔅 and Φ is a contraction for N when M is large. Its fixed point c gives Re Σ a_c(n) f(n) = 0 for the two families of test functions, exactly as in [DS] §2 ("Fixed point and conclusion"), and §1.2 gives the functional equation. The Euler product has log-coefficients c_p^k/k, so θ_F = 0, and |a_c(n)| ≤ 1. Hence F ∈ S. ∎

*Unconditional content.* With θ = 0.525 Theorem 4 gives back the range d > 80/19 of [DS] Theorem 2. It adds every single gamma factor and root number (Theorem 1), and the prime-coefficient decay |a(p)| ≪ p^{−β} for every β < min(1/8, −E(α,ρ)) over admissible (α,ρ).

---

## 5. Corollary 5. The interval (2,3)

**Corollary 5.** (i) (CONDITIONAL on P(θ), θ < 1/3.) For every non-integer d ∈ (D(θ), 3), every μ with Re μ ≥ 0 and every ω, S contains entire elements of degree d with ξ = 2μ − 1 and root number ω, for every conductor q ≥ q₀. Every such element is primitive. Under P(θ) for every θ > 0, every non-integer degree in (1+√2, 3) occurs.

(ii) (PROVED.) If S has no element of non-integer degree in some interval (a, 3) with a ≥ 1+√2, then P(θ) fails for every θ with D(θ) < 3 and D(θ) ≤ a. In particular the Kaczorowski–Perelli degree conjecture on (2,3) implies that for every θ < 1/3 there are arbitrarily large x with π(x + x^θ) − π(x) = o(x^θ/log x) along a subsequence.

*Proof.* (i) Theorem 4 and Theorem 1. Primitivity is [DS] Proposition 6(b): a factorisation of a degree in (2,3) would need a factor of degree in (0,1) ∪ (1,2), and such factors are excluded by Conrey–Ghosh and Kaczorowski–Perelli. (ii) is the contrapositive of (i). For the last sentence: if P(θ) failed only through the constant, then P(θ) with a smaller c would still hold. So failure for every c > 0 means lim inf (π(x+x^θ) − π(x)) log x / x^θ = 0. ∎

This is our answer to question (c), what invariants a degree-(2,3) element must have. Apart from primitivity and the standard-twist condition ([DS] Propositions 6 and 7), no necessary condition on (ξ, ω, large q) can hold unless P(θ) fails for every θ < 1/3. An unconditional exclusion of (2,3) must therefore use small conductors, or degrees ≤ D(θ), or prove a prime-deficiency statement that is not expected to be true.

---

## 6. Proposition 6 (PROVED). The refined constraint set and the barrier of [DS]

**Proposition 6.** The constraints of the construction with the estimate of Proposition 2.2 are: (i) dρ > 2; (ii) ρ < 1 − θ for S (ρ < 1 for S#); (iii) 1/(2d) < α < 1/d; (iv′) ρ > α + 3/(2d); and, for bounded coefficients, (v) E(α,ρ) < 0. For S they are satisfiable iff d > D(θ). For S# without (v) iff d > 2; with (v) iff d > 1+√2.

*Proof.* As in §3–4. (iv′) is implied in the limit α ↓ 1/(2d) by (i), so it adds no condition. ∎

*Consequence.* [DS] Proposition 4 says that "no improvement of the prime input lets this construction reach any non-integer degree below 3 in S". The constraint (iv) α ≤ h/2 used there comes only from the estimate |c_p| ≤ ε‖𝒦‖‖B e_p‖. With Proposition 2.2 the same operators, under P(θ) with θ < 1/3, reach below 3. The surviving obstructions are (i)–(ii), which are prime gaps against the oscillation wavelength X^{1−2/d}, and (v), which is the remaining Cauchy–Schwarz in ev E(I−E)^{−1} applied to E B e_p.

---

## 7. Corollary 7 (PROVED). Multiple gamma factors by products

S and S# are closed under products, and degrees, conductors, ξ and root numbers multiply or add. Hence: for any finite family (λ_j, μ_j) with Re μ_j ≥ 0 and λ_j > 1 (S#; resp. λ_j > 40/19 for S, or λ_j > D(θ)/2 under P(θ)), any ω, and any Q ≥ Q₀ of product form, the gamma data ∏Γ(λ_j s + μ_j) occur. Each such product may also include any automorphic factors (ζ, L(s,χ), L-functions of holomorphic and Maass forms). By Gauss's multiplication formula Γ(ks) = (2π)^{(1−k)/2}k^{ks−1/2}∏_{i<k}Γ(s + i/k), every datum equivalent to these under Gauss multiplication also occurs. That includes data with some λ_j ≤ 1, for example Γ(λs/k + (μ+i)/k), i < k. Such data have the same invariants, d, ξ, q and H_F.

---

## What is new relative to the sources

- 1: New. The sources, and [DS], give only Γ(ds/2) with ω = 1 (and vertical shifts). Theorem 1 gives every single gamma factor Γ(ds/2 + μ), Re μ ≥ 0, every root number, and every ξ with Re ξ ≥ −1, in S# for d > 2 and in S for d > 80/19. The device is the conjugated Hankel transform r^{2μ}T_{d+4μ}r^{−2μ} together with Gu's real-linear involution.
- 2: New. A pointwise Bessel estimate replaces the Cauchy–Schwarz step that produced the Ramanujan constraint α ≤ h/2 in 2612.03803 and [DS].
- 3: New. Ramanujan-bounded S# in every real degree > 1+√2. This answers [DS] Q5 on (1+√2, 3]. It also improves the coefficient exponent of [DS] Theorem 1 for every d > 2.
- 4: New. A conditional threshold D(θ) < 3 for S when θ < 1/3. This refutes the barrier-3 claim of [DS] Proposition 4. Unconditionally it adds gamma data and decay to [DS] Theorem 2, with no new degrees.
- 5: New. A conditional realisation of primitive elements of S in (2,3), and the implication "degree conjecture on (D(θ),3) ⟹ ¬P(θ)".
- 6: New. The exact constraint set of the refined method.
- 7: Elementary bookkeeping by products and Gauss multiplication.

## Enumeration-only data

Program: checks.cpp in this folder (g++ -O2 -std=c++17; runs in about a second). These are sanity checks, not proofs.

- Bisection on the feasibility of the refined constraint set (i), (ii), (iii), (iv′), (v), compared with the closed form D(θ):
  θ = 0.0001: 2.4157 / 2.4143; θ = 0.1: 2.5487 / 2.5473; θ = 0.2: 2.7123 / 2.7111; θ = 1/3: 3.0019 / 3.0000; θ = 0.4: 3.3354 / 3.3333; θ = 0.5: 4.0025 / 4.0000; θ = 0.525: 4.2132 / 4.2105 (= 80/19); θ = 17/30: 4.6183 / 4.6154 (= 60/13). The bisection runs on a grid, so it lies slightly above the closed form.
- κ(d) against the exponent of [DS] Theorem 1, 3/(2d) − 1/2: d = 2.1: 0.171 vs 0.214; d = 2.3: 0.052 vs 0.152; d = 1+√2: 0 vs 0.121; d = 2.6: −0.067 vs 0.077; d = 3: −0.167 vs 0.
- Model of the dyadic sum in Proposition 2.2 (M = 1). Its slope in log X matches E(α,ρ) to five decimals at (d, α, ρ) = (2.6, 0.2, 0.95), (3.2, 0.17, 0.9), (4.5, 0.12, 0.47), (2.2, 0.24, 0.98): −0.04083/−0.04082, −0.17024/−0.17021, −0.18162/−0.18161, +0.13149/+0.13149.

## Open questions

- **O1.** Does S# contain elements of non-integer degree d ∈ (2, 1+√2] with a(n) ≪ n^ε? Heuristically the coefficient at n should have size n^{−(d−1)/(2d)}·log n, because the dual functional is T applied to the atom at 1. That would give no obstruction beyond d > 2. The missing step is a bound for ev E(I−E)^{−1} on vectors of the form E B e_n that does not pass through the ℋ-norm, for example an ℓ^∞-over-cells estimate for the adjoint iterates (E*)^k ev.
- **O2.** Unconditionally, does S contain any non-integer degree in (2, 80/19]? Proposition 6 shows that for this method the only obstruction above D(θ) is the prime-gap exponent: cells must be shorter than the wavelength X^{1−2/d}. Exceptional-set results for primes in almost all short intervals do not suffice by themselves. A crude count shows that cells merged across a deficient interval cost a factor X^{ρ−1/2}(measure)^{1/2}, which known density estimates do not beat. A construction that hands deficient intervals to the dual side of the functional equation is not available.
- **O3.** Is every d > 3 attainable in S unconditionally? This needs θ < 1/3 in P(θ) for this method, which is beyond RH.
- **O4.** Multiple gamma factors that are not products of single factors with λ_j > 1, and not Gauss-equivalent to such products, for example Γ(s/4)^6 (degree 3, ξ = −6). The single-factor proof used the Gaussian eigenbasis. For general data one needs a frequency-localised version of Lemma 1.1 for the Mellin multiplier ∏Γ(λ_j(1−s) + μ̄_j)/Γ(λ_j s + μ_j). Composing single-factor transforms loses a power (v^{d/d₁} in place of v).
- **O5.** Small conductors: for non-integer d > 2, which q < q₀(d) occur?
