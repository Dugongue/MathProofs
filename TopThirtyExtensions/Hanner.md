# Complex Hanner inequality: the range 0 < p < 1, exact equality cases, rotation-invariant variables, and extremality of Steinhaus sequences

**Status.** Written proofs, not independently audited.

The base result is the Steinhaus case for 1 ≤ p ≤ 2. It is already in this repository at [CrossBranchResolutions/HANNER.md](../CrossBranchResolutions/HANNER.md). This file builds on its regularised Hessian identity and keeps its notation.

## Source

J. Jenkins and T. Tkocz, *Complex Hanner's inequality for many functions*, Israel J. Math. 262 (2024), [arXiv:2207.09122v2](https://arxiv.org/html/2207.09122v2).

- After their Theorem 1 (d = 2) they write: "When 1 ≤ p ≤ 2, we conjecture that the reverse inequality continues to hold for d = 2."
- §3.2 says that in the Steinhaus case "only the range 1 < p < 2 is left open."

## Notation

ξ₁, …, ξₙ are i.i.d. uniform on the complex unit circle. For p > 0, ‖f‖_p = (∫|f|^p)^{1/p}, which is a quasi-norm when p < 1. Define

  Φ_p(x) = E|Σ_i x_i^{1/p} ξ_i|^p  for x in the closed orthant [0, ∞)ⁿ.

For ε > 0, put a_i = x_i^{1/p}, S = Σ a_i ξ_i and T = ε + |S|². Define v_i = Im(S̄ ξ_i), C_ij = Re(ξ̄_i ξ_j), w = T^{(p−4)/2} and D = diag(a_i^{p−1}). The base file proves, for x in the open orthant,

  D (∇² F_{p,ε}) D = (2 − p) E[ w ( v vᵀ + (ε/p) C ) ],   where F_{p,ε}(x) = E T^{p/2}.   (H)

It also shows that Φ_p is convex on the closed orthant for 0 < p ≤ 2 and concave for p ≥ 2, and that F_{p,ε} → Φ_p pointwise.

## Theorem A′ (the range 0 < p < 1)

Let 0 < p < 1. Let (Ω, μ) be a probability space, and let f₁, …, fₙ be complex functions with ∫|f_i|^p < ∞. Then

  E ∫ |Σ_i ξ_i f_i|^p dμ ≥ E |Σ_i ξ_i ‖f_i‖_p|^p.

*Proof.*
1. Put x(s) = (|f_i(s)|^p)_i. Then x ∈ L¹(μ; [0, ∞)ⁿ).
2. The uniform phases absorb the arguments of the f_i(s), so E|Σ ξ_i f_i(s)|^p = Φ_p(x(s)).
3. Φ_p is continuous and convex on the closed orthant (base file, §5, which covers all 0 < p ≤ 2).
4. Φ_p is integrable along x(s): for p < 1, (Σ a_i)^p ≤ Σ a_i^p, so Φ_p(x) ≤ Σ x_i.
5. Jensen's inequality gives ∫Φ_p(x(s)) dμ ≥ Φ_p(∫x dμ). The right side is the right side of the claim, since (∫x dμ)_i^{1/p} = ‖f_i‖_p. ∎

The source conjectures only 1 ≤ p ≤ 2. The same Jensen step with concavity reproves the p ≥ 2 Steinhaus case of Jenkins–Tkocz Theorem 1, which is known.

**General measure spaces.** These reduce to the probability case by the density normalisation in [HeadlineResearchProofs/AnalysisRademacherThreeFunctions.md](../HeadlineResearchProofs/AnalysisRademacherThreeFunctions.md). Take density proportional to Σ|f_i|^p and divide each f_i by the density to the power 1/p.

## Theorem E (exact equality cases)

Let 0 < p < ∞ with p ≠ 2. Let (Ω, μ) be a probability space and f_i ∈ L^p(μ) complex. Then equality holds in

  E ∫|Σ ξ_i f_i|^p ≥ E|Σ ξ_i ‖f_i‖_p|^p   (for p < 2),

or in the reverse inequality (for p > 2), if and only if there is a measurable h ≥ 0 such that

  |f_i(s)| = ‖f_i‖_p h(s)  for μ-a.e. s and every i.

### Lemma 1 (strict convexity off rays)

Let n ≥ 2 and 0 < p < 2. Let x, y ∈ [0, ∞)ⁿ be nonzero and not proportional. Then Φ_p is strictly convex on the segment [x, y]. For p > 2 the same holds with "strictly concave".

*Proof.*

*Reduction to the open orthant.* Coordinates where both x and y vanish can be dropped, because Φ_p in the remaining variables is the same function. So assume the union of the supports is all of [n]. Then every point z(t) = (1 − t)x + t y with 0 < t < 1 lies in the open orthant. Fix such t and a small δ > 0 with [t − δ, t + δ] ⊂ (0, 1). Put h = y − x, and set g_ε(τ) = F_{p,ε}(z(τ)) and g(τ) = Φ_p(z(τ)).

*Second differences.* Taylor's formula gives

  g_ε(t+δ) + g_ε(t−δ) − 2g_ε(t) = ∫_{−δ}^{δ} (δ − |σ|) g_ε''(t+σ) dσ.

Put b = D(z)⁻¹ h, where D(z) is D evaluated at z = z(t + σ). By (H),

  g_ε'' = bᵀ D ∇²F D b ≥ (2 − p) E[ w (v·b)² ],

because the term with C is positive semidefinite.

*Passing to ε → 0.* As ε ↓ 0, the left side tends to the second difference of g, by pointwise convergence. On the right, the integrand is nonnegative and w (v·b)² → |S|^{p−4}(v·b)² wherever S ≠ 0. That is almost every phase vector, since n ≥ 2 and a ≠ 0. Fatou's lemma then gives

  g(t+δ) + g(t−δ) − 2g(t) ≥ (2 − p) ∫_{−δ}^{δ} (δ − |σ|) E[ |S|^{p−4} (v·b)² ] dσ.

*The right side is positive.* We have

  v·b = Im(S̄ Σ_j b_j ξ_j) = Σ_{i<j} (a_i b_j − a_j b_i) sin(θ_j − θ_i),

where ξ_j = e^{iθ_j}. The functions sin(θ_j − θ_i) for i < j are linearly independent trigonometric polynomials. So v·b vanishes identically only if b ∝ a. In the original coordinates, b ∝ a means h ∝ D(z) a = (a_i^p) = z(t + σ). That would make y − x proportional to a positive combination of x and y. Since x and y are nonzero, nonnegative and not proportional, this cannot happen. Hence v·b is a nonzero trigonometric polynomial, nonzero almost everywhere. Also |S|^{p−4} > 0. So the right side is strictly positive.

*Conclusion.* g has strictly positive second differences on (0, 1), so it is strictly convex there. A convex function on [0, 1] that is affine on [0, 1] is affine on (0, 1). Strict convexity on (0, 1) therefore gives strict convexity on [0, 1].

*The case p > 2.* Factor (H) as −(p − 2)(…), use the same lower bound with the signs reversed, and apply Fatou in the same way. This works for every p > 2: when p ≥ 4 the weight w is bounded and converges pointwise, and when p < 4 it increases. ∎

### Proof of Theorem E

Take p < 2; the case p > 2 is the same with all inequalities reversed and a superdifferential in place of a subdifferential. If n = 1, both sides equal ‖f₁‖_p^p and the condition holds trivially, so assume n ≥ 2.

1. **Reduce to the interior.** Drop every i with f_i = 0 a.e.; the equality condition is unaffected. Then x̄ = ∫x dμ lies in the open orthant.
2. **A linear support.** Φ_p is convex and finite near x̄, so it has a subgradient ℓ there: Φ_p(x) ≥ Φ_p(x̄) + ℓ·(x − x̄) on the orthant.
3. **The support passes through 0.** Put x = λx̄ and use 1-homogeneity. This gives (λ − 1)Φ_p(x̄) ≥ (λ − 1) ℓ·x̄ for all λ ≥ 0, so ℓ·x̄ = Φ_p(x̄). Hence Φ_p ≥ ℓ on the whole orthant.
4. **Equality forces x(s) onto one cone.** Suppose equality holds in Jensen. Then ∫(Φ_p(x(s)) − ℓ·x(s)) dμ = Φ_p(x̄) − ℓ·x̄ = 0. The integrand is nonnegative, so x(s) lies a.e. in E = {x : Φ_p(x) = ℓ·x}.
5. **E is a ray.** E is a convex cone. If x, y ∈ E, then Φ_p(x + y) ≤ Φ_p(x) + Φ_p(y) = ℓ·(x + y) ≤ Φ_p(x + y), using 1-homogeneous convexity. On E, Φ_p is linear. By Lemma 1, E therefore contains no two non-proportional nonzero points. Since x̄ ∈ E, every point of E is a nonnegative multiple of x̄.
6. **Conclude.** So x(s) = h(s)^p x̄ a.e. for some h ≥ 0, which says |f_i(s)| = ‖f_i‖_p h(s).
7. **Converse.** Suppose |f_i(s)| = ‖f_i‖_p h(s) with some f_i ≠ 0. Then ∫h^p = 1, x(s) = h(s)^p x̄, and ∫Φ_p(x(s)) dμ = Φ_p(x̄)∫h^p = Φ_p(x̄). ∎

## Theorem M (independent rotation-invariant variables)

Let ζ₁, …, ζₙ be independent complex random variables. Assume each is rotation invariant (ζ_i and e^{iφ}ζ_i have the same law for every φ) and E|ζ_i|^p < ∞. Then for 0 < p ≤ 2,

  E ∫ |Σ ζ_i f_i|^p ≥ E |Σ ζ_i ‖f_i‖_p|^p,

and the inequality reverses for p ≥ 2. Complex Gaussians are an example.

*Proof.* A rotation-invariant ζ_i has the same law as R_i ξ_i, with R_i = |ζ_i| independent of a uniform phase ξ_i. All of these variables can be taken jointly independent.

Condition on R = (R_i). Apply Theorem A′ (for p < 1) or the base theorem (for 1 ≤ p ≤ 2) to the functions R_i f_i, whose norms are R_i ‖f_i‖_p. Then integrate over R using Tonelli's theorem. ∎

## Corollary U (Steinhaus sequences are minimal for 0 < p ≤ 2)

Let 0 < p ≤ 2. Let (x_k) be a normalised basic sequence in complex L_p that is C-1-unconditional, meaning ‖Σ ω_k a_k x_k‖_p = ‖Σ a_k x_k‖_p for all unimodular ω_k. Then for all finitely supported scalars (a_k),

  ‖Σ a_k x_k‖_p ≥ (E|Σ a_k ξ_k|^p)^{1/p}.

The inequality reverses for p ≥ 2. The p ≥ 2 direction is the d = 2 case of Jenkins–Tkocz Corollary 8(iii); the 0 < p ≤ 2 statement is its reverse.

*Proof.*
1. By C-1-unconditionality, ‖Σ a_k x_k‖_p^p = E‖Σ ξ_k a_k x_k‖_p^p.
2. By the base theorem or Theorem A′, applied to f_k = a_k x_k, this is at least E|Σ ξ_k |a_k||^p.
3. Phase invariance turns E|Σ ξ_k |a_k||^p into E|Σ ξ_k a_k|^p. ∎

By Theorem E (for p ≠ 2), equality holds for a given coefficient vector exactly when the |x_k| with a_k ≠ 0 coincide a.e. So the Steinhaus sequence is extremal.

## Audit note: the Rademacher case with three functions

The proof in [HeadlineResearchProofs/AnalysisRademacherThreeFunctions.md](../HeadlineResearchProofs/AnalysisRademacherThreeFunctions.md) covers n = 3, all p > 1 with p ≠ 2, and p = 1 by a limit. It was re-checked step by step and no mathematical error was found. The checked steps include:
- the signed-Laplacian formula;
- the dominant-star case;
- the triangle case, including the series-conductance criterion, the interval-average comparison, and the polynomial identity LHS − RHS = d(2b² + 4b(c − d) + 2c(b − d) + d²) > 0;
- the passage to global convexity along segments;
- the normalisation of measure spaces and the Gaussian lift.

Three write-up gaps remain. They are expository, not mathematical.
- **G1.** The equality paragraph about segments that avoid zero sets needs a cleaner write-up, including the edge case a = b = c, where R_U = ∞.
- **G2.** The limit to infinite-dimensional separable Hilbert space is only sketched.
- **G3.** No equality claim is made at p = 1.

The general-n Rademacher case remains **OPEN**. Numerical Hessian checks for n ≤ 7 found no counterexample; these are diagnostics, not a proof.
