# Proofs

Setting. x = (x₁, x₂), germs at 0 ∈ R². For k ∈ {0, 1, 2, …, ∞, ω} (ω = real analytic) a polynomial equation
P(x, y) = 0 with integer coefficients is *C^k-solvable* if there are C^k germs y = g(x) with P(x, g(x)) ≡ 0 near 0.
R{x} denotes convergent real power series, C{x} complex ones; for h ∈ C{x}, h̄ is the series with conjugated
coefficients, so h̄(x) = conj(h(x)) at real points.

## 1. Non-negative analytic germs in two variables are sums of two squares

**Theorem 1.** Let f ∈ R{x₁, x₂} with f ≥ 0 on a neighbourhood of 0. Then f = A² + B² with A, B ∈ R{x₁, x₂}.

This is classical (positive semidefinite = sum of squares, and Pythagoras number 2, for the ring of two-variable
convergent power series; see the credits in the README). We give a complete proof, because everything below rests on it.

We may assume f ≢ 0. R{x} and C{x} are UFDs (Weierstrass preparation), C{x} = R{x} ⊗ C, conjugation h ↦ h̄ is a ring
involution of C{x} with fixed ring R{x}, and an element of C{x} with h̄ = h lies in R{x}.

**Lemma 1.1 (Hilbert 90 for units).** If λ is a unit of C{x} with λλ̄ = 1, then λ = μ/μ̄ for a unit μ.

*Proof.* |λ(0)| = 1. If λ(0) ≠ −1 put μ = 1 + λ, a unit; since λ̄ = 1/λ, μ/μ̄ = (1+λ)/(1+1/λ) = λ. If λ(0) = −1 put
μ = i(1 − λ), a unit with μ̄ = −i(1 − 1/λ) = i(1 − λ)/λ, so μ/μ̄ = λ. ∎

**Lemma 1.2 (two kinds of real prime).** Let p ∈ R{x} be irreducible with p(0) = 0. Then either
(i) p = c·h·h̄ with c a real unit and h ∈ C{x} irreducible, h not associate to h̄; or
(ii) p is irreducible in C{x}.

*Proof.* Let h be an irreducible factor of p in C{x}. Then h̄ divides p̄ = p. If h is not associate to h̄, then h·h̄
divides p; h·h̄ is fixed by conjugation, hence real, and the quotient p/(h h̄) is fixed by conjugation, hence real; since
p is irreducible in R{x}, the quotient is a unit c: case (i). If h is associate to h̄, i.e. h = λh̄ with λ a unit, then
h = λh̄ = λλ̄h, so λλ̄ = 1, λ = μ/μ̄ by Lemma 1.1, and h/μ is fixed by conjugation: (h/μ)‾ = h̄/μ̄ = h/(λμ̄) = h/μ. So
h/μ is a real irreducible factor of p, hence p = unit·h, irreducible in C{x}: case (ii). ∎

**Lemma 1.3 (type (ii) primes change sign).** If p is of type (ii), there is a real-analytic arc Γ ⊂ {p = 0} ∩ R²
through 0 such that dp ≠ 0 at every point of Γ \ {0} near 0. In particular p takes both signs in every neighbourhood
of 0, and near every point q ∈ Γ \ {0}.

*Proof.* The complex curve germ C = {p = 0} ⊂ C² is irreducible. Let γ: (C, 0) → (C², 0) be its normalisation, a
holomorphic map, injective near 0. Since p is real, C is invariant under complex conjugation σ, so γ*(s) := σ(γ(s̄)) is
another holomorphic injective parametrisation of the irreducible germ C; by uniqueness of the normalisation,
γ* = γ ∘ φ for a biholomorphic germ φ of (C, 0). Put τ(s) = φ(s̄). Then σ(γ(s)) = γ(τ(s)), τ is antiholomorphic, and
since σ² = id and γ is injective, τ² = id. An antiholomorphic involution of (C, 0) has as fixed set a smooth real arc
through 0 (see the remark below). On that arc,
σ(γ(s)) = γ(s), so Γ := γ(Fix τ) consists of real points, and it is infinite since γ is injective. Γ is a real
semianalytic arc through 0 in {p = 0} ∩ R².

Since p is irreducible in C{x}, it is reduced, and C \ {0} is a smooth curve near 0 on which p vanishes to first order,
so dp ≠ 0 on C \ {0} near 0; in particular at every q ∈ Γ \ {0}. At such q, dp(q) is a non-zero real covector, so p
changes sign across Γ near q. ∎

*Remark on the fixed arc.* For completeness: write τ(s) = a s̄ + O(|s|²) with |a| = 1 (τ² = id forces a·ā = 1).
Replacing s by e^{iθ}s with e^{2iθ} = a makes dτ(0) = complex conjugation; then the map
ψ(s) = (s + \overline{τ(s)})/2 is a local diffeomorphism (dψ(0) = id) with ψ ∘ τ = conj ∘ ψ, so Fix τ = ψ⁻¹(R) is a smooth
real arc.

**Proof of Theorem 1.** Factor f = u · ∏ p_i^{e_i} in R{x}, u a unit, p_i pairwise non-associate irreducibles with
p_i(0) = 0. Two non-associate primes meet only at 0 near 0 (their common zero locus in C² is a finite set of germs, i.e.
{0} near 0).

Let p_i be of type (ii) and Γ_i its arc. At q ∈ Γ_i \ {0} close to 0, the other factors p_j (j ≠ i) and u are
non-zero, so near q, f = (non-vanishing analytic function) · p_i^{e_i}. As p_i changes sign at q, f ≥ 0 forces e_i even.

For p_i of type (i), p_i = c_i h_i h̄_i. Collect: f = U · ∏_{(ii)} p_i^{2a_i} · ∏_{(i)} (h_i h̄_i)^{e_i}, with
U = u ∏ c_i^{e_i} a real unit. At real points the product is ≥ 0 and non-zero off a proper analytic subset, so f ≥ 0
gives U(0) > 0, and U = w² with w = √U ∈ R{x} a unit. Put

  H = w · ∏_{(ii)} p_i^{a_i} · ∏_{(i)} h_i^{e_i} ∈ C{x}.

Then H·H̄ = f (as series; p_i and w are real). Write H = A + iB with A = (H + H̄)/2, B = (H − H̄)/(2i), both fixed by
conjugation, hence in R{x}. Then H̄ = A − iB and f = H H̄ = A² + B². ∎

## 2. The equation y₁² + y₂² = f(x)

**Theorem 2.** Let f ∈ Z[x₁, x₂] (or f ∈ R{x} with computable coefficients for the "iff" part) and k ∈ {0, 1, …, ∞, ω}.
The equation y₁² + y₂² = f(x) is C^k-solvable at 0 iff f ≥ 0 on a neighbourhood of 0. For polynomial f this is the
first-order sentence ∃ε > 0 ∀x (|x|² < ε² → f(x) ≥ 0) over the reals, decidable by Tarski–Seidenberg. The answer does
not depend on k.

*Proof.* If g₁² + g₂² = f with g continuous then f ≥ 0. Conversely Theorem 1 gives analytic, hence C^k, A, B. ∎

**Corollary 2.1 (sums of n ≥ 2 squares).** y₁² + … + y_n² = f is C^k-solvable iff f ≥ 0 near 0, for every n ≥ 2 and k.
(n = 1 is the rigid equation y² = f, covered by the triangular theorem of the background package.)

**Corollary 2.2 (quadratic equations with non-degenerate leading form).** Let
P(x, y) = Σ_{i,j} a_{ij}(x) y_i y_j + b₁(x) y₁ + b₂(x) y₂ − c(x), polynomial coefficients, with the binary quadratic
form Q₀(y) = Σ a_{ij}(0) y_i y_j non-degenerate.
- If Q₀ is indefinite, P = 0 is C^ω-solvable (so C^k-solvable for all k).
- If Q₀ is definite, say positive definite, P = 0 is C^k-solvable iff the germ
  F(x) := c(x) + ¼ b(x)ᵀ M(x)⁻¹ b(x)  (M = symmetric matrix of the a_{ij}) is ≥ 0 near 0;
  this is first-order in the coefficients, hence decidable, and again independent of k.

*Proof.* Near 0, M(x) is invertible with analytic inverse. Completing the square, with z = y + ½M⁻¹b:
P = zᵀMz − F. Definite case: M(x) = L(x)ᵀL(x) by Cholesky, with L analytic (the Cholesky entries are rational
functions of the entries of M and square roots of leading minors, which are positive near 0). Put w = Lz; the map
y ↔ w is an analytic affine change depending analytically on x, preserving C^k-ness in both directions. The equation
becomes w₁² + w₂² = F, and F is analytic: apply Theorem 1 (if F ≥ 0) or the obvious necessity. Indefinite case: the
function φ(x, z) = zᵀM(x)z − F(x) has, at x = 0, a real zero z₀ with ∂_zφ(0, z₀) = 2M(0)z₀ ≠ 0 (if F(0) ≠ 0 any z₀ with
Q₀(z₀) = F(0) works, such z₀ exists since an indefinite form takes all real values, and z₀ ≠ 0; if F(0) = 0 take z₀ ≠ 0 on
an isotropic line). The analytic implicit function theorem gives an analytic solution z(x). ∎

## 3. Binary forms: what is decided and where C^0 and C^1 split

Let N ∈ Z[y₁, y₂] be a binary form of degree d ≥ 1 and consider N(y) = f(x), f ∈ Z[x₁, x₂].

**Proposition 3.1.**
(a) If f(0) ≠ 0: C^k-solvable (any k, including ω) iff f(0) ∈ N(R²). Decidable.
(b) If f(0) = 0 and N has a simple real linear factor: C^ω-solvable.
(c) If N is definite of degree 2m (sign chosen positive) and f(0) = 0: C^0-solvable iff f ≥ 0 near 0.

*Proof.* (a) Necessity: N(g(0)) = f(0). Sufficiency: pick y₀ with N(y₀) = f(0) ≠ 0; Euler's identity
y₀·∇N(y₀) = d·N(y₀) ≠ 0 gives w := ∇N(y₀) ≠ 0. The one-variable function t ↦ N(y₀ + t w) has derivative |w|² ≠ 0 at
t = 0, so by the analytic inverse function theorem there is an analytic t(v) near v = f(0) with N(y₀ + t(v)w) = v; put
g(x) = y₀ + t(f(x))w. (b) Write N = ℓ·M with ℓ real linear and ℓ ∤ M; take y₀ ≠ 0 with ℓ(y₀) = 0; then M(y₀) ≠ 0 and
∇N(y₀) = M(y₀)∇ℓ ≠ 0; argue as in (a) with value 0. (c) If f ≥ 0, fix v with N(v) = 1 and put g = f^{1/2m} v, continuous.
Necessity is clear. ∎

**Proposition 3.2 (C^1 jet obstruction for definite forms).** Let N be positive definite of degree 2m, f ∈ R[x] with
f(0) = 0, and k ≥ 1. If N(g) = f with g of class C^1, then all homogeneous parts of f of degree < 2m vanish and the
degree-2m part satisfies f_{2m} = N ∘ A for the linear map A = Dg(0). This necessary condition is first-order in the
coefficients (∃A), hence decidable.

*Proof.* N(g(0)) = 0 forces g(0) = 0 (definite). So g(x) = Ax + r(x), |r(x)| = o(|x|). As N is homogeneous of degree 2m,
|N(Ax + r) − N(Ax)| ≤ C(|x| + |r|)^{2m−1}|r| = o(|x|^{2m}). Hence f(x) = N(Ax) + o(|x|^{2m}); comparing homogeneous parts of
the polynomial f gives the claim. ∎

**Proposition 3.3 (C^0 ≠ C^1).** The equation y₁⁴ + y₂⁴ = (x₁² + x₂²)² is C^0-solvable (g = (x₁² + x₂²)^{1/2}·(1, 0)) but
not C^1-solvable.

*Proof.* By Proposition 3.2 a C^1 solution needs real linear forms a·x, b·x with (a·x)⁴ + (b·x)⁴ = (x₁² + x₂²)². If a, b
are proportional, the left side vanishes on a line, the right side does not. Otherwise u = a·x, v = b·x are coordinates
and x₁² + x₂² = q(u, v) = αu² + 2βuv + γv², a positive definite form, with q² = u⁴ + v⁴. Comparing coefficients:
u⁴: α² = 1; u³v: 4αβ = 0, so β = 0; then u²v²: 2αγ = 0, contradicting α, γ ≠ 0. ∎

So for one equation in two unknowns with positive-dimensional fibres, the answer can depend on k; Theorem 2 shows that
the sum-of-two-squares equation is not such an example.

## 4. What remains

- Definite N of degree 2m ≥ 4, k ≥ 1. If f_{2m} = N∘A with A invertible and k = ∞ or ω, a solution g is a local
  diffeomorphism with f = N∘g, i.e. f is right-equivalent to N; since f then has an isolated critical point it is
  finitely determined, and right-equivalence reduces to an orbit question for an algebraic group acting on a jet space,
  which is first-order. We have not written out the case A singular (f_{2m} = N(v)·ℓ(x)^{2m} or f_{2m} = 0), nor finite k.
- N with repeated real linear factors (e.g. N = y₁²(y₁² + y₂²)).
- Quadratic P with Q₀ degenerate, e.g. y₁² + x₁²y₂² = f(x) or x₁y₁² + y₂² = f(x).
