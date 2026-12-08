# Proofs

Announced statements: "announced by L. Alpöge and coauthor, December 2026 (alpo.ge/statements_only.tar.gz); full proof not yet public".

## 1. One unknown (Result 1)

Let F ∈ Z[x_1..x_r, w]. On input x, write F(x, w) = Σ_{i≤e} c_i(x) w^i. The c_i(x) are integers of O(ℓ(x)) bits, and e is fixed. If all c_i(x) = 0, every w is a witness and x ∈ L_{F,p} (take w = 0). Otherwise compute the integer roots of the nonzero polynomial Σ c_i(x) w^i: by factoring over Q (Lenstra–Lenstra–Lovász), or by locating its at most e real roots to precision 1/3 and testing the nearest integers. Keep the roots in the box, and in N for the N-version. All in polynomial time. ∎

## 2. Two parameters, two unknowns (Result 2)

**Theorem (Manders–Adleman 1978).** MA = {(α, β, γ) ∈ N³ : ∃ y₁, y₂ ∈ N, αy₁² + βy₂ = γ} is NP-complete.

Let L₂ = {(β, γ) ∈ N² : ∃ y₁, y₂ ∈ N, (β+1)y₁² + βy₂ = γ}. L₂ ∈ NP, since y₁ ≤ √γ and y₂ ≤ γ.

**Reduction MA ≤_p L₂.** Fix a yes-instance Y₀ = (0, 0) and a no-instance N₀ = (0, 2) of L₂ (with β = 0 the condition is y₁² = γ). Input (α, β, γ):
1. If α = 0: decide βy₂ = γ directly (β | γ, or β = γ = 0) and output Y₀ or N₀. If β = 0: decide αy₁² = γ (integer square root) and output Y₀ or N₀.
2. Let g = gcd(α, β). If g ∤ γ, output N₀. Else put α' = α/g, β' = β/g, γ' = γ/g, so gcd(α', β') = 1 and the solution sets are unchanged.
3. Let a ≡ γ'·α'^{−1} (mod β') (extended Euclid) and c = ⌊√(γ'/α')⌋ (integer square root of ⌊γ'/α'⌋).
4. Let γ* be the least integer ≥ (β'+1)c² with γ* ≡ a (mod β'), so γ* < (β'+1)c² + β'. Output (β', γ*).

*Correctness.* Let y ∈ N.

(i) There is y₂ ∈ N with α'y² + β'y₂ = γ' ⟺ α'y² ≤ γ' and α'y² ≡ γ' (mod β') ⟺ y ≤ c and y² ≡ a (mod β').

(ii) There is y₂ ∈ N with (β'+1)y² + β'y₂ = γ* ⟺ (β'+1)y² ≤ γ* and y² ≡ γ* ≡ a (mod β'), using (β'+1) ≡ 1. Now (β'+1)y² ≤ γ* ⟺ y ≤ c:
- if y ≤ c, then (β'+1)y² ≤ (β'+1)c² ≤ γ*;
- if y ≥ c + 1, then (β'+1)y² ≥ (β'+1)(c² + 2c + 1) ≥ (β'+1)c² + β' + 1 > γ*.

So both instances have exactly the same set of y₁, and the reduction is correct. All steps are polynomial time and the output has polynomially many bits. ∎

## 3. One parameter, three unknowns (Result 3)

Let J(β, γ) = (β + γ)² + γ. On N² it is injective: with s = β + γ, the values s² + γ for 0 ≤ γ ≤ s fill [s², s² + s], and these intervals are disjoint for different s. Given x, decode s = ⌊√x⌋ and γ = x − s². Then x ∈ J(N²) iff γ ≤ s, in which case β = s − γ.

Let L₃ = J(L₂) = {x : ∃ β, y₁, y₂ ∈ N, x = (β + γ)² + γ, γ = (β+1)y₁² + βy₂}. This is L_{F,p} for

  F(x; β, y₁, y₂) = x − (β + (β+1)y₁² + βy₂)² − (β+1)y₁² − βy₂,

with p(n) = n + 1, because any solution has β, y₁, y₂ ≤ γ ≤ x. By injectivity, x ∈ L₃ ⟺ x = J(β, γ) with (β, γ) ∈ L₂. Hence L₂ ≤_p L₃ via (β, γ) ↦ J(β, γ), and L₃ ≤_p L₂ by decoding. So L₃ is NP-complete, with k = 3 unknowns and one input.

Value set: P(β, y₁, y₂) = J(β, (β+1)y₁² + βy₂) ∈ Z[β, y₁, y₂] has P(N³) = L₃ ⊆ N. So μ(N) ≤ 3. Lower bounds ν(N), μ(N) ≥ 2 follow from Result 1 if P ≠ NP: for μ, the set P(N) is decided by root finding. ∎

## 4. Over Z (Result 4)

Let T(t) = t(t+1)/2. Then T(t) ≥ 0 for every t ∈ Z, and by Gauss every n ∈ N is T(t₁) + T(t₂) + T(t₃), with |t_i| ≤ √(2n) + 1. In Result 2 keep β, γ as inputs and substitute y₂ = T(c₁) + T(c₂) + T(c₃), y₁ ∈ Z (only y₁² occurs). After multiplying by 2 this is an integer polynomial in the four unknowns y₁, c₁, c₂, c₃. Its integer zeros are exactly the N-solutions of Result 2, up to the sign of y₁ and the choice of the c_i. So cell (2, 4) over Z is NP-complete.

In Result 3, also substitute β = T(b₁) + T(b₂) + T(b₃). This gives 1 + 3 + 3 = 7 unknowns over Z. Every integer zero yields β, y₂ ∈ N and hence a genuine decoding x = J(β, γ). So ν(Z) ≤ 7, and the corresponding value set gives μ(Z) ≤ 7. ∎

## 5. The two-unknown cell (Result 5)

Let F ∈ Z[x, w₁, w₂] be non-constant in w, and let S = {F = 0} ⊂ A³ with the projection π: S → A¹_x.

*(a) Genus.* Suppose every geometric component of the generic fibre of π has geometric genus ≥ 2. Then the same holds for V_x = π^{−1}(x) for all x outside a finite set:
- Let S' be a resolution of singularities of (the reduced) S. The composite S' → A¹ is smooth over a dense open U ⊂ A¹ (generic smoothness).
- Over U, the fibres S'_x are smooth curves whose components all have the same genus as the components of the generic fibre (the genus is locally constant in smooth proper families after compactifying, and the open curves have the same smooth projective models).
- S' → S is an isomorphism outside a closed subset of dimension ≤ 1. Removing from U the finitely many x for which V_x has a component inside that subset, S'_x → V_x is birational on every component.
- So the geometric components of V_x have genus ≥ 2: V_x is hereditarily of general type (for curves this is exactly the genus condition).

By ConstantAmbiguityBarrierForHyperbolicDiophantineProblems, Result 2 (using UniformBombieriLang.lean `Count`), L_{F,p} ∈ UP_{≤c}. NP-hardness would then give NP ⊆ SPP. So if L_{F,p} is NP-complete and NP ⊄ SPP, the generic fibre has a geometric component of genus ≤ 1.

*(b) Log type.* If every component of S of dimension 2 were of log general type, then by FixedDiophantineFamiliesAndLogSpecialLoci, Result 2 (using BombieriLangConjecture.lean `LangVojtaGenerated`), no 2-dimensional component would contain dense integral points. The closure of the integral points would then have dimension ≤ 1, and L_{F,p} ∈ P by Result 3 of that package. So if L_{F,p} is NP-complete and P ≠ NP, some 2-dimensional component S of S_F has dense integral points and κ̄(S) ≤ 1. That component dominates A¹_x (a vertical surface would lie in one fibre, but fibres are curves). By (a), applied to the components of S, its fibres include genus ≤ 1 curves, unless NP ⊆ SPP.

Combined with FixedDiophantineFamiliesAndLogSpecialLoci, Result 5: if S is smooth, it is A¹-fibred, G_m-fibred or of log Calabi–Yau type. ∎

## 6. Examples (Result 6)

- x = y₁² + y₂²: in NP trivially. In coNP: the certificate is the factorisation of x with Pratt primality certificates; check whether some prime ≡ 3 (mod 4) divides x to an odd power. Over N the same.
- x = y₁² − y₂³: the fibre y₁² = y₂³ + x is a Mordell curve (genus 1, one place at infinity). By the announced `AllDegrees.Siegel`, in the Lang–Hall form of IntegralPointsThueMahlerAndTwoUnknownComplexity, Result 4, every solution has |y₂| ≤ (e·x)^{3^{2^{420}}}, so it is in NP. The number of witnesses is unbounded (scaling, as in the companion package §8), so no ambiguity barrier applies.
- x = y₁⁴ + y₂⁴ (x ≠ 0): the fibre is a smooth plane quartic, genus 3. x = y₁² + y₂⁵: y₁² = x − y₂⁵ is hyperelliptic of genus 2 (x − y₂⁵ is squarefree for x ≠ 0). Both are hereditarily of general type for x ≠ 0, so they lie in UP_{≤c} and are not NP-hard unless NP ⊆ SPP. ∎

## Self-check (adversarial)

- *Result 2, edge cases.* β' = 1: then a = 0, every y² ≡ 0, and the instances are always yes (y = 0 works on both sides). y = 0 is allowed on both sides, so no positivity mismatch arises (this is why we reduce from MA, not from the "positive x < c" quadratic congruence problem).
- *Result 3, injectivity.* J is injective on N², not on Z². Over Z this is why β must be made non-negative (Result 4).
- *Result 5(a).* It uses genericity in x only. The finitely many exceptional fibres are handled by a table in the companion package's verifier.
- *Weakest step.* §5(a), the genus-constancy argument through a resolution. It is standard, but it is written here as a sketch, not with every detail.
