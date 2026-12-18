# GRH fails in the Selberg class in every real degree above 9

## Headline

For every real number d > 9 and every β in an explicit interval R_d ⊂ (1/2, 1), there is an entire member of the Selberg class of degree d, with real completely multiplicative coefficients of modulus at most one, having a simple real zero and at least ⌊(3d/(8π)) log L⌋ − 1 conjugate pairs of simple zeros within distance 1/log P of β (here log P = (3d/8) log L, and L is the scale parameter that tends to infinity). Since R_d contains all β in (1/2 + 1/(2d) + O(1/d²), 1 − 2/d − O(1/d²)), this gives: GRH fails in every real degree d > 9 (Henriksson needed d = 25); zero real parts in S are dense in (1/2, 1); and, for non-integer d, the degree conjecture fails in every degree d > 9. The last point is an independent second proof, by a different route, of part of what the unrefereed December 2026 preprint Hexagon 2612.03803 proposes for d > 60/13.

## Results

| No. | Statement | Status |
|---|---|---|
| 1 | Theorem 1: for real d > 9 and β ∈ R_d, a family F_L ∈ S of degree d (entire, sign +1, one gamma factor, real completely multiplicative coefficients with \|a(n)\| ≤ 1) with F_L(s) = 1 − P^{β−s} + o(1) near β, hence a real zero and ≫ log L off-line conjugate pairs near β | PROVED |
| 2 | Corollary 2: S contains elements of every real degree d > 9. So the degree conjecture fails, and GRH fails in every real degree d > 9, including the integer degrees 10, …, 24 | PROVED (from 1) |
| 3 | Corollary 3: zeros with real part arbitrarily close to 1. No "quasi-Riemann hypothesis" holds uniformly in S. In the family of Theorem 1, a fixed positive proportion of all zeros with \|Im s\| ≤ 2 lie off the critical line | PROVED (from 1) |
| 4 | Corollary 4: for every ϑ < 1 there is an entire F ∈ S with Σ_{p≤x} a_F(p) log p = Ω(x^ϑ). This refutes every uniform "Riemann-type" error term ψ_F(x) = m_F x + O(x^{ϑ₀}), ϑ₀ < 1, in S | PROVED |
| 5 | Proposition 5: a polynomial Euler product with Σ_p \|a(p)\|p^{−σ₀} < ∞ (σ₀ > 1/2) has no zeros in σ ≥ σ₀. Hence every function of Theorem 1, and Henriksson's F_N, has a zero-free half-plane σ ≥ λ < 1. Its correction coefficients satisfy Σ\|a(p)\|p^{−Re ρ} = ∞, and on the critical line it obeys a bound a full power below convexity | PROVED |
| 6 | Proposition 6: there is a primitive element of S with a zero in 1/2 < σ < 1, and a primitive element of S of non-integer degree. Either GRH fails for some Dirichlet L-function, or a primitive F ∈ S of degree ≥ 2 violates GRH | PROVED |
| 7 | Proposition 7: the counterexamples of Theorem 1 and of Henriksson's F_N violate Selberg's Conjecture A (diagonal sum O(1) although F ≠ 1), and their primitive factors cannot all satisfy Selberg's Conjectures A and B. Whether GRH is independent of orthogonality within S stays open | PROVED (obstruction); OPEN (independence) |
| 8 | Proposition 8 (limit of the method): the parameter system behind Theorem 1 is solvable iff d > 9, for every interpolation order and every weight. With first-order positive averaging, as in Henriksson's paper, it also forces β < 2/3 | PROVED (statement about the method) |

Standing conventions. s = σ + iτ. The Selberg class S is as in Henriksson, "A counterexample to the generalized Riemann hypothesis for the full Selberg class" (Hexagon 2612.03876, unrefereed December 2026 preprint, §1.1). The degree is d_F = 2Σλ_j. Constants C, c depend only on the fixed parameters (d, β, λ, θ, k) and never on L. "For L large" means for L ≥ L₀(d, β, λ, θ, k).

Inputs used:
- (H) Huxley, "On the difference between consecutive primes", Invent. Math. 15 (1972) 164–170: for every fixed θ' > 7/12, π(y + h) − π(y) ~ h/log y uniformly for y^{θ'} ≤ h ≤ y. Guth–Maynard, Ann. of Math. 203 (2026), Cor. 1.3, extends this to θ' > 17/30, but 7/12 is enough here.
- (B) Bessel facts (Watson, *A Treatise on the Theory of Bessel Functions*, §3.2, §7.21, §13.3): |J_μ(x)| ≤ C_μ x^{−1/2} for x ≥ 1 and μ ≥ 0; (x^{−μ}J_μ(x))' = −x^{−μ}J_{μ+1}(x); and Weber's integral ∫₀^∞ e^{−a²t²} J_ν(bt) t^{ν+1} dt = b^ν (2a²)^{−ν−1} e^{−b²/(4a²)} for ν > −1, a, b > 0.
- Henriksson's scheme (2612.03876, §§2–5). Below I generalise it, and say at each step what is changed.
- The least-squares interpolation weights of Gu, "Counterexamples to Selberg's orthogonality conjectures" (Zenodo 25302608 / Hexagon 2612.02573, unrefereed December 2026 preprint), §5, lemma on the weights d_p(x). Gu reproduces quadratics; here they reproduce polynomials of any degree k − 1.

---

## 1. The parameter region

**Definition.** Let d > 9 be real. Let R_d be the set of β ∈ (1/2, 1) for which γ_β := βd − (d+1)/2 > 0 and
  γ_β · (d(1 − max(β, 7/12)) − 2) > 1.

For β ∈ R_d, choose parameters as follows. By continuity there are λ, θ with β < λ < θ < 1 and θ > 7/12 such that γ := λd − (d+1)/2 > 0 and
  (P1) γ (d(1 − θ) − 2) ≥ 1.
Put w := λd, so (d+1)/2 < w < d. Fix an integer k > max(γ, 2w/(d(1 − θ))) and put κ := 3/4. Fix
  η₀ := min{ (λ − β)/2, (2β − 1)(1 − κ/2)/4, (1 − β)/4 }.

**Proposition 8 (PROVED).**
(a) A pair (λ, θ) with 1/2 < λ < θ < 1, θ > 7/12, γ > 0 and (P1) exists iff d > 9. Hence R_d ≠ ∅ iff d > 9.
(b) R_d ⊇ (1/2 + 1/(2d) + c₁/d², 1 − 2/d − c₂/d²) for d ≥ 30, with absolute constants c₁, c₂. In particular ∪_{d>9} R_d = (1/2, 1).
(c) If the interpolation is first order with nonnegative weights (k = 1; this is Henriksson's D_r), the conditions become γ > 0, λ < θ and 2w − d ≤ d(1 − θ). They force λ < min(θ, 1 − θ/2) ≤ 2/3, so β < 2/3. They also again force d > 9.

*Proof.* (a) Put a = γ and b = d(1−θ) − 2. Then a + b = (d−5)/2 − d(θ − λ) < (d−5)/2. If ab ≥ 1 and a > 0, then b > 0, so 2 ≤ 2√(ab) ≤ a + b < (d−5)/2, which gives d > 9. Conversely, let d > 9. Take λ₀ = 3/4 − 3/(4d). Then a = b = (d−5)/4 > 1 at θ = λ = λ₀, and λ₀ > 2/3 > 7/12. Perturb θ = λ₀ + δ, λ = λ₀ for small δ > 0. Any β slightly below λ₀ is then in R_d.
(b) At β ≥ 7/12 the defining function is (βd − (d+1)/2)(d(1−β) − 2), a concave quadratic in β with sum of factors (d−5)/2. Its roots are β_± = [(3d−3)/4 ± √(((d−5)/4)² − 1)]/d. Expanding gives β_+ = 1 − 2/d − 2/(d(d−5)) + O(d^{−3}) and β_− = 1/2 + 1/(2d) + O(d^{−2}). For β < 7/12 the condition is (βd − (d+1)/2)(5d/12 − 2) > 1, whose threshold is again 1/2 + 1/(2d) + O(d^{−2}).
(c) With k = 1 the integral in Lemma 3 below is ≍ ε^{min(γ,1)}. If γ ≥ 1, the uniformity in r requires 2w − d ≤ d(1−θ), i.e. λ ≤ 1 − θ/2. Combined with λ < θ this gives λ < 2/3. If γ < 1, the requirement 1 + 2γ ≤ γ d(1 − θ) is (P1). ∎

Why each inequality appears. γ > 0 means the Fourier transform of a single sphere has finite weighted norm (Lemma 3, r < R). λ < θ keeps the corrections at primes bounded, so the Ramanujan bound and |α| ≤ 1 hold (Lemma 4, (T3)). (P1) makes the interpolation defect small uniformly in the radius (Lemma 3, r ≥ R). Henriksson's degree-25 example has λ = 3/5, θ = 4/5, γ = 2 and 2w − d = 5 = d(1 − θ), and its zero 9/16 lies in R_25 = (0.5248…, 0.9159…) (enumeration below).

---

## 2. The construction (proof of Theorem 1)

**Theorem 1.** Let d > 9 be real, β ∈ R_d, with parameters as in §1. For every sufficiently large real L there is an entire F = F_L ∈ S with the following properties.
- Degree d. Completed function Λ(s) = (L²/π)^{ds/2} Γ(ds/2) F(s) = Λ(1 − s).
- F(s) = Σ a(n) n^{−s} = Π_p (1 − c_p p^{−s})^{−1}, with c_p real and |c_p| ≤ 1. So a(n) is real, completely multiplicative and |a(n)| ≤ 1.
- Put P := L^{3d/8}. Uniformly on 𝔅 := {|σ − β| ≤ η₀, |τ| ≤ 3},
  F(s) = 1 − P^{β−s} + E(s), with sup_𝔅 |E| → 0 as L → ∞.   (2.1)
- For each integer j with |j| ≤ (log P)/π, the disc |s − (β + 2πij/log P)| < 1/log P contains exactly one zero of F, and it is simple. The zero for j = 0 is real. The zeros for ±j are complex conjugates, and nonreal for j ≠ 0.

### 2.1 Set-up

Put r_n := n^{1/d}/L, R := L^{−1/2}, Y := L^{d/2}. Then r_n < R ⟺ n < Y, and P = Y^{3/4}.

Let 𝒫 be the set of the first ⌊P^β⌋ primes greater than P. By (H) with θ' = (1+β)/2 > 3/4, the interval (P, P + P^{(1+β)/2}] contains ~P^{(1+β)/2}/log P > P^β primes, so 𝒫 lies in this interval for L large. Since P² = Y^{3/2} > Y, no product of two primes from 𝒫 ∪ (Y, ∞) is below Y.

*Sequence space.* ℓ_λ is the space of real sequences z = (z_n)_{n≥1} with ‖z‖ := Σ |z_n| n^{−λ} < ∞. It is a Banach algebra under Dirichlet convolution, because (mn)^{−λ} = m^{−λ}n^{−λ}.

*Measure space.* M_w is the space of real signed Radon measures μ on (0, ∞) with ‖μ‖_w := ∫ r^{−w} d|μ|(r) < ∞. It is a Banach space: multiplication by r^{−w} is an isometry onto the finite measures. Put V(z) := Σ z_n δ_{r_n}. Then ‖V(z)‖_w = L^w ‖z‖.

*Radial transform in real dimension d.* Put ν := d/2 − 1, A_d := 2π^{d/2}/Γ(d/2) and
  j(v) := Γ(d/2)(πv)^{−ν} J_ν(2πv), with j(0) = 1.
For integer d, A_d t^{d−1} j(rt) dt is the radial density of the Fourier transform of the uniform probability measure on the sphere of radius r in ℝ^d. Henriksson's J is this j, by Poisson's integral. We never use an inversion formula, only the following two facts.

(F1) For τ > 0 and r ≥ 0: ∫₀^∞ e^{−πτt²} A_d t^{d−1} j(rt) dt = τ^{−d/2} e^{−πr²/τ}.
*Proof.* Apply Weber's integral with a² = πτ and b = 2πr, using t^{d−1−ν} = t^{ν+1}. The constant is A_d Γ(d/2) π^{−ν} (2π)^ν (2πτ)^{−ν−1} = τ^{−d/2}. (For r = 0 the formula is the Gaussian integral.) ∎

(F2) For every m ≥ 0 and v ≥ 0: |j^{(m)}(v)| ≤ C_m (1 + v)^{−(d−1)/2}.
*Proof.* Write j(v) = c·h_ν(2πv) with h_μ(x) := x^{−μ}J_μ(x). Then h_μ' = −x h_{μ+1}. By induction, j^{(m)} is a finite combination of terms v^i h_{ν+l}(2πv) with i ≤ l. For x ≥ 1, |h_{ν+l}(x)| ≤ C x^{−ν−l−1/2}, so each term is O(v^{−ν−1/2}) = O(v^{−(d−1)/2}). For v ≤ 1 everything is bounded, since h_μ is entire. ∎ (A numerical check for d = 9.5, 10 and 12.7 is listed under Enumeration-only data.)

### 2.2 Interpolation at primes (generalising Gu §5 to order k)

**Lemma 2.** Fix η ∈ C^∞ supported in [0, 1] and positive on (0, 1). For x ≥ Y put H := x^θ, u_p := (p − x)/H, 𝐯(u) := (1, u, …, u^{k−1})ᵀ and
  M_x := (log x/H) Σ_{x<p≤x+H} η(u_p) 𝐯(u_p)𝐯(u_p)ᵀ,  ω_{x,p} := (log x/H) η(u_p) e₀ᵀ M_x^{−1} 𝐯(u_p).
For L large the following hold for all x ≥ Y.
- (W1) ω_{x,p} ≠ 0 only if x < p ≤ x + H ≤ 2x.
- (W2) |ω_{x,p}| ≤ C log x/H and Σ_p |ω_{x,p}| ≤ C.
- (W3) For Φ ∈ C^k[x, x+H]: |Φ(x) − Σ_p ω_{x,p} Φ(p)| ≤ C H^k sup |Φ^{(k)}|.
- (W4) For G ∈ C^k(0, ∞), r = x^{1/d}/L and ε := x^{θ−1}:
  |G(r) − Σ_p ω_{x,p} G(r_p)| ≤ C ε^k max_{1≤i≤k} sup_{r≤ρ≤2^{1/d}r} ρ^i |G^{(i)}(ρ)|.

*Proof.* Fix 0 ≤ a < b ≤ 1. By (H) with any θ' ∈ (7/12, θ), #{p : x + aH < p ≤ x + bH} ~ (b − a)H/log x as x → ∞. Approximating by step functions, (log x/H) Σ_p φ(u_p) → ∫₀¹ φ for every continuous φ. Hence M_x → M := ∫₀¹ η 𝐯𝐯ᵀ du. M is positive definite because a nonzero polynomial cannot vanish on an interval. So ‖M_x^{−1}‖ ≤ C for x ≥ Y, once L (and hence Y) is large.

(W1) is immediate. (W2) follows from ‖M_x^{−1}‖ ≤ C, |𝐯(u_p)| ≤ √k and the count O(H/log x) of primes.

For (W3): Σ_p ω_{x,p} u_p^i = e₀ᵀ M_x^{−1} M_x e_i = δ_{i0} for i < k, so the weights reproduce polynomials of degree < k in p. Subtract the Taylor polynomial of Φ at x and use (W2).

For (W4): put Φ(y) := G(y^{1/d}/L). With ρ = y^{1/d}/L we have y∂_y = d^{−1} ρ∂_ρ. Also y^kΦ^{(k)} = Σ_{i=1}^k s(k,i)(y∂_y)^iΦ, where s(k,i) are the Stirling numbers of the first kind and s(k,0) = 0. So |Φ^{(k)}(y)| ≤ C x^{−k} max_{1≤i≤k} |ρ^i G^{(i)}(ρ)|. Apply (W3), using H^k x^{−k} = ε^k. ∎

For r ≥ R let x(r) := (Lr)^d ≥ Y and D_r := Σ_p ω_{x(r),p} δ_{r_p}. For r < R put D_r := 0. Let Dμ := ∫ D_r dμ(r). The weights are piecewise smooth in r, so measurable. Since r_p ≥ r on the support of D_r, (W2) gives ‖Dμ‖_w ≤ C‖μ‖_w. Write ε(r) := x(r)^{θ−1} = (Lr)^{−d(1−θ)}.

### 2.3 The correction operator (generalising Henriksson Lemma 2.1)

For μ ∈ M_w define Kμ as the measure with density
  t ↦ ∫ k(r, t) dμ(r),  where k(r, t) := A_d t^{d−1}( j(rt) − ∫ j(ut) dD_r(u) ).

**Lemma 3.** (i) ‖Kμ‖_w ≤ C L^{−(2w−d)/2} ‖μ‖_w.
(ii) For every τ > 0: ∫ e^{−πτt²} d(Kμ)(t) = τ^{−d/2} ∫ e^{−πr²/τ} d((I − D)μ)(r).

*Proof.* (i) It suffices to bound q(r) := r^w ∫ t^{−w}|k(r,t)| dt uniformly in r, by C L^{−(2w−d)/2}. Substitute v = rt. Then q(r) = A_d r^{2w−d} ∫₀^∞ v^{d−1−w} |Δ_r(v)| dv, where Δ_r(v) := j(v) − ∫ j(vu/r) dD_r(u). Note d − 1 − w = (d−3)/2 − γ.

Case r < R. Here Δ_r = j, and by (F2) the integral converges: at 0 because w < d, and at ∞ because the exponent is −1 − γ with γ > 0. So q(r) ≤ C R^{2w−d} = C L^{−(2w−d)/2}.

Case r ≥ R. Since u ≥ r on supp D_r, (F2) and (W2) give |Δ_r(v)| ≤ C(1 + v)^{−(d−1)/2}. Apply (W4) to G(ρ) = j(ρt): here ρ^i G^{(i)}(ρ) = (ρt)^i j^{(i)}(ρt) with ρt ∈ [v, 2^{1/d}v]. This gives |Δ_r(v)| ≤ C ε^k (1 + v)^{k−(d−1)/2}. Therefore
  ∫ v^{(d−3)/2−γ} |Δ_r| dv ≤ C( ε^k ∫₀¹ v^{(d−3)/2−γ} dv + ε^k ∫₁^{1/ε} v^{k−1−γ} dv + ∫_{1/ε}^∞ v^{−1−γ} dv ) ≤ C ε^γ,
using γ < k and ε ≤ 1. Hence q(r) ≤ C r^{2w−d} ε(r)^γ = C L^{−γd(1−θ)} r^{e} with e := 2w − d − γd(1 − θ) = 1 + 2γ − γd(1 − θ) ≤ 0 by (P1). The supremum over r ≥ R is therefore at r = R, where it equals C R^{2w−d}(LR)^{−γd(1−θ)} ≤ C R^{2w−d}.

Then ‖Kμ‖_w ≤ ∫ r^{−w} q(r) d|μ|(r) by Tonelli.

(ii) We have ∫∫ e^{−πτt²}|k(r,t)| dt d|μ|(r) ≤ sup_t(t^w e^{−πτt²}) ∫ r^{−w} q(r) d|μ| < ∞, so Fubini applies. Compute the inner integral with (F1), once for r and once for each atom r_p of D_r. It equals τ^{−d/2}( e^{−πr²/τ} − ∫ e^{−πu²/τ} dD_r(u) ). ∎

For L large, ‖K‖ ≤ 1/2, so I + K is invertible on M_w with ‖(I + K)^{−1}‖ ≤ 2. For z ∈ ℓ_λ let μ_z := (I + K)^{−1}V(z), and define Tz by V(Tz) := −Dμ_z. Tz is supported on primes p > Y. Then, as in the two identities for V(z+Tz) in Henriksson §2.2,
  V(z + Tz) = (I − D)μ_z + Kμ_z,  V(z + Tz) = (I − D)V(z) + DK(I + K)^{−1}V(z).   (2.2)

**Lemma 4.** For L large and all z ∈ ℓ_λ:
- (T1) ‖Tz‖ ≤ C₂‖z‖, with C₂ ≥ 1.
- (T2) If z is supported on n < Y, then ‖Tz‖ ≤ C₃ L^{−(2w−d)/2}‖z‖.
- (T3) sup_{p>Y} |(Tz)_p| p^{θ−λ}/log p ≤ C₄‖z‖.

*Proof.*
(T1) ‖V(Tz)‖_w ≤ 2C‖V(z)‖_w; divide by L^w.
(T2) Here DV(z) = 0, because all r_n < R. So V(Tz) = DK(I+K)^{−1}V(z), and Lemma 3(i) applies.
(T3) (Tz)_p = −∫ ω_{x(r),p} dμ_z(r). By (W1) only r ∈ [2^{−1/d} r_p, r_p] contribute, and by (W2) |ω| ≤ C p^{−θ} log p there. So |(Tz)_p| ≤ C p^{−θ} log p · r_p^w ‖μ_z‖_w ≤ 2C p^{−θ} log p · p^λ L^{−w} · L^w ‖z‖. ∎

### 2.4 The Euler product and the fixed point (replacing Henriksson §3)

Henriksson's local denominators P_t(X) = 1 − tX + tX^{24} − X^{25} are replaced by 1 − c_p X. Let c ∈ ℓ_λ be supported on primes and real, with ρ := ‖c‖ ≤ 1/4 and every |c_p| ≤ 1. Let a(c) be the completely multiplicative sequence with a(c)(p) = c_p, and put U(c) := a(c) − e₁ − c. Every n with Ω(n) = m comes from at least one ordered m-tuple of primes. Bounding over ordered tuples gives
  ‖a(c)‖ ≤ Σ_m ρ^m,  ‖U(c)‖ ≤ ρ²/(1 − ρ),  ‖U(c) − U(c′)‖ ≤ ((1 − ρ)^{−2} − 1)‖c − c′‖ ≤ 4ρ‖c − c′‖,
where in the last bound ρ = max(‖c‖, ‖c′‖). The last bound comes from telescoping one factor at a time, as in Henriksson's estimate for U in §3.1.

Let v := −Σ_{p∈𝒫} e_p, so ‖v‖ ≤ P^{β−λ} → 0. Let 𝔅₀ be the closed set of real u ∈ ℓ_λ supported on primes > Y with ‖u‖ ≤ ϱ₀ := 1/(16C₂). Define 𝓜(u) := T(e₁ + v + U(v + u)).

U(v + u) is supported on integers ≥ P² > Y. For L large, (T1), (T2) and ‖v‖ ≤ ϱ₀ give
  ‖𝓜(u)‖ ≤ C₃L^{−(2w−d)/2}(1 + ‖v‖) + C₂(2ϱ₀)²/(1 − 2ϱ₀) ≤ o(1) + (2/7)ϱ₀ ≤ ϱ₀,
  Lip(𝓜) ≤ C₂ · 4 · 2ϱ₀ = 1/2.
The contraction principle gives a fixed point u ∈ 𝔅₀. Put z := e₁ + v + U(v + u), so ‖z‖ ≤ 2.

By (T3), |u_p| ≤ 2C₄ Y^{λ−θ} log Y < 1 for L large, since λ < θ. With c := v + u we have |c_p| ≤ 1 for all p, c_p = −1 on 𝒫, and c_p = 0 for p ≤ Y outside 𝒫. Finally
  a := a(c) = e₁ + c + U(c) = z + Tz.   (2.3)
T preserves real sequences, because the kernel is real, so a is real.

### 2.5 The functional equation (as in Henriksson §4)

Put Θ(τ) := Σ a(n) e^{−πτr_n²} = ∫ e^{−πτr²} dV(a). The series converges absolutely since |a(n)| ≤ 1. By (2.2), (2.3) and Lemma 3(ii), with ν := (I − D)μ_z ∈ M_w,
  Θ(τ) = ∫ e^{−πτr²} dν + τ^{−d/2} ∫ e^{−πr²/τ} dν.
The right side is visibly invariant under τ ↦ 1/τ after multiplication by τ^{−d/2}. So
  Θ(τ) = τ^{−d/2} Θ(1/τ).
Only Fubini and Weber's integral are used. In particular, no Fourier inversion in non-integer dimension is needed.

For t ≥ 1, |Θ(t)| ≤ e^{−π(t−1)/L²} Σ_n e^{−πn^{2/d}/L²} ≪_L e^{−πt/L²}. Exactly as in Henriksson's formula for Λ_N in §4.2: for σ > 1, with A(s) := (L²/π)^{ds/2}Γ(ds/2),
  Λ(s) := A(s)F(s) = ∫₁^∞ Θ(t)(t^{ds/2} + t^{d(1−s)/2}) dt/t = Σ_n a(n) g_s(r_n),
  g_s(r) := ∫₁^∞ e^{−πtr²}(t^{ds/2} + t^{d(1−s)/2}) dt/t.   (2.4)
The middle expression is entire, of order at most one with respect to growth exp(O(|s| log |s|)), and invariant under s ↦ 1 − s. Since 1/Γ is entire of order one, F is entire of finite order. Its gamma factor is Γ(ds/2), so λ₁ = d/2, μ₁ = 0, Q = (L²/π)^{d/2}, ω = 1 (real coefficients) and degree d.

The other axioms hold:
- a(1) = 1 and |a(n)| ≤ 1.
- log F = Σ_p Σ_k c_p^k p^{−ks}/k, so b(p^k) = c_p^k/k and θ_S = 0 works.
- The Dirichlet series and the Euler product converge absolutely for σ > 1, and in fact for σ ≥ λ (Proposition 5).

Degree is an invariant of F (Conrey–Ghosh, Duke Math. J. 72 (1993); see Gu §2). So d_F = d.

### 2.6 Location of zeros (generalising Henriksson §5)

On 𝔅 we have |A(s)| ≥ c L^{dσ}, because Γ has no zeros and no poles on the compact set {ds/2 : s ∈ 𝔅}.

**Lemma 5.** For s ∈ 𝔅 and 0 ≤ i ≤ k:
- (G1) ρ^i |g_s^{(i)}(ρ)| ≤ C ρ^{−dσ} for 0 < ρ ≤ 2, and ≤ C e^{−ρ²} for ρ ≥ 1. Hence sup_ρ ρ^w |g_s(ρ)| ≤ C, since w ≥ dσ.
- (G2) |g_s(r_n) − A(s) n^{−s}| ≤ C(1 + (L^d/n)^{1−σ}).

*Proof.* (G1) Apply (ρ∂_ρ)^i under the integral sign. The integrand becomes q_i(πtρ²)e^{−πtρ²} with q_i a polynomial. Substitute v = tρ² to get the bound ρ^{−2Re a}∫₀^∞ |q_i(πv)|e^{−πv}v^{Re a−1} dv for each exponent a ∈ {ds/2, d(1−s)/2}; these have real parts in (0, d). For ρ ≥ 1, use e^{−πtρ²} ≤ e^{−πρ²/2}e^{−πt/2}. ρ^i∂^i is a combination of (ρ∂)^l, l ≤ i.
(G2) ∫₁^∞ e^{−πtr²}t^{ds/2}dt/t = (πr²)^{−ds/2}Γ(ds/2) − ∫₀¹(…), and (πr_n²)^{−ds/2}Γ(ds/2) = A(s)n^{−s}. The ∫₀¹ part is at most 2/(dσ). The reflected integral is at most Γ(d(1−σ)/2)(πr_n²)^{−d(1−σ)/2} ≤ C(L^d/n)^{1−σ}. ∎

*Proof of (2.1).* By (2.4), (2.2) and (2.3), Λ(s) = ∫g_s dV(a) = Σ_A + Σ_B + Σ_C, where
- Σ_A := ∫ g_s d(DK(I+K)^{−1}V(z)),
- Σ_B := Σ_{n≥Y} z_n (g_s(r_n) − ∫ g_s dD_{r_n}),
- Σ_C := Σ_{n<Y} z_n g_s(r_n).
All integrals converge absolutely by (G1).

- Σ_A: by (G1) and Lemma 3(i), |Σ_A| ≤ C L^{−(2w−d)/2} L^w ‖z‖. Dividing by |A(s)| gives C L^{d(1/2−σ)} ≤ C L^{−d(β−η₀−1/2)} → 0.
- Σ_B: by (W4) and (G1), |g_s(r) − ∫g_s dD_r| ≤ C ε(r)^k r^{−w} for r ≥ R. (For r ≤ 1 use r^{−dσ} ≤ r^{−w}; for r ≥ 1 use the exponential decay.) So |Σ_B| ≤ C sup_{r≥R} ε(r)^k · L^w‖z‖ ≤ C L^{w−kd(1−θ)/2}. Dividing by L^{dσ} gives L^{w−dσ−kd(1−θ)/2} → 0, since k > 2w/(d(1 − θ)).
- Σ_C: for n < Y, z_n = a(n) = 1 if n = 1, −1 if n ∈ 𝒫, and 0 otherwise. This uses that U(c) and u live above Y. By (G2),
  Σ_C/A(s) = 1 − Σ_{p∈𝒫} p^{−s} + O(L^{−dσ}(1 + P^β) + L^{d(1−2σ)}(1 + P^{β+σ−1})).
  With P = L^{3d/8}: L^{−dσ}P^β ≤ L^{−d(σ − 3β/8)} → 0. The exponent of the last term is at most d[(1 − 2β)(1 − κ/2) + 2η₀] < 0 by the choice of η₀.
- Block: for p ∈ 𝒫, |(p/P)^{−s} − 1| ≤ C P^{(β−1)/2}, so Σ_{𝒫} p^{−s} = ⌊P^β⌋P^{−s}(1 + O(P^{(β−1)/2})) = P^{β−s} + O(P^{η₀+(β−1)/2} + P^{−σ}). This error tends to 0 because η₀ < (1 − β)/4. ∎

*Proof of the zero statement (as in Henriksson, proof of Theorem 1.1).* Let s_j := β + 2πij/log P and W := (s − s_j) log P. For |j| ≤ (log P)/π the closed disc |W| ≤ 1 lies in 𝔅 when L is large: its imaginary parts are at most 2 + 1/log P, and its radius 1/log P is at most η₀. There 1 − P^{β−s} = 1 − e^{−W}, which on |W| = 1 has modulus ≥ 3 − e, and whose only zero in |W| < 1 is the simple zero W = 0. By (2.1) and Rouché, F has exactly one zero, simple, in each disc. Discs for different j are disjoint, since the centres are 2π/log P apart. Conjugation maps disc j to disc −j, because the coefficients are real. So the zero in disc 0 is real, and the zeros in discs ±j (j ≠ 0) are a nonreal conjugate pair. ∎

---

## 3. Consequences

**Corollary 2 (PROVED).** For every real d > 9 there is an entire F ∈ S of degree d with a zero in 1/2 < σ < 1. In particular:
(a) GRH for S (Selberg's conjecture, stated as Conjecture 2 on p. 26 of Dixit's survey) fails in every real degree d > 9. This covers the integer degrees 10–24, where Henriksson's paper had only d = 25.
(b) The degree conjecture fails, i.e. the statement that d_F ∈ ℤ for every F ∈ S (Conrey–Ghosh; Kaczorowski–Perelli, who proved it for d_F < 2): take any non-integer d > 9. The resulting F has real completely multiplicative coefficients, a single gamma factor and sign +1.

*Proof.* Theorem 1 with any β ∈ R_d ≠ ∅ (Proposition 8(a)). ∎

**Corollary 3 (PROVED).**
(a) For every β ∈ (1/2, 1) and δ > 0 there is F ∈ S with a real zero and a nonreal conjugate pair of zeros in |s − β| < δ. Consequently {Re ρ : ρ a zero of some F ∈ S} is dense in [1/2, 1]. No "quasi-Riemann hypothesis" holds uniformly in S: there is no σ₀ < 1 such that every F ∈ S is zero-free on σ > σ₀.
(b) In degree d, zeros occur at every real part β ∈ R_d, whose upper end is 1 − 2/d − O(d^{−2}).
(c) For the family F_L of Theorem 1, the number of zeros in {0 < σ < 1, |τ| ≤ 2} is O(log L), and at least (3d/(4π)) log L − 1 of them lie off the critical line. So a proportion ≥ c(d) > 0 of the low-lying zeros are off the line.

*Proof.* (a) and (b) follow from Theorem 1 and Proposition 8(b).
(c) The lower bound is the count of discs with j ≠ 0 in Theorem 1. For the upper bound, apply Jensen's formula on the disc |s − 2| ≤ 4, which contains the rectangle.
- At the centre, |F(2) − 1| ≤ Σ_{n>P} n^{−2} < 1/2, because a(n) = 0 for 1 < n ≤ P.
- On σ ≥ λ, |F| ≤ ‖a‖ ≤ 2 (absolute convergence).
- On σ ≤ 1 − λ, the functional equation and real coefficients give |F(s)| = |A(1−s)/A(s)||F(1−s)| ≤ C L^{d(1−2σ)} ≤ C L^{5d}. On this part of the disc, Γ(d(1−s)/2) has argument with real part ≥ dλ/2 > 0, and 1/Γ(ds/2) is entire.
- In between, the Phragmén–Lindelöf principle applies, since F has finite order.
So log max |F| ≤ C log L. ∎

**Corollary 4 (PROVED).** Let F be as in Theorem 1, and let ρ₀ be a zero with Re ρ₀ > β − 1/log P. Then for every ϑ < Re ρ₀,
  limsup_{x→∞} |Σ_{p≤x} a(p) log p| / x^ϑ = ∞.
Hence, for every ϑ < 1, some entire F ∈ S (so m_F = 0) satisfies Σ_{p≤x} a_F(p) log p = Ω(x^ϑ). This refutes:
- the statement "ψ_F(x) = m_F x + O_F(x^{1/2+ε}) for all F ∈ S", which is a consequence of GRH for S via the explicit formula;
- every uniform weakening "ψ_F(x) = m_F x + O_F(x^{ϑ₀})" with ϑ₀ < 1 fixed.

*Proof.* Let ψ_F(x) := Σ_{n≤x} Λ_F(n) = Σ_{p^m≤x} c_p^m log p. Then −F′/F(s) = s∫₁^∞ ψ_F(x) x^{−s−1} dx for σ > 1. If ψ_F(x) = O(x^ϑ), the integral is holomorphic on σ > ϑ, and this contradicts the pole of F′/F at ρ₀. The prime powers with m ≥ 2 contribute O(√x) < x^ϑ for ϑ > 1/2. ∎

**Proposition 5 (PROVED).** Let F ∈ S have Euler product Π_p Π_{j≤m}(1 − α_{p,j}p^{−s})^{−1} with |α_{p,j}| ≤ 1, and suppose Σ_p |a(p)| p^{−σ₀} < ∞ for some σ₀ > 1/2. Then:
(a) F(s) ≠ 0 on σ ≥ σ₀.
(b) If F(ρ) = 0 with Re ρ > 1/2, then Σ_p |a(p)| p^{−Re ρ} = ∞.
(c) The F of Theorem 1 satisfies (a) with σ₀ = λ < 1 − 2/d. Henriksson's F_N satisfies it with σ₀ = 3/5. In Henriksson's construction, therefore, the corrections satisfy Σ_{p>Y} |u_p| p^{−9/16−o(1)} = ∞.
(d) The F of Theorem 1 satisfies |F(1/2 + iτ)| ≤ C_L (1 + |τ|)^{d(λ−1/2)/2}. Since λ < 1 − 2/d, the exponent is less than d/4 − 1, a full power below the convexity exponent d/4.

*Proof.* (a) We have b(p) = a(p), and Σ_p Σ_{l≥2} |b(p^l)| p^{−lσ₀} ≤ m Σ_p Σ_{l≥2} p^{−lσ₀} < ∞. So log F = Σ b(n)n^{−s} converges absolutely and uniformly on σ ≥ σ₀. It agrees with log F on σ > 1, so F = exp(…) ≠ 0 there.
(b) is the contrapositive of (a).
(c) ‖c‖ < ∞ in ℓ_λ (respectively in Henriksson's ℓ_{3/5}).
(d) On σ = λ, |F| ≤ 2. On σ = 1 − λ, Stirling gives |F| ≤ C_L(1 + |τ|)^{d(λ−1/2)}. Phragmén–Lindelöf interpolates. ∎

Remark. (a) is classical in spirit: the zero is produced by the non-absolutely convergent part, exactly as in Henriksson, where F_N is approximated by a Dirichlet polynomial of length Y = (conductor)^{1/2}. Each individual counterexample therefore satisfies a quasi-Riemann hypothesis with exponent λ. Corollary 3(a) shows that the exponent cannot be uniform.

**Proposition 6 (PROVED).**
(a) There is a primitive P ∈ S with a zero in 1/2 < σ < 1.
(b) There is a primitive P ∈ S of non-integer degree, greater than 2.
(c) Either GRH fails for some Dirichlet L-function L(s, χ) with χ primitive, or some primitive P ∈ S of degree ≥ 2 has a zero in 1/2 < σ < 1.

*Proof.* Every nonconstant F ∈ S is a finite product of primitive elements (Conrey–Ghosh, op. cit., Cor. 3.3; finiteness by additivity of degree and d ≥ 1 for nonconstant elements).
(a) Take F from Theorem 1 (or from Henriksson's Main Theorem) and its zero ρ ≠ 1. Each factor P_i is holomorphic at ρ, because (s − 1)^{m_i}P_i is entire. So some P_i(ρ) = 0.
(b) Take F of non-integer degree d > 9. Degrees add, so some primitive factor has non-integer degree. That degree is not in [0, 1] (Kaczorowski–Perelli, Acta Math. 182 (1999), where the degrees ≤ 1 are 0 and 1), and not in (1, 2) (Kaczorowski–Perelli, Ann. of Math. 173 (2011)).
(c) In (a), if d_{P_i} = 1 then P_i(s) = L(s + iθ, χ) for some real θ and primitive χ (KP 1999). Its zero ρ gives a zero ρ + iθ of L(s, χ) with the same real part. If d_{P_i} < 1, then P_i = 1, which is impossible. If 1 < d_{P_i} < 2, there is no such P_i. ∎

**Proposition 7 (PROVED; the independence question is OPEN).** Let F be from Theorem 1, or Henriksson's F_N. Then
(a) Σ_{p≤x} |a_F(p)|²/p = O(1), although F ≠ 1. So F violates Selberg's Conjecture A (the diagonal coefficient n_F would have to be a positive integer).
(b) If F = Π P_i^{e_i} is a factorisation into distinct primitives, the family {P_i} cannot satisfy both Selberg Conjectures A and B.
(c) G := ζ·F satisfies Σ_{p≤x}|a_G(p)|²/p = log log x + O(1) and has off-line zeros, but G is not primitive.

*Proof.*
(a) Since |a(p)| ≤ 1, |a(p)|²/p ≤ |a(p)|p^{−λ} (respectively p^{−3/5}), and Σ_p |a(p)|p^{−λ} ≤ ‖c‖ < ∞.
(b) Conjectures A and B would give Σ_{p≤x}|a_F(p)|²/p = Σ_{i,j} e_ie_j ⟨P_i, P_j⟩_x = (Σ e_i²) log log x + O(1) → ∞, contradicting (a).
(c) a_G(p) = 1 + a_F(p), and Σ|a_F(p)|/p < ∞. ∎

So the present counterexamples to GRH live entirely in the part of S where orthogonality fails. Gu's primitivity mechanism, his lemma in §3 constructing the Fourier-invariant function V with |V(x)| ≤ x^{−τ} and τ = 1/(100d(d−1)), does not fit the weighted space M_w used here. In M_w a Fourier-invariant density x^{−τ} belongs to the space only if τ > 1 − λ > 2/d, while Gu's product bound (the proposition opening his §3) needs τ < 1/(2d(d−1)). So combining primitivity, orthogonality and an off-line zero needs Gu's full test-function framework. Item (d) of the problem therefore remains open; see Q3.

---

## 4. What is new relative to the sources

- Theorem 1: Henriksson (2612.03876) proved this shape only for d = 25 and a zero near 9/16. Generalising to every real d > 9 and every β ∈ R_d uses order-k signed prime interpolation (Lemma 2), completely multiplicative local factors (which make the contraction constants tend to 0), and a Gaussian-only functional-equation argument valid in non-integer dimension.
- Corollary 2(b): a second, independent proof of non-integer degrees in S, in the range d > 9. Hexagon 2612.03803 proposes d > 60/13 through an L²-isometry argument, which is unverified. Ours uses Henriksson's weighted-measure contraction, which is formalised in Lean for d = 25. It also adds off-line zeros in the same function.
- Corollary 3: new. Density of zero real parts in (1/2, 1); failure of a uniform quasi-RH; a positive proportion of low-lying zeros off the line along a family.
- Corollary 4: new as stated. Prime-sum Ω-results for every ϑ < 1.
- Proposition 5: (a) and (b) are elementary. The observations (c) and (d) about the constructions are new.
- Proposition 6: elementary consequence of Conrey–Ghosh, Kaczorowski–Perelli and the constructions. Not in the sources.
- Proposition 7: new observation that all existing GRH counterexamples violate Conjecture A.
- Proposition 8: new. The method threshold d > 9 is sharp for this family of estimates, and the first-order cap β < 2/3 explains why Henriksson's zero is at 9/16.

I found no error in Henriksson's paper: the constants in Lemma 2.2, the U-estimate of §3.1 and Lemma 5.1 check out. One remark: his assertion "Fourier invariant since F² is reflection" can be bypassed entirely by the Gaussian-pairing computation of §2.5. That computation is what makes non-integer d possible.

---

## 5. Enumeration-only data (C++ programs `region.cpp` and `bessel.cpp` in this folder; not proofs)

- `region.cpp` scans β with step 2.5·10^{−7} and reports R_d:
  - empty for d = 8.9 and d = 9.0;
  - d = 9.001: (0.66419, 0.66916)
  - d = 9.5: (0.61680, 0.72530)
  - d = 10: (0.60000, 0.75000)
  - d = 12: (0.56944, 0.80718)
  - d = 25: (0.52475, 0.91596), which contains 9/16 = 0.5625
  - d = 100: (0.50525, 0.97979)
  - d = 1000: (0.50050, 0.99800)
  
  These agree with Proposition 8: the threshold is 9, and the upper end is about 1 − 2/d.
- `bessel.cpp` computes max over 1 ≤ v ≤ 120 of v^{(d−1)/2}|j^{(i)}(v)| for i = 0, …, 3 and d ∈ {9.5, 10, 12.7}. All values are bounded (at most 38.1), consistent with (F2) for non-integer d.

## 6. Open questions

- Q1. Integer degrees 7, 8, 9, and real degrees in (60/13, 9]. Does GRH fail in S in these degrees? Gu's test-function framework (third-order interpolation, random signs, B_d ≥ 3) reaches d ≥ 7 for functional equations. The obstacle is that Gu's random signs ε_p at every prime destroy the coherent block of prescribed coefficients that creates the zero. A construction with deterministic base product and Gu's norms would settle d ≥ 7.
- Q2. Is there F ∈ S with infinitely many zeros in σ > 1/2, or with N_F(σ, T) ≫ T for some σ > 1/2? Bohr almost-periodicity would give this from one zero in a half-plane of absolute convergence. By Proposition 5(a), however, the zeros of polynomial Euler products always lie to the left of that half-plane. A mean-square version (zeros in σ > 1 − 1/d) would also suffice, but Theorem 1 reaches only real parts up to 1 − 2/d.
- Q3. Is there a primitive F ∈ S satisfying Selberg's Conjecture A (diagonal sum log log x + O(1)) with a zero in 1/2 < σ < 1? A positive answer would show that GRH is independent of orthogonality in S. By Proposition 7, this needs prime coefficients that are not ℓ¹(p^{−σ})-small for any σ < 1.
- Q4. Lindelöf. Does some F ∈ S satisfy |F(1/2 + iτ)| ≠ O(|τ|^ε)? For the functions of Theorem 1, Proposition 5(d) gives exponent d(λ − 1/2)/2 > 0 only as an upper bound. Within the constructed family the implication from GRH to Lindelöf is not tested, because GRH fails.
- Q5. Is the true maximal real part of zeros in degree d less than 1 − c/d for some c > 0, for all F ∈ S of degree d with Euler factors of local degree ≤ d? This would be the matching obstruction for Proposition 8.
