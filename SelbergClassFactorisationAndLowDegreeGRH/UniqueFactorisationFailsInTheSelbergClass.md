# No element of positive degree is prime in the Selberg class; unique factorisation fails

## Headline

The Selberg class S has no prime elements of positive degree. For every F ∈ S with d_F > 0 there are G, H ∈ S such that F divides GH in S but divides neither G nor H. Consequently factorisation into primitive functions is not unique in S. An explicit instance is ζ²M₁M₂ = ζ·(ζM₁M₂) = (ζM₁)(ζM₂). Here M_i is a degree-7 Euler product with unit-root local factors and a functional equation, built to have a single simple pole at the i-th zero of ζ on the critical line. The proof is unconditional given Gu's construction (unrefereed December 2026 preprint), adapted here to prescribe a pole.

## Results

| No. | Statement | Status |
|---|---|---|
| 1 | Pole prescription: for every d ≥ 7 and every s₀ with 0 < Re s₀ < 1 there is a Dirichlet series M with unit-root Euler product of local degree d and functional equation Λ_M(s) = conj Λ_M(1 − s̄), Λ_M = (L²/π)^{ds/2}Γ(ds/2)M. It is meromorphic on ℂ, and its only poles are simple poles at s₀ and s₀′ = 1 − s̄₀. In particular M ∉ S | PROVED (given Gu's Sections 4–6; unrefereed) |
| 2 | Every F ∈ S of degree d ≥ 1 has infinitely many zeros with a < Re s < 1 − a, for every a < 1/(2d) | PROVED (standard inputs) |
| 3 | No F ∈ S with d_F > 0 is a prime element of S: F | (FM₁)(FM₂), F ∤ FM₁, F ∤ FM₂ | PROVED (given 1, 2) |
| 3.1 | Unique factorisation into primitives fails in S: for every primitive P, P²M₁M₂ has one atomic factorisation that contains P and another that does not | PROVED (given 3) |
| 3.2 | Explicit case P = ζ, with poles at 1/2 + 14.1347…i and 1/2 + 21.0220…i | PROVED (given 3) |
| 4 | No F ∈ S of positive degree is prime in the extended class S#. Non-unique factorisation in S# | first part PROVED; second PARTIAL (needs S#-atomicity of three explicit elements and S#-primitivity of ζ) |
| 5 | Γ-factor constraint on divisors: if γ_F = Q^sΓ(ds/2) and F = GH in S, then the poles of γ_G and γ_H form an exact covering of ℕ by arithmetic progressions, and d_G = d·Σ_{j∈G} 1/n_j | PROVED |
| 6 | Divisibility is invisible off thin sets: for every F ∈ S of positive degree there is G ∈ S with G_p = F_p at every prime outside a set E with Σ_E 1/p < ∞, d_G = d_F + 7, and F ∤ G | PROVED (given 1 and the repository note cited in §6) |
| 7 | Separation from the automorphic class: the automorphic L-functions form a free (factorial) monoid whose atoms are primes there, while no atom of S is prime in S | PROVED (given 3 and Jacquet–Shalika) |

Sources. [Gu] = Q. Gu, "Counterexamples to Selberg's orthogonality conjectures", Zenodo record 25302608, latest version (unrefereed December 2026 preprint). Numbering as in [Gu]: Theorem 2.1 (prescription), Proposition 3.1 (products), Lemma 3.2 (Mellin criterion), Lemma 3.3 (the function V), the kernel bound for Ω (Section 4.4), Lemma 4.1 (signs), Lemma 5.1 (weights), Proposition 5.2 (error operator E), Proposition 5.3 (recovery, with its bound for K_{p,λ}), Proposition 6.3 (fixed point), the master identity of Section 6. The two Hexagon preprints of December 2026 (2612.03803, real degrees; 2612.03876, a GRH counterexample) are not used in any proof. Neither of them, nor [Gu], discusses factorisation beyond Gu's remark that orthogonality would imply unique factorisation.

Other inputs. [CG] Conrey and Ghosh, "On the Selberg class of Dirichlet series: small degrees", Duke Math. J. 72 (1993): every member of S is a finite product of primitives (Corollary 3.3), and orthogonality implies unique factorisation (Proposition 4.4). [KP] Kaczorowski and Perelli, structure theorems for S: S has no elements of degree in (0,1), only F = 1 in degree 0, and the gamma factor γ_F(s) = Q^sΠΓ(λ_js + μ_j) is determined by F up to a constant factor. [St] J. Steuding, Value-Distribution of L-Functions, Lecture Notes in Math. 1877 (2007), Chapter 7: the Riemann–von Mangoldt formula for S and the bound arg F(σ + iT) ≪ log T. [Po] Potter (1940), mean values of Dirichlet series with functional equation; the special case used here is also proved in [Gu, proof of Proposition 3.1]. [JS] Jacquet and Shalika, "On Euler products and the classification of automorphic forms II", Amer. J. Math. 103 (1981), Theorem 4.4. Repository note used in §6: SelbergClassCounterexampleCrossings (StrongMultiplicityOneFailsForThinExceptionalSets.md), an unrefereed repository note.

## Conventions

S is the Selberg class as in [Gu, Section 2]. F(s) = Σ a_F(n)n^{−s}, absolutely convergent for Re s > 1. a_F(1) = 1 and a_F(n) ≪_ε n^ε. (s − 1)^m F is entire of finite order. The functional equation is Λ_F(s) = γ_F(s)F(s) = ω conj Λ_F(1 − s̄), with γ_F(s) = Q^sΠ_jΓ(λ_js + μ_j), Q, λ_j > 0, Re μ_j ≥ 0, |ω| = 1. The Euler product is log F = Σ b_F(p^k)p^{−ks} with b_F(p^k) ≪ p^{kθ}, θ < 1/2. Divisibility: G | F in S means F = GH with H ∈ S. Since S consists of meromorphic functions with a(1) = 1, the quotient H = F/G is unique. The only unit is 1, because degrees add and S has only F = 1 in degree 0 [KP]. F is *primitive* (an atom) if F ≠ 1 and F = GH in S forces G = 1 or H = 1. F is *prime* if F ≠ 1 and F | GH forces F | G or F | H. S is atomic [CG, Cor. 3.3]. For an atomic cancellative monoid with trivial units, unique factorisation into atoms holds if and only if every atom is prime.

For a zero s₀ of Λ_F, its *orbit* is {s₀, s₀′} with s₀′ = 1 − s̄₀. The functional equation preserves orbits and multiplicities. Two orbits are distinct or equal; when Re s₀ = 1/2 the orbit is one point.

---

## 1. Prescribing a pole in Gu's construction

**Theorem 1 (PROVED, given [Gu, Sections 4–6]).** Let d ≥ 7 be an integer and s₀ ∈ ℂ with 0 < Re s₀ < 1, and put s₀′ = 1 − s̄₀. Then there are an integer L ≥ 2 and a Dirichlet series M(s) = Σ_n a(n)n^{−s} with the following properties.

1. a(1) = 1. M(s) = Π_p M_p(p^{−s}) for Re s > 1, where each M_p(Z) = 1/R_p(Z) with R_p a polynomial of degree d, R_p(0) = 1, all roots of modulus one. Hence |b_M(p^k)| ≤ d/k and a(n) ≪_ε n^ε.
2. Λ_M(s) := (L²/π)^{ds/2}Γ(ds/2)M(s) extends to a meromorphic function on ℂ with Λ_M(s) = conj Λ_M(1 − s̄).
3. Λ_M − P is entire of finite order. If s₀ ≠ s₀′, then P(s) = r/(s − s₀) − r̄/(s − s₀′) with r ≠ 0. If s₀ = s₀′, then P(s) = r/(s − s₀) with r ∈ iℝ \ {0}.

In particular M is meromorphic of finite order and its only poles are simple poles at s₀ and s₀′. It is not in S and not in S#, because Re s₀ ∈ (0,1) means s₀ ≠ 1.

*Proof.* We run Gu's proof of his Theorem 2.1 for m = 1, v₁ ≡ 1, t = 0 (any admissible data would do). We make two changes: the target function V is replaced by a power function W, and Gu's weight exponent a is allowed to be smaller.

**Step 0 (Gu's set-up).** [Gu, Sections 4–6] produce coefficients a_c = A ∗ B_c. A is a fixed Euler product with unit-root factors of local degree d and random signs (Lemma 4.1). B_c has factor 1/P_{c_p}(p^{−s}) at the primes p of a thin set 𝔅 and 1 elsewhere, with |c_p| ≤ r_p = (log p)^{−3}. All roots of P_c lie on the unit circle [Gu, Section 4.1], which gives item 1. The rest of the set-up is as follows. 𝒯 is the space of radial Schwartz functions with ℜf = conj(Rf) = −f, where R is the radial Fourier transform of Section 3.1. 𝒳 = L¹((0,∞), x^{−a}dx) with norm ‖f‖ = ∫|f|x^{−a}dx. The functions K_{p,λ} ∈ 𝒳 (p ∈ 𝔅, λ ∈ {1, i}) come from Proposition 5.3. S, D, Δ and E are the operators of Sections 4–5, and z_c is defined in Section 4.3. Gu's fixed-point equation (start of Section 6) is

c_{p,λ} = Re{ ∫₀^∞ V(x)K_{p,λ}(x)dx − Σ_n z_c(n)( λ̄ d_p(n) + (EK_{p,λ})(n) ) },

and its solution satisfies the master identity for every radial Schwartz f, with g = Sf:

Re Σ_n a_c(n)f(n) = Re{ ∫₀^∞ V(x)(Kg)(x)dx + Σ_n z_c(n)( Δg(n) − E(Kg)(n) ) }.

**Step 1 (smaller weight exponent).** Gu fixes a = δ = 1/1000. Sections 4–6 hold verbatim for every a = δ ∈ (0, 1/1000]. The parameter a enters only in the following places.

- The kernel bound for Ω and its two-scale consequence in Section 5.2: they need B_d > da and B_d − 1/200 ≥ q* + da. Both inequalities get easier as a decreases.
- The proof of Proposition 5.2 needs three exponents to exceed 1 + δ:
  - e₁ = a + q*ρ − ρ(α − a);
  - e₂ = 1 − a + ρ(γ/2 − a − ε₀);
  - e₃ = a + ρ(q*(1 − γ) + a − α).
  With ρ = 17/40, q* = 149/50, α = 0.501, γ = 1/40 and ε₀ = 1/1000 these are e₁ = 1.053575 + 1.425a, e₂ = 1.0048875 − 1.425a and e₃ = 1.021912 + 1.425a. All three exceed 1 + a for 0 < a ≤ 1/1000 (the binding case is e₂, which needs a < 0.00201). The M-sum in the range M ≤ x^ρ converges because α − a > 0.
- The proof of Proposition 5.3 needs ‖U‖ ≪ L^{−d(1−2a)}Y^{1−2a} + Y^{−a−δ} = L^{−(d/2)(1−2a)} + L^{−da} = o(1), which holds for every fixed a > 0. It also needs the exponent α + ρ − 1 + (1 − α − s)/20 to be negative (it is at most −0.049 for s ≥ 0), and it takes η = s/40.

No other step uses the value of a. In particular Lemma 4.1, Lemma 5.1, Lemma 6.1 and Lemma 6.2 do not. The C++ check in "Enumeration-only data" confirms the three exponent inequalities on a grid.

**Step 2 (choice of exponent).** Let σ_* = min(Re s₀, 1 − Re s₀) ∈ (0, 1/2]. Put ρ := 1 − s₀ if Re s₀ ≤ 1/2 and ρ := s̄₀ otherwise. In both cases Re ρ = 1 − σ_* ∈ [1/2, 1), and {1 − ρ, ρ̄} = {s₀, s₀′}. Fix a := min(1/1000, σ_*/2), so that Re ρ + a < 1.

**Step 3 (the new target).** For κ ∈ ℂ with |κ| ≤ 1 put W(x) = κx^{−ρ}. We claim that for p ∈ 𝔅,

|∫₀^∞ W(x)K_{p,λ}(x)dx| ≪_{a,ρ} p^{−σ₀},   (1.1)

with σ₀ > 0 from [Gu, Proposition 5.3] and an implied constant independent of L and κ.

- On [1, ∞): |W(x)| ≤ x^{−Re ρ} ≤ x^{−a}, so this part is at most ‖K_{p,λ}‖.
- On (0, 1): [Gu, Proposition 5.3] defines K_{p,λ} = J_{p,λ} + UK_{p,λ}. J_{p,λ} vanishes below Y ≥ 1 by its definition. For x < Y, Uf(x) = −ℜf(x) with |Uf(x)| ≪ L^{−d(1−2a)}x^{−a}‖f‖ [Gu, proof of Proposition 5.3]. Hence ∫₀¹ |W||K_{p,λ}| ≪ ‖K_{p,λ}‖ ∫₀¹ x^{−Re ρ−a}dx = ‖K_{p,λ}‖/(1 − Re ρ − a).
- Finally ‖K_{p,λ}‖ ≪ p^{−σ₀} by [Gu, Proposition 5.3].

**Step 4 (the fixed point).** Replace V by W in the fixed-point equation. In the proof of Proposition 6.3, V enters only through the bound ∫|VK_{p,λ}| ≪ p^{−σ₀} = o(r_p) as L → ∞, uniformly in p ∈ 𝔅. By (1.1) the same bound holds for W, uniformly in |κ| ≤ 1. The target term does not depend on c, so the Lipschitz estimate is unchanged. Hence for all sufficiently large L (independently of κ in the unit disc) the modified fixed-point equation has a unique solution in the unit ball. The derivation of the master identity in [Gu, Section 6] is algebraic: multiply the fixed-point equation by ℓ_λ(g(p)), sum, and use the change-of-variables identity of Section 4, the decomposition of B_c and the definition of the interpolation operator D. It therefore gives, for every radial Schwartz f with g = Sf,

Re Σ_n a_c(n)f(n) = Re{ ∫₀^∞ W(x)(Kg)(x)dx + Σ_n z_c(n)( Δg(n) − E(Kg)(n) ) }.   (1.2)

The exchange of sum and integral in ∫W·Kg = Σ_{p,λ} ℓ_λ(g(p))∫WK_{p,λ} is justified by (1.1) and the rapid decay of g. For f ∈ 𝒯, Proposition 5.3 gives Kg = f in 𝒳 (so W·Kg = W·f almost everywhere) and Δg = E(Kg) at 1 and on [Y, ∞). The support of z_c lies in {1} ∪ (Y, ∞). Therefore

Re Σ_n a(n)f(n) = Re ∫₀^∞ κx^{−ρ}f(x)dx   (f ∈ 𝒯),   (1.3)

where a = a_c. As in [Gu], L is fixed first, then the signs, then κ; the bounds are uniform in all three.

**Step 5 (from (1.3) to the meromorphic continuation).** For y > 0 put h_y(x) = exp(−πy r(x)²) with r(x) = x^{1/d}/L. Then Rh_y = y^{−d/2}h_{1/y} [Gu, proof of Lemma 3.2], and the functions h_y − Rh_y and i(h_y + Rh_y) belong to 𝒯. Let μ be the complex measure Σ_n a(n)δ_n − κx^{−ρ}dx on (0, ∞). Every Schwartz f is μ-integrable, because Re ρ < 1. Put Θ_μ(y) = ∫h_y dμ. Exactly as in [Gu, Lemma 3.2], applying (1.3) to these two test functions gives Re[Θ_μ(y) − y^{−d/2}Θ_μ(1/y)] = 0 and Im[Θ_μ(y) + y^{−d/2}Θ_μ(1/y)] = 0. That is,

Θ_μ(y) = y^{−d/2} conj Θ_μ(1/y)   (y > 0).   (1.4)

Write Θ(y) = Σ_n a(n)h_y(n). With the substitution u = πy r(x)²,

Ξ(y) := ∫₀^∞ κx^{−ρ}h_y(x)dx = κ′ y^{−d(1−ρ)/2},  κ′ = κ (d/2) Γ(d(1−ρ)/2) (L²/π)^{d(1−ρ)/2},

and Θ_μ = Θ − Ξ. For Re s > 1, termwise integration (justified by absolute convergence) gives Λ_M(s) = ∫₀^∞ Θ(y)y^{ds/2}dy/y. Split this integral at y = 1.

- On (0, 1) write Θ = Θ_μ + Ξ. The Ξ-part is κ′∫₀¹ y^{d(s−1+ρ)/2}dy/y = (2/d)κ′/(s − (1 − ρ)).
- For the Θ_μ-part substitute y ↦ 1/y and use (1.4). This gives ∫₁^∞ conj Θ_μ(y) y^{d(1−s)/2}dy/y = ∫₁^∞ conj Θ(y) y^{d(1−s)/2}dy/y − (2/d) conj(κ′)/(s − ρ̄). The last integral converges for Re s > Re ρ.

Hence, for Re s > 1,

Λ_M(s) = I(s) + (2/d)[ κ′/(s − (1 − ρ)) − conj(κ′)/(s − ρ̄) ],  I(s) = ∫₁^∞ ( Θ(y)y^{ds/2} + conj Θ(y) y^{d(1−s)/2} ) dy/y.

Θ(y) ≪ e^{−πy/(2L²)} for y ≥ 1 [Gu, Lemma 3.2]. So I is entire of finite order (same estimate as there) and satisfies conj I(1 − s̄) = I(s). The rational part P(s) also satisfies conj P(1 − s̄) = P(s), because 1 − conj(1 − ρ) = ρ̄ and 1 − conj(ρ̄) = 1 − ρ. This proves items 2 and 3 with {1 − ρ, ρ̄} = {s₀, s₀′}. The residue at s₀ is r = (2/d)κ′ if ρ = 1 − s₀, and r = −(2/d)conj κ′ if ρ = s̄₀. In both cases the residue at s₀′ is −r̄.

- If s₀ ≠ s₀′, take any κ ≠ 0. Then r ≠ 0.
- If s₀ = s₀′ (then Re s₀ = 1/2, ρ = 1 − s₀ and 1 − ρ = ρ̄ = s₀), the two terms merge into a single residue (2/d)(κ′ − conj κ′) = (4i/d) Im κ′. Since κ′ = κ·c(L) with c(L) ≠ 0, choose κ = i·conj(c(L))/|c(L)|, which has |κ| = 1. Then κ′ = i|c(L)| and the residue is r = (4i/d)|c(L)| ≠ 0, purely imaginary.

Finally M = Λ_M/((L²/π)^{ds/2}Γ(ds/2)). The gamma factor is finite and non-zero at s₀ and s₀′ because their real parts are positive, and 1/Γ is entire of order 1. So M is meromorphic of finite order with exactly the stated poles. ∎

*Remark 1.1.* The functional M behaves like a Dirichlet series with an additional continuous density κx^{−ρ}: Σ_{n≤x} a(n) = κx^{1−ρ}/(1 − ρ) + (oscillating terms). Its size x^{1/2} on the critical line is compatible with the Ramanujan bound. This is why Gu's random-sign Euler products can absorb it.

---

## 2. Zeros away from the edges of the strip

**Lemma 2 (PROVED).** Let F ∈ S have degree d ≥ 1 and let 0 < a < 1/(2d). Then F has infinitely many zeros with a < Re s < 1 − a. In particular F has infinitely many pairwise distinct zero orbits in this band.

*Proof.* Count zeros of Λ_F (the non-trivial zeros, all in 0 ≤ β ≤ 1) with multiplicity. By the Riemann–von Mangoldt formula for S [St, Theorem 7.7], N(T) := #{ρ : |γ| ≤ T} = (d/π)T log T + O(T).

Suppose that for some T₀ every zero with |γ| > T₀ has β ≤ a or β ≥ 1 − a. The map ρ ↦ 1 − ρ̄ preserves γ and multiplicities and exchanges the two ranges. Hence exactly half of the zeros with T₀ < |γ| ≤ T have β ≥ 1 − a, and their number is (N(T) − N(T₀))/2 ≫ T log T.

Put σ₁ = 1 − 1/(2d). Then 1 − 1/d < σ₁ < 1 − a and σ₁ > 1/2. Apply Littlewood's lemma to F on the rectangles [σ₁, 2] × [T₀, T] and [σ₁, 2] × [−T, −T₀] (with T₀, T chosen to avoid ordinates of zeros, T₀ > 2 so the possible pole at s = 1 is excluded). The horizontal sides contribute O(log T) because arg F(σ + iT) ≪ log T uniformly for σ ≥ σ₁ [St, Chapter 7]. The right sides contribute O(T) because log F is bounded on Re s = 2. This gives

2π Σ_{β>σ₁, T₀<|γ|≤T} (β − σ₁) = ∫_{T₀<|t|≤T} log|F(σ₁ + it)|dt + O(T).

By concavity of log, the integral is at most T log( (2T)^{−1}∫_{−T}^{T}|F(σ₁+it)|²dt ) + O(T). The mean square is O(1) because σ₁ > 1 − 1/d. This is Potter's theorem; it is also proved, using only the axioms, in [Gu, proof of Proposition 3.1]: there one needs b with d/2 < b < 1/(2(1 − σ₁)), which exists exactly when σ₁ > 1 − 1/d. So the left side is O(T).

But the zeros with β ≥ 1 − a contribute at least (1 − a − σ₁)(N(T) − N(T₀))/2 ≫ T log T, which is a contradiction. Distinct zeros with different |γ| lie in distinct orbits, which gives the last sentence. ∎

*Remark.* Convexity alone (|F(1/2 + it)| ≪ |t|^{d/4+ε}) is exactly too weak for this argument on the line σ = 1/2: it bounds the left side by (d/4π)T log T, while the hypothetical edge zeros contribute only (d/4π)(1 − 2a)T log T. The mean-square bound near σ = 1 is what makes the argument work.

For ζ and for Dirichlet L-functions, Hardy's theorem (infinitely many zeros on Re s = 1/2) already gives Lemma 2, with orbits that are single points.

---

## 3. No prime elements, and failure of unique factorisation

**Theorem 3 (PROVED, given Theorem 1 and Lemma 2).** Let F ∈ S have d_F > 0. Then F is not a prime element of S. Precisely, let O₁ ≠ O₂ be two zero orbits of F in the band a < Re s < 1 − a of Lemma 2. Let M₁ and M₂ be the functions of Theorem 1, with d = 7 and poles at O₁ and O₂ respectively. Then

G := FM₁ ∈ S,  H := FM₂ ∈ S,  K := FM₁M₂ ∈ S,  GH = F·K,

and F ∤ G, F ∤ H in S.

*Proof.* We check the axioms for G; K and H are the same.

- *Dirichlet series and coefficient bound.* G is the product of two Dirichlet series that converge absolutely for Re s > 1. a_G = a_F ∗ a_{M₁} with a_F(n), a_{M₁}(n) ≪_ε n^ε, so a_G(n) ≪_ε n^{2ε}d(n) ≪ n^{3ε}, and a_G(1) = 1.
- *Euler product.* b_G = b_F + b_{M₁}, with b_{M₁}(p^k) ≤ 7/k ≪ p^{kθ}.
- *Analytic continuation.* M₁ has simple poles exactly at the points of O₁ (Theorem 1), and F vanishes there (with multiplicity ≥ 1 at each point). So (s − 1)^m G is entire, where m is the pole order of F at 1. For K, the orbits O₁ and O₂ are disjoint, so F vanishes at every pole of M₁M₂ and each pole is simple. Finite order holds because the quotient of finite-order entire functions that is entire has finite order.
- *Functional equation.* Λ_G = γ_Fγ_{M₁}·G = Λ_FΛ_{M₁} satisfies Λ_G(s) = ω_F conj Λ_G(1 − s̄). Its gamma factor is Q_F^s(L²/π)^{7s/2}Π_jΓ(λ_js + μ_j)·Γ(7s/2), which is admissible (Re μ ≥ 0).

GH = F²M₁M₂ = F·K. If F | G in S, then G = FU with U ∈ S, so U = M₁ as meromorphic functions. But M₁ has a pole at a point of O₁, which is not 1 since its real part is < 1, and members of S have no such pole. Hence F ∤ G, and likewise F ∤ H. ∎

**Corollary 3.1 (PROVED). Unique factorisation into primitives fails in S.** Let P ∈ S be primitive (for example P = ζ), and let G, H, K be as in Theorem 3 with F = P. Then P² M₁M₂ = P·K = G·H has two factorisations into primitives that are not rearrangements of one another.

*Proof.* S is atomic [CG, Cor. 3.3]. Take an atomic factorisation of K and prepend P. This is an atomic factorisation of P²M₁M₂ in which P occurs. Take atomic factorisations G = Π A_i and H = Π B_j. If P were some A_i, then G = P·Π_{k≠i}A_k with Π_{k≠i}A_k ∈ S, so P | G, which contradicts Theorem 3. The same holds for the B_j. So Π A_i Π B_j is an atomic factorisation of the same element in which P does not occur. The only unit of S is 1, so the two factorisations differ. ∎

In the form asked for by the conjecture, P₁P₂ = Q₁Q₂ with {P₁, P₂} ≠ {Q₁, Q₂}: take P₁ = PM₁, P₂ = PM₂, Q₁ = P and Q₂ = PM₁M₂. Q₁ is primitive, and Q₁ ∉ {P₁, P₂}. Refining P₁, P₂, Q₂ into primitives gives two different factorisations into primitives (Corollary 3.1). Whether P₁, P₂ and Q₂ can themselves be chosen primitive is Question Q1 below.

**Corollary 3.2 (PROVED). Explicit case.** Let ρ₁ = 1/2 + iγ₁ and ρ₂ = 1/2 + iγ₂ be zeros of ζ on the critical line with γ₁ ≠ γ₂ (for example γ₁ = 14.1347…, γ₂ = 21.0220…, or any two given by Hardy's theorem). Let M₁, M₂ have degree 7 and simple poles at ρ₁, ρ₂ (Theorem 1, case s₀ = s₀′). Then ζM₁, ζM₂ and ζM₁M₂ are entire members of S of degrees 8, 8 and 15, and

ζ²M₁M₂ = ζ·(ζM₁M₂) = (ζM₁)·(ζM₂).

ζ is primitive (it has degree 1), divides the right side, and divides neither factor. The same holds with ζ replaced by any L(s, χ) (χ primitive) or by the L-function of any holomorphic newform, whenever that function is primitive in S.

*Remark 3.3 (consistency).* By [CG, Proposition 4.4], Selberg's orthogonality conjectures imply unique factorisation. Corollary 3.1 therefore implies that orthogonality fails, which is consistent with [Gu, Theorems 1.1–1.2]. Here the failure comes from the M_i, not from an orthogonality computation. Since d = 7 is the smallest degree in which Theorem 1 is available, every counterexample above involves functions of degree ≥ 8.

*Remark 3.4 (what makes a non-prime).* The argument uses only three facts: S allows a pole at s = 1 only; Gu-type Euler products can be given a pole anywhere in the strip (Theorem 1); and every F of positive degree has zeros in the strip (Lemma 2). Divisibility in S is therefore governed by zero sets, but F | GH can hold with the zeros needed to cancel the poles split between G and H. The obstruction recorded in the repository note SelbergClassCounterexampleCrossings (StrongMultiplicityOneFailsForThinExceptionalSets.md, Question Q1) concerned the holomorphy of the fourth function. It is bypassed because the fourth function is not constructed: it is the product FM₁M₂, whose holomorphy is automatic.

---

## 4. The extended class S#

**Corollary 4 (first part PROVED; second part PARTIAL).**
(a) No F ∈ S of positive degree is a prime element of S#.
(b) If ζ is primitive in S#, and FM₁, FM₂, FM₁M₂ (with F = ζ) have factorisations into S#-primitives, then factorisation into primitives in S# is not unique.

*Proof.* (a) S ⊂ S#, so the identity GH = F·K of Theorem 3 holds in S#. If F | G in S#, the quotient is M₁, which has a pole off s = 1 and so is not in S#. (b) is the argument of Corollary 3.1 with S# in place of S. The missing inputs are exactly the stated hypotheses. Degree-0 elements of S# are Dirichlet polynomials [KP], and we do not know how to exclude a degree-0 factor of ζ in S#, nor whether S# is atomic. ∎

---

## 5. A Γ-factor constraint on divisors

**Proposition 5 (PROVED).** Let F ∈ S have gamma factor γ_F(s) = cQ^sΓ(ds/2) (as for every function in [Gu], in the Hexagon preprints 2612.03803 and 2612.03876, and in Theorem 1). Suppose F = GH in S, with γ_G = Q_G^sΠ_{j∈J_G}Γ(λ_js + μ_j) and γ_H likewise. Put n_j = d/(2λ_j) and r_j = dμ_j/(2λ_j). Then:

- every n_j is a positive integer and every r_j a non-negative integer;
- the progressions {r_j + n_jm : m ≥ 0} (j ∈ J_G ∪ J_H) partition ℤ_{≥0};
- d_G = d Σ_{j∈J_G} 1/n_j and d_H = d Σ_{j∈J_H} 1/n_j.

In particular:

1. L(s + iθ, χ) with θ ≠ 0 never divides such an F.
2. If χ is odd, L(s, χ) divides such an F only if d is even.
3. Every divisor of such an F has degree in d·{Σ_{j∈J}1/n_j}, a set of rational multiples of d.

*Proof.* The functional equation of GH has gamma factor γ_Gγ_H. By uniqueness of the gamma factor up to a constant [KP], γ_Gγ_H = c′γ_F. Gamma products have no zeros. So the poles of γ_G and of γ_H, counted with multiplicity, together form the pole set of Γ(ds/2): simple poles at −2k/d, k ≥ 0. Γ(λ_js + μ_j) has simple poles at −(μ_j + m)/λ_j (m ≥ 0), which in units of 2/d are the points r_j + n_jm. Since all poles are simple and the union is exactly ℤ_{≥0}, the progressions are disjoint and cover ℤ_{≥0}. A progression with step n_j and first term r_j inside ℤ_{≥0} has n_j ∈ ℤ_{>0} and r_j ∈ ℤ_{≥0}. Degrees are 2Σλ_j = Σ d/n_j.

For the consequences: L(s + iθ, χ) has μ = (a + iθ)/2 with a ∈ {0, 1}, so r = d(a + iθ)/2 must be a non-negative integer. This forces θ = 0, and forces d even when a = 1. ∎

*Comment.* For d = 7 and the progression cover by even and odd integers, Γ(7s/2) = c·2^{7s/2}Γ(7s/4)Γ(7s/4 + 1/2), so a degree-7 single-gamma function can a priori factor into two pieces of degree 7/2. This degree lies in (3, 4), where (by Proposition 6(b) of the repository note SelbergClassCounterexampleCrossings, DegreeSpectrumOfTheExtendedSelbergClass.md) such a piece is primitive or an L(s + iθ, χ) times a primitive of degree 5/2. Proposition 5 is the bookkeeping for which splittings are possible. It does not decide primitivity.

---

## 6. Divisibility is invisible off thin sets

**Corollary 6 (PROVED, given Theorem 1 and Theorem 1 of the repository note SelbergClassCounterexampleCrossings, StrongMultiplicityOneFailsForThinExceptionalSets.md).** For every F ∈ S of positive degree there is G ∈ S with:

- G_p = F_p for every prime p outside a set E with Σ_{p∈E}1/p < ∞ and #E(x) ≪ x/(log x)²;
- d_G = d_F + 7;
- F ∤ G.

*Proof.* The cited repository theorem (local degree D = 0) changes only the local factors of A at primes outside the thin set B₀ ∪ [2, Y], setting them to 1. Theorem 1 changes only the target functional. The two changes enter Gu's argument at different places, through A in Lemma 4.1 and the coefficient bounds versus through V in the fixed-point equation, and the verifications in both are unchanged. So there is M with M_p = 1 for p ∉ E := B₀ ∪ [2, Y] and with a simple pole at a point of one zero orbit of F (Lemma 2). Put G = FM. Then G ∈ S as in Theorem 3, G_p = F_pM_p = F_p for p ∉ E, and G/F = M ∉ S. ∎

So the Euler factors of ζ at all primes outside a set with Σ1/p < ∞ are shared by a member of S of degree 8 that is not divisible by ζ.

---

## 7. What separates S from the automorphic class

Let 𝒜 be the set of L-functions L(s, Π) of isobaric automorphic representations Π = π₁ ⊞ … ⊞ π_k of GL_n(𝔸_ℚ) (unitary cuspidal π_i) that lie in S. By [JS, Theorem 4.4], L(s, Π) determines the multiset {π_i}. Hence 𝒜 is a free commutative monoid on the cuspidal L-functions, and every cuspidal L(s, π) ∈ 𝒜 is prime *within 𝒜*.

**Proposition 7 (PROVED, given Theorem 3 and [JS]).** No element of 𝒜 of positive degree is prime in S. In particular every primitive automorphic L-function in S (ζ, L(s, χ), and L(s, f) for holomorphic newforms f when primitive) is an atom of S that is not a prime of S. The inclusion 𝒜 ⊂ S does not preserve primality.

*Proof.* 𝒜 ⊂ S, so Theorem 3 applies to every element of 𝒜 of positive degree. ∎

*Clean invariant.* The cleanest invariant separating S from any class of L-functions with unique isobaric decomposition is primality of atoms:

- in 𝒜 every atom is prime;
- in S no atom is prime (Theorem 3).

Before this, the known separations were analytic: failure of orthogonality and of the Rankin–Selberg pole structure [Gu], and non-automorphic primitives in degree ≥ 23 [Gu, Theorem 1.3, which depends on Dirichlet GRH through Gu's Lemma 10.1]. Primality is purely multiplicative and unconditional given [Gu, Sections 4–6]. It shows that no characterisation of 𝒜 inside S can consist of axioms that are closed under the operations used here: products, and quotients by members of S that are entire away from s = 1.

---

## What is new relative to the sources

- Theorem 1: new. Gu prescribes a target V that vanishes on 𝒯, to force primitivity. Using a target that does not vanish on 𝒯 and reading off the residue, so that Gu's machine produces Euler products with a prescribed pole, is not in [Gu] or in the repository notes. The observation that a ∈ (0, 1/1000] is free is a verification.
- Lemma 2: the statement for general F ∈ S is standard in spirit (it is a weak zero-density estimate near σ = 1). We did not find it stated for S, and it is proved here from [St] and the mean-square bound.
- Theorem 3, Corollaries 3.1 and 3.2: new. They answer the unique factorisation question of Conrey and Ghosh negatively. That question is recorded as open in [CG], in the Kaczorowski–Perelli surveys, and in the repository note SelbergClassCounterexampleCrossings (Q1 there).
- Corollary 4(a): new. 4(b) is a reduction.
- Proposition 5: an elementary consequence of the uniqueness of gamma factors. We did not find the exact-cover formulation in print.
- Corollary 6: new combination.
- Proposition 7: new formulation of the separation.

## Enumeration-only data

Program: checks.cpp beside this report (g++ -O2 -std=c++17; it runs in under a minute).

1. Gu's three exponent inequalities e₁, e₂, e₃ > 1 + a, and the exponent of Proposition 5.3 being negative, were checked for a = k·10⁻⁶ (k = 1, …, 1000): no violations. At a = 10⁻⁶: e₁ = 1.053576, e₂ = 1.004886, e₃ = 1.021914, and the Proposition 5.3 exponent is −0.04905. At a = 10⁻³: e₁ = 1.055, e₂ = 1.003462, e₃ = 1.023337.
2. The Gaussian Mellin formula ∫₀^∞ x^{−ρ}e^{−πy x^{2/d}/L²}dx = (d/2)Γ(d(1−ρ)/2)(L²/(πy))^{d(1−ρ)/2} used in Step 5 was checked numerically for d ∈ {7, 8, 11}, L ∈ {2, 3}, y ∈ {0.3, 1, 2.5} and three complex ρ with 0.5 ≤ Re ρ ≤ 0.7 and |Im ρ| ≤ 1.1. The maximum relative error was 5·10⁻⁶, which is quadrature and Lanczos-approximation error. For large |Im ρ| the check is numerically ill-conditioned (the value decays like e^{−π|Im|d/4}), so it was restricted to small |Im ρ|.
3. The symmetry conj P(1 − s̄) = P(s) of the polar part P(s) = (2/d)[κ′/(s − s₀) − conj κ′/(s − s₀′)] was checked at 100 points: maximum error 1.1·10⁻¹⁶.

## Open questions

- **Q1 (primitive four-term counterexample).** Are there primitive P₁, P₂, Q₁, Q₂ ∈ S with P₁P₂ = Q₁Q₂ and {P₁, P₂} ≠ {Q₁, Q₂}? Corollary 3.1 gives this with Q₁ primitive but without control of the primitivity of P₁ = PM₁, P₂ = PM₂, Q₂ = PM₁M₂. A route would be Gu's oscillatory criterion [Gu, Prop. 3.1] for products FM. This needs a lower bound for Σ (a_F ∗ a_M)(n)φ_X(n) with the phase of degree d_F + d, which the master identity does not give directly.
- **Q2 (S#).** Is S# atomic, and is ζ primitive in S#? Either answer settles Corollary 4(b).
- **Q3 (elasticity).** Are the lengths of atomic factorisations of a fixed element of S bounded in ratio? The identity ζ^kΠ_{i≤k}M_i = Π_{i≤k}(ζM_i) = ζ^{k−1}(ζΠM_i) is a candidate for unbounded elasticity, if the atom counts of ζM_i and of ζΠM_i can be computed.
- **Q4 (strong multiplicity one, finite exceptional sets).** For F, G ∈ S with a_F(p) = a_G(p) for all but finitely many p, is F = G? Theorem 1 and Corollary 6 only produce exceptional sets with Σ1/p < ∞. The constructions here never give finitely many exceptions, because Gu's interpolation needs a correction prime in every interval [x, x + x^{23/40}]. In the repository note SelbergClassCounterexampleCrossings the admissible exponent κ* of exceptional sets #E(x) ≪ x^κ is known to lie in [1/2, 1]. The binding constraint for lowering it in Gu's scheme is the bound ∫|K_p| ≪ p^{−σ₀}, whose implied loss grows like the inverse sample density.
- **Q5 (small degree).** Can M in Theorem 1 be taken of degree ≤ 6? This would give non-prime witnesses of degree d_F + d with d < 7. Gu's method needs d ≥ 7 through the kernel bound for Ω in Section 4.
