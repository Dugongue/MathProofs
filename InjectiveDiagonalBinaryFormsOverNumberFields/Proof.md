# Proofs: injective diagonal binary forms over number fields

Announced inputs (L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz; full
proofs not yet public): `FourTermEquation.lean` (statement `OffLines`), and for comparison `FueterPolyaConjecture.lean`
(parts `RatInjective`, `NoRatPairing`) and `FueterPolyaExplicit.lean`.

## 0. Exact readings

`OffLines`: for every number field F, every N ≥ 7 with N ≠ 8, every c ∈ (F^×)⁴ and x ∈ F⁴ with Σ cᵢxᵢ^N = 0 and
cᵢxᵢ^N + cⱼxⱼ^N ≠ 0 for all i ≠ j,

    N·h(x) ≤ h(c⁻¹) + A₁·Σ_{v : some cᵢ is not a v-unit} log Nv + A₂([F:Q])·(1 + log|D_F|),

with A₁ = ack(13, 28), A₂(d) = ack(13, d + 29), h the Lean log height of a 4-tuple and c⁻¹ the tuple of inverses.
For F = Q and a primitive integer vector x, h(x) = log max|xᵢ| (with either the affine or the projective convention),
and h(c⁻¹) is computed the same way on a primitive integer multiple of c⁻¹.

`RatInjective(M)`: x^n + 3y^n is injective on Q² for every odd n > M; announced with M = 24 + 2·termsConst, termsConst
an explicit sum of two values of the announced subspace-theorem constant. `FueterPolyaExplicit`: the same for every odd
n ≥ T, T = (x ↦ 2^x)^[6](421). `NoRatPairing`: no f ∈ Q[x, y] is a bijection Q² → Q.

Notation: μ(F) the roots of unity of F, w_F = |μ(F)| (even), μ₀(F) = μ(F) ∪ {0}, and

    E_F := { (η₂ − η₁)/(η₃ − η₄) : ηᵢ ∈ μ₀(F), η₃ ≠ η₄ } \ {0}   (a finite subset of F^×).

E_Q = {±1, ±2, ±1/2}.

δ_F denotes the least positive value of h on points of P³(F) not proportional to a vector in μ₀(F)⁴; it is bounded
below explicitly: a point x with h(x) small has every ratio xᵢ/xⱼ (xⱼ ≠ 0) of height ≤ h(x) (heights do not increase
under coordinate projection), and a nonzero α ∈ F that is not a root of unity has absolute height
h(α) ≥ 2/(d(log 3d)³) for d = [F:Q] ≥ 2 (Voutier), with the obvious rescaling if the Lean height is the relative one;
δ_Q = log 2.

## 1. Unconditional facts

**Lemma 1 (necessary conditions).** Let c ∈ F^× and n ≥ 1.
(a) If gcd(n, w_F) > 1, then x^n + c·y^n is not injective on F²: for a prime p | gcd(n, w_F), (ζ_p, 0) and (1, 0)
have the same value.
(b) If c ∈ E_F, say c = (η₂ − η₁)/(η₃ − η₄), then for every n ≡ 1 (mod w_F) the points (η₁, η₃) ≠ (η₂, η₄) have the
same value η₁ + cη₃ = η₂ + cη₄ (since η^n = η on μ₀(F)).
(c) Over Q: x^n + 2y^n takes the value 1 at (1, 0) and at (−1, 1) for every odd n; x^n − 2y^n takes the value 1 at
(1, 0) and (−1, −1); c = ±1/2 reduce to c = ±2 by swapping the variables and scaling; c = ±1 give the symmetric
collisions (x, y) ↔ (y, x) and (x, x) ↦ 0. So among c ∈ Q^× exactly the set E_Q = {±1, ±2, ±1/2} is excluded for
every odd n by elementary collisions.

In particular Zagier's choice of the coefficient 3 is forced to be outside {±1, ±2, ±1/2}; 3 is the smallest positive
integer that is not excluded.

**Lemma 2 (3 is never exceptional).** For every number field F, every rational c with |c| > 2 lies outside E_F. In
particular 3 ∉ E_F for all F.

*Proof.* If c(η₃ − η₄) = η₂ − η₁ with ηᵢ ∈ μ₀(F) and η₃ ≠ η₄, then η₃ − η₄ is a nonzero algebraic integer all of
whose conjugates have absolute value ≤ 2/|c| < 1 (the conjugates of η₂ − η₁ have absolute value ≤ 2, and c is
rational, hence fixed). Its norm is then a nonzero rational integer of absolute value < 1, impossible. ∎

**Lemma 3 (no fixed form works over all fields).** If f ∈ Q[x, y] has total degree e ≥ 1, there is a number field
F with [F : Q] ≤ e on which f is not injective.

*Proof.* If f does not involve y, f(0, 0) = f(0, 1). Otherwise pick (x₀, y₀) ∈ Q² and x₁ ∈ Q \ {x₀} such that
g(y) := f(x₁, y) − f(x₀, y₀) is a nonconstant polynomial (all but finitely many x₁ work). A root y₁ of g lies in a field
F of degree ≤ e, and (x₁, y₁) ≠ (x₀, y₀) have equal values. ∎

So any injectivity statement must let the degree of the form grow with the field, as Theorem 4 does.

## 2. The main theorem (conditional on `OffLines`)

**Theorem 4.** Let F be a number field and c ∈ F^× \ E_F. Put

    B(c, F) := h((1, −1, c⁻¹, −c⁻¹)) + A₁·Σ_{v | c not a v-unit} log Nv + A₂([F:Q])·(1 + log|D_F|),

    n₀(c, F) := max( 7, B(c, F)/δ_F, h(c)/δ_F ) + 1.

Then x^n + c·y^n is injective on F² for every n ≥ n₀(c, F) with gcd(n, w_F) = 1. Combined with Lemma 1: for n large,
x^n + c·y^n is injective on F² iff gcd(n, w_F) = 1 and c ∉ E_F (the "if" for all large such n, the "only if" for n
in a residue class, namely n ≡ 1 mod w_F, when c ∈ E_F).

*Proof.* Suppose x^n + c y^n = u^n + c v^n with (x, y) ≠ (u, v), n ≥ n₀, gcd(n, w_F) = 1 (so n is odd, n ≥ 7,
n ≠ 8). Put X = (x, u, y, v) and C = (1, −1, c, −c), so Σ CᵢXᵢ^n = 0.

Two facts: (i) α^n = β^n with α, β ∈ F
implies α = β, because α/β is then a root of unity of order dividing n and gcd(n, w_F) = 1; (ii) neither c nor −c is
an n-th power in F: if ±c = r^n then either r ∈ μ(F), so ±c ∈ μ(F) ⊂ E_F (for ζ ∈ μ(F): ζ = (ζ − 0)/(1 − 0) and
−ζ = (0 − ζ)/(1 − 0) are in E_F), excluded; or h(c) = n·h(r) ≥ n·δ_F, contradicting n > h(c)/δ_F.

Vanishing pairs. x^n − u^n = 0 gives x = u by (i), then y^n = v^n and y = v: trivial. Likewise for the pair
c(y^n − v^n) = 0. x^n + c y^n = 0 with y ≠ 0 makes −c an n-th power, excluded by (ii); so x = y = 0, then
u^n + c v^n = 0 forces u = v = 0: trivial. The pairs x^n − c v^n, −u^n + c y^n, −u^n − c v^n are handled the same way.
Hence a nontrivial solution has no vanishing two-term subsum, all Cᵢ ≠ 0, and `OffLines` gives n·h(X) ≤ B(c, F). As
n > B(c, F)/δ_F, h(X) < δ_F, so X = λ·(ξ₁, ξ₂, ξ₃, ξ₄) with ξᵢ ∈ μ₀(F). Dividing by λ^n and writing ηᵢ = ξᵢ^n ∈ μ₀(F):
η₁ − η₂ + c(η₃ − η₄) = 0. If η₃ ≠ η₄ then c = (η₂ − η₁)/(η₃ − η₄) ∈ E_F, excluded. So η₃ = η₄ and η₁ = η₂, whence by
(i) ξ₃ = ξ₄, ξ₁ = ξ₂, i.e. (x, y) = (u, v): contradiction. ∎

**Corollary 5 (over Q, explicit).** For c = a/b ∈ Q (gcd(a, b) = 1) outside {0, ±1, ±2, ±1/2}, x^n + c·y^n is
injective on Q² for every odd n > (log max(|a|, |b|) + ack(13, 28)·log rad(ab) + ack(13, 30))/log 2. For
c ∈ {±1, ±2, ±1/2} it is injective for no odd n, and for even n never.

*Proof.* Theorem 4 with F = Q: h((1, −1, b/a, −b/a)) = log max(|a|, |b|) (primitive vector (a, −a, b, −b)), the bad
places are the primes dividing ab, D_Q = 1, A₂(1) = ack(13, 30), δ_Q = log 2, and h(c) = log max(|a|, |b|) is
dominated. Even n: (x, y) and (−x, y). ∎

**Corollary 6 (one polynomial for each field; injections F^k → F).** For every number field F, x^n + 3y^n is
injective on F² for every n ≥ n₀(3, F) coprime to w_F (Lemma 2 and Theorem 4). Hence for every F and k ≥ 2 the
polynomial Φ_k defined by Φ₂ = x₁^n + 3x₂^n, Φ_{j+1} = Φ₂(Φ_j, x_{j+1}) is an injection F^k → F of degree n^(k−1).

This answers, conditionally on `OffLines` alone and with an explicit form, the number-field version of the question
of H. Friedman and the polynomial of D. Zagier: Poonen showed that Bombieri–Lang for surfaces implies the existence of
some injective f ∈ F[x, y] for every number field F (non-constructively); and it was known that a four-term
generalized abc conjecture implies that x^n + 3y^n is injective on Q² for large odd n.

## 3. Comparison with the announced Fueter–Pólya statements

- `RatInjective` and `FueterPolyaExplicit` (c = 3, F = Q) are special cases of Corollary 5, with thresholds
  24 + 2·termsConst and T = (2^x)^[6](421) respectively, versus ack(13, 30)/log 2 here. Since ack(13, ·) dominates
  every iterated exponential, Corollary 5 is much weaker than the explicit threshold T but covers every coefficient and every number
  field. Consistent, and the announced c = 3 statements are redundant in qualitative form given `FourTermEquation`.
- `NoRatPairing` (no polynomial bijection Q² → Q) is not touched by the four-term bound: injectivity is a statement
  about one diagonal surface, surjectivity is not. Over number fields F ≠ Q the bijection question remains OPEN, as does
  the existence of a polynomial bijection Q^k → Q for k ≥ 3 (composition of injections gives injections, never
  surjections).
- Lemma 3 is consistent with the field dependence of n₀(3, F) through log|D_F|: in degree e ≥ n there are fields where
  the degree-n form x^n + 3y^n fails to be injective, and indeed n₀(3, F) ≥ A₂([F:Q]) far exceeds [F:Q].

## 4. Self-check

- The vanishing-pair hypothesis of `OffLines` is verified for every nontrivial collision (Section 2), so the statement
  applies; all four coefficients are nonzero.
- Exponent conditions: n ≥ 7 is imposed; n ≠ 8 is automatic since gcd(n, w_F) = 1 forces n odd.
- The endgame uses only that the height is zero exactly on vectors proportional to μ₀(F)⁴ and an effective positive
  gap δ_F (Voutier).
- Weakest step: the normalisation of the Lean height for F ≠ Q (absolute versus relative) changes δ_F and B(c, F) by
  the factor [F:Q] but not the conclusions; over Q there is no ambiguity.
