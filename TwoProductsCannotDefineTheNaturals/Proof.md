# Two product constraints cannot cut out N: the dependent-factor case, and τ_+ = 3

Informal written proof. Not independently audited. Date 2026-12-07. No computation is used.

## 0. Setting and statement

An H-system has integer unknowns y, linear equations over Z, and product constraints l·l′ = l″ with affine forms
over Q. τ_+ is the least number of product constraints in an H-system whose projection to one unknown is exactly
N = {0, 1, 2, …}. Known: 2 ≤ τ_+ ≤ 3 (MultiplicativeComplexityThresholds; the upper bound is u = a² + b² + c² + c).
With two products the instance has an exact rank e ∈ {0, 1, 2} of genuine equations on the two product values;
e = 0 is excluded by Proposition B of ProductThresholdSignSavings [PB], e = 2 by CubicFormsNeedFourProducts §4, and
e = 1 with four linearly independent factors by TwoProductPositivityGenericCase [GC]. In normal form [GC, §0] the
remaining case is

 S = { L(y) + γ₁ p₁(y) + γ₂ p₂(y) : y ∈ Λ, α p₁(y) + β p₂(y) = ψ(y) }, p_i = l_i l_i′,

with Λ ⊂ Q^m a lattice coset, L, ψ, l_i, l_i′ affine over Q, and the linear parts of l₁, l₁′, l₂, l₂′ spanning a space
of dimension r ≤ 3. A set S ⊂ Z has **(★)** if it contains a negative integer or has natural density 0; (★) survives
finite unions and N fails it.

**Theorem.** If r ≤ 3 then S has (★).

**Corollary.** τ_+ = 3: no H-system with two product constraints has projection N, and three suffice.

*Proof of the Corollary.* e = 0, e = 2 and e = 1 with r = 4 are the cited results; e = 1 with r ≤ 3 is the Theorem;
u = a² + b² + c² + c (Gauss–Legendre) uses three products. □

## 1. Tools

Throughout, "coset" means lattice coset; a rational affine bijection maps cosets to cosets, and restricting a coset to
a rational affine subspace gives a coset (or ∅). Coefficients are rational; all bounds allow fixed denominators.

**Lemma 1 (quadratic images).** If P is a quadratic polynomial on a coset in Q^n whose quadratic part has positive
index ≤ 2 (e.g. n ≤ 2), then P(coset) has (★). *Proof:* the proof of [PB] uses only the positive index. □

**Lemma 2 (one variable).** If f ∈ Q[t] and T is a two-sided arithmetic progression, f(T) ∩ Z has (★): odd degree
or negative leading coefficient gives negatives, degree 1 included; even degree ≥ 2 with positive leading coefficient
gives O(X^{1/2}) values up to X; constants give one value.

**Lemma 3 (cubics).** If P is a polynomial of degree 3 on a coset in Q², P takes negative values. *Proof:* the cubic
part is a nonzero binary cubic form, nonzero at some rational direction d; along y₀ + td (t in a progression) P is a
cubic in t. □

**Lemma 4 (families).** Let Z = {sk = b v² + c} ⊂ Q³ (b ≠ 0) and Λ a coset. If Λ ∩ Z contains a point with
s = s₀ ≠ 0, it contains (s₀, v, (bv² + c)/s₀) for all v in a two-sided progression; likewise for k = k₀ ≠ 0.
*Proof:* Λ ⊇ x₀ + MZ³ for some integer M; replacing v by v + T with T a multiple of M·s₀·(denominators of b) changes k by
b(2vT + T²)/s₀ ∈ MZ. □

**Lemma O (orbit directions).** Let Q = sk − bv², Z = {Q = c}, Λ a coset and x₀ ∈ Λ ∩ Z, x₀ ≠ 0. Let Γ be the group
of g ∈ SO(Q)(Q) with gΛ = Λ. For every isotropic direction ω on the nappe(s) of the asymptotic cone attached to the
component of x₀ (both nappes if Z is a one-sheeted hyperboloid; the nappe of x₀'s sheet if two-sheeted; the nappe of
x₀ if c = 0), there are points of Γx₀ ⊂ Λ ∩ Z of norm → ∞ whose directions converge to ω.

*Proof.* Γ contains a congruence subgroup of SO(Q)(Z), so it is a lattice in SO(Q)(R) ≅ PGL₂(R) (Borel–Harish-Chandra;
Q is isotropic, so the lattice is non-uniform), a Fuchsian group of the first kind; its limit set is the whole
boundary circle = projectivised light cone. Pairs (attracting, repelling) of fixed points of its hyperbolic elements
are dense in the product of the boundary with itself. A hyperbolic γ has eigenvalues e^λ, 1, e^{−λ} with isotropic
eigenvectors ω_a, ω_r, and γ^n x₀ e^{−nλ} → (B(x₀, ω_r)/B(ω_a, ω_r))·ω_a. If x₀ is spacelike (one sheet), B(x₀, ·)
changes sign on each nappe, so choosing ω_r on the appropriate side gives limit ±ω_a for either sign, with a dense
set of ω_a. If x₀ is timelike or isotropic, B(x₀, ·) has constant sign on each nappe and one nappe is reached. Norms
tend to ∞ because Γx₀ ⊂ Λ is discrete. (For isotropic x₀, the same follows from density of the orbit of a cusp.) □

**Lemma S (sieve).** Let 𝒫 be a set of primes of positive Dirichlet density and, for p ∈ 𝒫, let S avoid a set of
residue classes mod p^{a} of proportion ≥ c₀/p (c₀ > 0 fixed). Then S has density 0. *Proof:* by CRT the upper
density is at most ∏_{p ∈ 𝒫₀}(1 − c₀/p) for every finite 𝒫₀ ⊂ 𝒫, and Σ_{p∈𝒫} 1/p = ∞. □

## 2. Splitting off free directions; r ≤ 2

The splitting of [GC, §1] (Cases 1–4) never uses r = 4: Cases 1 and 3 give negatives, Case 2 gives a quadratic
polynomial on a coset with quadratic part in the span of p₁, p₂, positive index ≤ 2, hence (★) by Lemma 1. So we may
assume that L, ψ and all factors are functions of w ∈ Q^r, w in a coset W, and Z_Q = {w ∈ W : F(w) = 0},
F = αp₁ + βp₂ − ψ. If F ≡ 0 we are in the straight-line case [PB]. If F has zero quadratic part, Z_Q is a coset of
dimension r − 1 ≤ 2 and P is quadratic there: Lemma 1.

**r = 1.** F ≢ 0 has at most two zeros: finitely many values.

**r = 2.** Z_Q is a conic. Ellipse or empty: finite. Pair of lines or double line: finitely many rational lines plus
finitely many points; on each line P is quadratic in a parameter running over a progression (Lemma 2).
Parabola: after a rational affine change, X = κY² + μY + ν; the points of the coset form finitely many families
Y ∈ progression, and P is a polynomial in Y (Lemma 2). Hyperbola with rational asymptotes: XY = m with m ≠ 0 has
finitely many points. Hyperbola with irrational asymptotes: X² − dY² = m; the integral points form finitely many
orbits of a unit group ⟨ε⟩ (preserving the coset), so along an orbit P = Σ_{|j|≤2} c_j ε^{jn}; either P → ±∞
exponentially in some direction of n (O(log X) values up to X, or negatives) or P is bounded on the orbit (finitely
many values). In all cases (★).

## 3. r = 3: a coordinate in which everything is linear

Choose one factor from each product with independent linear parts; call them l₁, l₂ (possible: otherwise all four
factors are proportional and r = 1). Let v₀ ≠ 0 be a rational vector with l₁(v₀) = l₂(v₀) = 0 (linear parts), and
use coordinates (u₁, u₂, t) with l₁ = u₁, l₂ = u₂ (after translating) and t the coordinate along v₀. Then

 F = t·A(u) + B(u), P = t·C(u) + D(u),

with A, C affine and B, D quadratic in u = (u₁, u₂), since each product l_i l_i′ is u_i times an affine function and
t appears only linearly. Put c_i := l_i′(v₀) (linear part); then A = αc₁u₁ + βc₂u₂ − ψ_t, C = γ₁c₁u₁ + γ₂c₂u₂ + L_t.

**(I) A ≡ 0.** Then F = B(u). If B ≡ 0, straight-line case. Otherwise for every u with B(u) = 0 that occurs, t runs
over a two-sided progression and P is affine in t with slope C(u); so C(u) = 0 at all such u, or negatives. If C ≡ 0
on the occurring part of the conic B = 0, P = D(u) on a conic in Q²: as in §2. Otherwise the occurring u lie on
{B = 0} ∩ {C = 0}: finitely many points (P = D(u) takes finitely many values) or a line contained in the conic (P = D
on a line: Lemma 2).

**(II) A constant A₀ ≠ 0.** Then αc₁ = βc₂ = 0 and t = −B(u)/A₀ is determined (a congruence condition on u).
P = −C(u)B(u)/A₀ + D(u). If C is constant, P is quadratic on a coset in Q²: Lemma 1. If C is not constant, then
γ₁c₁ ≠ 0 or γ₂c₂ ≠ 0, which with αc₁ = βc₂ = 0 forces α = 0 (say) and c₁ ≠ 0, c₂ = 0; then P is a polynomial in u
whose cubic part −(C − C(0))·B₂/A₀ is a product of a nonzero linear and a nonzero quadratic form (B₂ ≠ 0, else F is
linear and we are in §2): Lemma 3 gives negatives.

**(III) A non-constant.** Use coordinates s = A(u) and a second affine coordinate v on the u-plane. Divide:
B = g(v) + s·m(s, v) with g ∈ Q[v] of degree ≤ 2 and m affine. Put k := −(t + m(s, v)), an affine coordinate. Then

 F = −(sk − g(v)), P = (polynomial of degree ≤ 2 in s, v, k, with no k² term),

because P = tC + D with C affine in (s, v). So Z_Q = {(s, v, k) ∈ W : sk = g(v)}: the **core**.

## 4. The core

**deg g = 0,** sk = c₀. If c₀ ≠ 0: finitely many (s, k), v free; on each line P is quadratic in v (Lemma 2). If c₀ = 0:
the planes s = 0 and k = 0; on each P is quadratic on a coset in Q² (Lemma 1).

**deg g = 1,** sk = g₁v + g₀: v = (sk − g₀)/g₁ is determined, (s, k) runs over a coset in Q² (congruence condition),
and P becomes a polynomial of degree ≤ 4 in (s, k). Write P = π sk + μ_v vk + L_k k + H(s, v) with H quadratic; the
monomials of degree ≥ 3 after substitution are (H_vv/g₁²)s²k², (μ_v/g₁)sk² and (H_sv/g₁)s²k. Lines k = k₀ and s = s₀ (two-sided progressions in the other variable) give quadratics with leading
coefficients φ(k₀) = H_ss + H_sv k₀/g₁ + H_vv k₀²/g₁² and ψ(s₀) = μ_v s₀/g₁ + H_vv s₀²/g₁² (Lemma 2). If H_vv < 0, φ < 0
for large k₀: negatives. If H_vv > 0: for |s|, |k| ≥ R the term (H_vv/g₁²)s²k² dominates all others, so P ≤ X forces
|sk| ≤ C√X, giving O(√X log X) points; the finitely many lines |s| < R or |k| < R contribute by Lemma 2. If H_vv = 0:
φ(k₀) ≥ 0 for all k₀ in a two-sided progression forces H_sv = 0, ψ(s₀) ≥ 0 forces μ_v = 0, and then P is quadratic in
(s, k): Lemma 1. (★) in all cases.

**deg g = 2.** Completing the square in v and translating: **sk = b v² + c, b ≠ 0.** Using the constraint we may
replace every occurrence of sk in P by bv² + c, so

 P = μ_v vk + L_k k + H(s, v), H = H_ss s² + H_sv sv + H_vv v² + H_s s + H_v v + H₀. (P)

We say the core is **split** if −bc ∈ Q^{×2} (this includes c = 0); exactly then Z contains rational lines.

Points with s = 0 (resp. k = 0) satisfy bv² + c = 0: at most two values of v, i.e. at most two lines; on a line P is
affine or quadratic in the free coordinate (Lemma 2). If all points are on such lines we are done, so assume points
with s ≠ 0 and with k ≠ 0 exist (Lemma 4 then supplies families).

### 4.1 Linear output (μ_v = 0, H quadratic part 0)

Write P = ℓ(x) + ℓ₀, x = (s, v, k).

*Split.* −c/b = e² (e ∈ Q). Z: sk = b(v − e)(v + e). Through a point with s ≠ 0 the line {s = λb(v − e), k = (v + e)/λ}
(λ := s/(b(v − e)), or the analogous line of the other ruling if v = e) lies in Z and meets Λ in a two-sided
progression; ℓ is affine on it with slope ℓ_s λb + ℓ_v + ℓ_k/λ. If the points realise infinitely many λ, this
vanishes for at most two λ unless ℓ = 0; so P is constant or takes negatives. If finitely many λ occur, the points lie
on finitely many lines, on each P is constant or two-sided. c = 0 (cone) is the same with e = 0. (★).

*Non-split.* Then c ≠ 0 and Z is a hyperboloid. If ℓ < 0 at some direction of a nappe reached in Lemma O, P → −∞
on orbit points: negatives. Otherwise:
- one sheet: both nappes are reached and ℓ(−ω) = −ℓ(ω), so ℓ = 0 on the cone, hence ℓ = 0 and P is constant;
- two sheets, ℓ > 0 on the reached nappe minus 0: the plane sections ℓ = n are ellipses (**sieve, below**);
- two sheets, ℓ ≥ 0 with a zero on the nappe: ker ℓ is tangent to the cone, i.e. Q*(ℓ) = 0 for the dual form, and
 ω := A⁻¹ℓ is a rational isotropic vector (A the matrix of Q) (**parabolic sections, below**).

*Ellipse sections.* Let Q₀ = Q|ker ℓ and ω = A⁻¹ℓ, so ℓ(ω) = Q*(ℓ) ≠ 0. Every x decomposes as x = y + (ℓ(x)/Q*(ℓ))ω
with y ∈ ker ℓ, and Q(x) = Q₀(y) + ℓ(x)²/Q*(ℓ). On Z with ℓ(x) = n′ := n − ℓ₀:

 Q₀(y) = g(n′) := c − n′²/Q*(ℓ).

Q₀ is positive or negative definite, so −det Q₀ < 0 is not a square; det Q₀ = det Q · Q*(ℓ) up to rational squares, and
det Q = b/4. Hence (−det Q₀)·(c Q*(ℓ)) ≡ −bc (mod squares), which is not a square: the quadratic characters of
Q(√(−det Q₀)) and Q(√(cQ*(ℓ))) are distinct, the first nontrivial. By Dirichlet's theorem the primes p with
(−det Q₀ / p) = −1 and (cQ*(ℓ) / p) = +1 have Dirichlet density 1/4 (or 1/2 if cQ*(ℓ) is a square). Discard the
finitely many p dividing numerators or denominators of the data or the modulus of Λ. For the rest, y is p-integral
and Q₀ is p-unimodular and anisotropic mod p, so p | Q₀(y) implies p | y and p² | Q₀(y). The congruence n′² ≡ cQ*(ℓ)
has two simple roots mod p; above each, p − 1 of the p classes mod p² have v_p(g(n′)) = 1. So S avoids
2(p − 1) classes mod p², and Lemma S gives density 0.

*Parabolic sections.* ω is a rational isotropic vector; by Witt's theorem a rational isometry of Q takes ω to the
k-axis, after which ℓ is a multiple of s (it is proportional to B(·, ω)). In the new coordinates (a new coset Λ′, and
the same equation shape s̃k̃ = b′ṽ² + c with −b′c ≡ −bc mod squares since the determinant is preserved up to squares),
P = λ s̃ + ℓ₀. For p outside a finite set and p | s̃ we get b′ṽ² + c ≡ 0 mod p with ṽ p-integral, so (−b′c / p) = 1.
For the density-1/2 set of p with (−b′c / p) = −1, s̃ is not divisible by p, i.e. n avoids one class mod p. Lemma S:
density 0. (s̃ = 0 is impossible in the non-split case.)

### 4.2 Quadratic output

**Step 1: μ_v ≠ 0.** Take a family s = s₀ ≠ 0 (Lemma 4): P(v) = μ_v v(bv² + c)/s₀ + (quadratic in v), a cubic:
negatives.

**Step 2: μ_v = 0,** P = L_k k + H(s, v). Let Q_H(s, v) = H_ss s² + H_sv sv + H_vv v², the quadratic part of P.
The asymptotic cone {sk = bv²} is parametrised (away from the k-axis) by directions ω_σ = (σ, 1, b/σ)·v, and every
σ ≠ 0 occurs on each nappe (for the appropriate sign of v); Q_H(ω_σ) = v²Q_H(σ, 1).

**Step 3: Q_H not positive semidefinite.** The set {σ : Q_H(σ, 1) < 0} is open and non-empty (if Q_H(1, 0) = H_ss < 0
it contains all large σ). By Lemma O there are points x of norm → ∞ with direction → ω_σ; along them P(x) =
|x|²(Q_H(ω_σ/|ω_σ|) + o(1)), because L_k k and the linear terms are O(|x|). Negatives.

**Step 4: Q_H = H_vv v², H_vv ≥ 0** (positive semidefinite with H_ss = 0 forces H_sv = 0). Replace v² by
(sk − c)/b: P = λ sk + ℓ_s s + ℓ_k k + ℓ_v v + C with λ = H_vv/b. If λ = 0 this is §4.1. If λ ≠ 0, complete:
P = λ s′k′ + ℓ_v v + C′ with s′ = s + a, k′ = k + a′. For |s| ≥ 2|a| + 1 and |k| ≥ 2|a′| + 1, s′k′ has the sign of
sk = bv² + c and |s′k′| ≥ |sk|/4.
- Points with |s| or |k| below these bounds lie on finitely many families s = s₀ or k = k₀, on which P is quadratic
 or affine in v: Lemma 2.
- If infinitely many points have both |s|, |k| large, then |v| → ∞ along them (sk = bv² + c). If λb < 0, P ≤
 −|λ||bv² + c|/4 + |ℓ_v||v| + |C′| → −∞: negatives. If λb > 0, P ≤ X forces |bv² + c| ≤ C(X + |v|), so |v| ≤ C√X, and
 then |s|, |k| ≤ CX. After clearing denominators s divides an integer of size O(X) determined by v, so the number of
 such points is ≤ Σ_{|v| ≤ C√X} 2d(|b′v² + c′|) = O(X^{1/2 + o(1)}) (divisor bound; b′v² + c′ ≠ 0 off the lines
 already treated). Density 0.

**Step 5a: Q_H positive definite.** For |s| ≥ R, |L_k k| = |L_k||bv² + c|/|s| ≤ (δ/2)v² + C when R is large
(δ the minimum of Q_H on the unit circle), so P ≥ (δ/2)(s² + v²) − C(|s| + |v| + 1), and P ≤ X forces |s|, |v| ≤ C√X:
O(X^{1/2+o(1)}) points by the divisor bound. The finitely many families |s| < R: Lemma 2. Density 0.

**Step 5b: Q_H = H_ss s², H_ss > 0.** Family s = s₀: P(v) = (L_k b/s₀)v² + H_v v + const (Lemma 2), so for no negatives:
either L_k = 0, then H_v = 0 and P is a quadratic in s alone (O(√X) values); or every occurring s₀ has L_k b/s₀ > 0.
In the latter case H_ss s² ≥ 0 and (L_k b/s)v² ≥ 0 at all points, and P ≤ X forces |s| ≤ C√X and |v| ≤ C(|s| + √(|s|X)),
i.e. |v| ≤ CX^{3/4}. For each s, v lies in at most ρ(s) = X^{o(1)} classes mod |s| (roots of b′v² + c′ ≡ 0), so the
number of points is ≤ Σ_{|s| ≤ C√X} X^{o(1)}(CX^{3/4}/|s| + 1) = O(X^{3/4+o(1)}). Density 0.

**Step 5c: Q_H = H_ss(s + τv)², H_ss > 0, τ ∈ Q^×.** Change coordinates to (s, ε, d) with

 ε = s + τv, d = τk + bv + bε/τ.

This is an invertible rational affine change, and on Z one checks directly

 s·d = τsk + bsv + b(s + τv)s/τ = τ(bv² + c) + 2bsv + bs²/τ = (b/τ)ε² + τc.

So in the new coordinates Z is again a core sd = b̃ε² + c̃ (b̃ = b/τ, c̃ = τc), and P = H_ss ε² + (affine): its
quadratic part is H_ss ε² = (H_ss/b̃)(sd − c̃) on Z. This is Step 4 (with (s, ε, d) in place of (s, v, k)). (★).

Steps 1–5 exhaust (P): if Q_H is positive semidefinite, either H_ss = 0 (Step 4) or H_ss > 0 and Q_H has rank 2
(5a) or rank 1 (5b if τ = 0, 5c otherwise). This proves the Theorem. □

## 5. Remarks

1. The three shapes named as candidates (a² − db² = ψ, a² + βbb′ = ψ, a² ± b² = ψ, each with one product in the
 output) are all covered: they have r ≤ 3.
2. Where density 0 fails to be visible by counting (linear outputs on two-sheeted hyperboloids, about cX points of
 output ≤ X), the obstruction is arithmetic: the output n must make a binary quadratic polynomial in n
 representable by a definite binary form, and a positive proportion of primes forbids exact divisibility.
 Positivity forces the two-sheeted case, and two sheets force −bc to be a non-square, which is exactly what makes
 the sieve work.
3. Adding the linear equation u = a + m u′ (m ≥ 1) shows that no two-product H-system projects onto a + mN either,
 and since (★) excludes every subset of N of positive density, none projects onto N minus a finite set.

## 6. What it rests on

- [PB] Proposition B (straight-line two products, via Bernays–Landau), [GC] §0–§1, CubicFormsNeedFourProducts §4.
- Borel–Harish-Chandra (arithmetic subgroups are lattices); density of fixed-point pairs of hyperbolic elements in a
 Fuchsian group of the first kind; Witt's theorem; Dirichlet's theorem for two quadratic characters; the divisor
 bound d(n) = n^{o(1)}; Dirichlet/Pell unit structure for binary forms. All QUOTED, all classical.

Weakest step: Lemma O, which is used for negativity in §4.1 (non-split, one sheet or spacelike output) and in Step 3;
it is a standard consequence of Γ being a lattice but is written here only in outline.
