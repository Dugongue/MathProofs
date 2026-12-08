# Proofs: two-unknown Pell-exponential equations over Z

Status: written proof, not independently audited. "Using `AllDegrees.Siegel`" means using the effective Siegel theorem
announced by L. Alpöge and a collaborator in December 2026 (EffectiveMordellSharp.lean; full proof not yet public).

## 0. Setting and the exact Lean input

**Polynomial Pell family.** D ∈ Z[t] is not a square in Q[t]. A, B ∈ Z[t] satisfy A² − D·B² = 1 and B ≠ 0. Write
ε = A + B√D, and define X_n, Y_n ∈ Z[t] for n ∈ Z by X_n + Y_n√D = ε^n. Then X_{−n} = X_n and Y_{−n} = −Y_n.

Elementary consequences.
(i) A is non-constant: if A were constant then DB² = A² − 1 would be a constant, and B ≠ 0 with D non-constant is
impossible. D constant is excluded too: A² − DB² = 1 with A, B ∈ Z[t], D ∈ Z not a square, forces A and B constant.
(ii) deg D = 2(deg A − deg B) is even and positive, and the leading coefficient of D is a rational square, because the
leading terms of A² and DB² must cancel.

**Rational base.** The variant E ∈ Z[t] non-constant, with the exponential E(t)^n for n ≥ 0, is treated in §4.

**Problem PE(ε).** Given P ∈ Z[T, N, X, Y], decide whether there is (t, n) ∈ Z² with P(t, n, X_n(t), Y_n(t)) = 0.

**Lean input used.** `Arithmetic.IntegralPoints.AllDegrees.Siegel` (EffectiveMordellSharp.lean) reads as follows.
Let G ∈ K[x, y] have total degree ≤ δ and coefficient heights ≤ H. Suppose G is absolutely irreducible, and its curve
has geometric genus g and n places at which x or y has a pole (`Type' G g n`), with 2 < 2g + n. Then every point
P ∈ K² with G(P) = 0, integral outside S, satisfies

  h(P_j) ≤ δ^(2^420) · (H + Σ_{v∈S} log N(v)/[K:Q] + log|D_K|/[K:Q] + (1 + log[K:Q])^(2^55)).

We use it only for K = Q and S = ∅, through the decidability of D_2*(Z) (§3).

## 1. The fixed-t cases

**Lemma 1.1.** For each fixed t₀ ∈ Z, the one-variable problem "∃ n ∈ Z: P(t₀, n, X_n(t₀), Y_n(t₀)) = 0" is decidable
unconditionally, and its solution set is computable. It is a finite set, or a finite set together with a union of residue
classes.

*Proof.* Put e = ε(t₀) = A(t₀) + B(t₀)√D(t₀). This is an algebraic integer of degree ≤ 2 with e·e′ = 1.

Case D(t₀) < 0. Then |e| = |e′| = 1, so e is a root of unity (Kronecker). X_n(t₀) and Y_n(t₀) are then periodic in n, and
on each residue class the equation is a polynomial in n.

Case D(t₀) = s² with s ∈ Z. Then e and e′ are integers with product 1, so e = ±1. Again periodic.

Case D(t₀) > 0 not a square. Then e is a real quadratic unit and, replacing it by its conjugate if needed, e > 1. The
dominance argument of §2, with t₀ fixed, bounds n effectively unless all coefficients vanish identically in n. In that
case every n is a solution.

The case D(t₀) = 0 falls under the second case (s = 0). ∎

## 2. The dominance reduction (Theorem 1)

### 2.1 Clearing the exponential

Let a = deg_X P + deg_Y P and b = deg_Y P. Let θ denote a square root of D(t), and E = (A + Bθ)^n. Then

  X_n = (E + E⁻¹)/2,  Y_n = (E − E⁻¹)/(2θ).

This holds for **either** choice of the square root θ, because X_n + θY_n = (A + Bθ)^n is a polynomial identity in θ
modulo θ² = D. Define

  Φ(T, N, θ, E) := 2^a θ^b E^a · P(T, N, (E + E⁻¹)/2, (E − E⁻¹)/(2θ)).

A monomial X^iY^j contributes 2^{a−i−j} θ^{b−j} E^{a−i−j} (E² + 1)^i (E² − 1)^j. So Φ ∈ Z[T, N, θ, E] has degree ≤ 2a
in E. Reducing θ² = D(T) gives

  Φ = Σ_{j=0}^{2a} (u_j(T, N) + v_j(T, N)·θ) E^j,  u_j, v_j ∈ Z[T, N],

all computable from P. When D(t) ≠ 0 we have θ ≠ 0, so P(t, n, X_n(t), Y_n(t)) = 0 ⟺ Φ(t, n, θ, ε(t)^n) = 0.

### 2.2 Exceptional t

T_bad is the set of t ∈ Z such that D(t) ≤ 0, or D(t) is a square, or |t| < T₀. Here T₀ is chosen with
|A(t)| ≥ max(2, |t|^{1/2}) for |t| ≥ T₀. Such a T₀ exists and is computable because A is non-constant.

T_bad is finite and computable:
- D(t) ≤ 0 happens only for |t| bounded, since the leading coefficient of D is positive by §0 (ii).
- D(t) is a square only for finitely many t (Runge). Write √D = R(t) + O(1/|t|) with R ∈ Q[t] the polynomial part of the
  Puiseux expansion, and let M be a common denominator of R. For |t| beyond an explicit bound, Ms − MR(t) is an integer
  of absolute value < 1. So s = R(t), hence D(t) = R(t)², and D − R² is a nonzero polynomial.

Each t ∈ T_bad is handled by Lemma 1.1.

### 2.3 The bound N₀

Fix t ∉ T_bad. Then θ is irrational, and we choose θ = ±√D(t) so that λ := A(t) + Bθ > 1. Since λ + λ⁻¹ = 2A(t),
we get λ ≥ |A(t)| ≥ max(2, |t|^{1/2}). By X_{−n} = X_n, Y_{−n} = −Y_n, it suffices to treat n ≥ 0 for P and for
P̃(T, N, X, Y) := P(T, −N, X, −Y); both are handled the same way.

Let n ≥ 0 and q_j := u_j(t, n) + v_j(t, n)θ. Suppose not all q_j vanish, and let J be the largest index with q_j ≠ 0.

**Lower bound.** q_J lies in Z[θ] and is nonzero. Since θ ∉ Q, its norm q_J q_J′ = u² − D(t)v² is a nonzero integer.
Hence |q_J| ≥ 1/|q_J′|.

**Upper bound.** Let P have total degree ≤ δ and coefficients of absolute value ≤ e^H, and let ‖D‖ be the largest
absolute value of a coefficient of D. For |t| ≥ 1 and n ≥ 0, both |q_j| and |q_j′| are at most

  M := e^H · (δ + 1)^4 · 4^δ · (|t| + n + 2)^δ · (‖D‖(deg D + 1)(|t| + 1)^{deg D})^{δ/2}.

This counts monomials, the binomial coefficients of (E² ± 1)^i are ≤ 4^δ, and |θ| ≤ (‖D‖(deg D + 1)(|t|+1)^{deg D})^{1/2}.

**The case J = 0.** Then Φ = q₀ ≠ 0, so there is no solution.

**The case J ≥ 1.** From Φ = 0,

  |q_J| λ^{nJ} ≤ Σ_{j<J} |q_j| λ^{nj} ≤ (2a + 1) M λ^{n(J−1)},

so λ^n ≤ (2a + 1) M² ≤ (2δ + 1)M². Write L = log|t| (L ≥ 0) and c = δ(2 + deg D). Use log(|t| + n + 2) ≤ L + log 3 + log(n + 2)
and log(|t| + 1) ≤ L + log 2. This gives

  n · max(log 2, L/2) ≤ C₁ + c·L + 2δ log(n + 2),

with C₁ = log(2δ + 1) + 2H + 8 log(δ + 1) + 2δ log 4 + δ(log ‖D‖ + log(deg D + 1)) + c·log 3.
Split n·max(log 2, L/2) ≥ (n/2)log 2 + (n/4)L. If n ≥ 4c, the L-terms cancel and

  (n/2) log 2 ≤ C₁ + 2δ log(n + 2).

Let N₀ be the least integer ≥ 4c beyond which this inequality fails. It is explicit, and
N₀ = O(C₁ + δ log δ) = O(δ(1 + deg D)(H + log‖D‖ + δ)). **N₀ does not depend on t.**

### 2.4 The residual set

Hence, if t ∉ T_bad and |n| > N₀, then (t, n) is a solution if and only if u_j(t, n) = v_j(t, n) = 0 for all j.
- "If": Φ vanishes, and θ ≠ 0.
- "Only if": otherwise J exists and §2.3 bounds |n| ≤ N₀. The vanishing of q_J = u + vθ with θ irrational means
  u = v = 0, and this holds for either sign of θ.

Let V = {u_j = v_j = 0 for all j, for P and for P̃ with N ↦ −N} ⊂ A²_Q. Compute g = gcd of all these polynomials in
Z[T, N] and Γ = {g = 0}. Then V = Γ ∪ F with F finite, and F is computable by resultants. If all u_j, v_j are
identically zero, then P vanishes identically along the family and every (t, n) with D(t) ≠ 0 is a solution.

**Theorem 1.** Sol(P) is the union of the following sets:
(a) the solutions with t ∈ T_bad: finitely many t, each decided by Lemma 1.1;
(b) the solutions with |n| ≤ N₀: for each such n, P(t, n, X_n(t), Y_n(t)) ∈ Z[t] is either zero, giving all t, or has
finitely many integer roots;
(c) the points of F that are solutions: a finite check;
(d) all points of Γ(Z) with D(t) ≠ 0. Every such point is a solution: on Γ every q_j vanishes, so Φ = 0 and θ ≠ 0.

Point (d) holds without the restrictions |n| > N₀ and t ∉ T_bad. For t with D(t) a nonzero square or negative, θ is
still nonzero, and Φ = 0 still gives P = 0. ∎

## 3. Equivalence with two-unknown equations (Theorem 2, Corollaries 3, 3′, 5)

**D_2(Z) ≤_m PE(ε).** Take P(T, N, X, Y) := f(T, N). Then PE(ε) on P is exactly D_2(Z) on f.

**PE(ε) ≤_m D_2*(Z).** By Theorem 1, Sol(P) ≠ ∅ if and only if one of the following holds:
- one of the finitely many decidable checks (a)–(c) succeeds; or
- Γ has an integer point off the finite set Γ(Z) ∩ {D(t) = 0}.

That finite set is computable, unless Γ contains a vertical line t = t₀ with D(t₀) = 0. Such lines are removed from Γ
before the query, because their points are covered by (a).

D_2*(Z) asks for an integer point of a plane curve off a given finite set. **Theorem 2** follows. The reductions are
uniform in (D, A, B).

**Corollary 3 (using `AllDegrees.Siegel`).** D_2*(Z) is decidable, and the integer points of a plane curve are
computable. Decompose g into absolutely irreducible factors.

- A factor not defined over Q has its integer points among the intersections with its conjugates: a finite set.
- A factor over Q with 2g + n > 2 (`Type'`) has its integer points bounded in height by the displayed bound
  (K = Q, S = ∅), so they can be listed.
- A factor of genus 0 with n ≤ 2 places at infinity has its integer points given by the Poulakis–Voskos algorithm:
  finitely many, or a polynomial parametrisation (n = 1), or Pell-type orbits (n = 2).

Excluding a finite set from such a description is immediate. This is the content of item 7 of the companion package
TwoUnknownEquationsAndMordellWeilRanks.

**Corollary 3′.** If every component of Γ has genus ≤ 1, then the hyperbolic components have genus 0 with ≥ 3 places
or genus 1. These are handled by Baker and Baker–Coates effectively and without the announcement.

**Corollary 5.** Every Pell-exponential problem in two unknowns, in any of the configurations (t, n), (t, z) with fixed
n, or (n, z) with fixed t and P free of n (Theorem 4(c)), is decidable using `AllDegrees.Siegel`. So the least undecidable
number of unknowns is ≥ 3. It is ≤ ν(Z) ≤ 11 (Sun), since PE_k contains D_{k+2}(Z).

## 4. Rational base E(t)^n

Let E ∈ Z[t] be non-constant, and consider P(t, n, E(t)^n) = 0 with n ≥ 0.
- The t with |E(t)| ≤ 1 are finitely many. There E(t)^n is periodic (E(t) ∈ {0, ±1}).
- For the other t, write P = Σ_j q_j(t, n) E(t)^{nj} with q_j ∈ Z[t, n]. The top nonzero q_J is an integer, so
  |q_J| ≥ 1, and the argument of §2.3 runs verbatim with θ absent. It gives N₀ independent of t once
  |E(t)| ≥ max(2, |t|^{1/2}).

Signs of E(t) cause no trouble, because only absolute values enter. Theorems 1 and 2 and Corollary 3 hold as stated.
Example: t^n = Q(t, n) for any Q ∈ Z[t, n] is decided by a bound n ≤ N₀(Q) together with the integer points of the curve
{coefficients vanish}.

## 5. The boundary (Theorem 4)

(a) **k = 0** is Theorem 2.

(b) **k = 1 contains D_3(Z).** Take P(t, n, z, X, Y) := f(t, n, z). Conversely, PE_1(ε) ⊇ D_3(Z), so a decision procedure
for PE_1 decides every three-unknown equation over Z. Those are not known to be decidable (they include x³ + y³ + z³ = k;
see the companion package ThreeUnknownEquationsDecidableOutsideDegreeThree for the part decided by the announced
log-height statement). Whether PE_1 ≤ D_3(Z) is open.

(c) **Fixed base, two unknowns (n, z), P free of n.** Fix t₀ ∉ T_bad, so η := ε(t₀) is a real quadratic unit > 1. The
equation P(z, X_n, Y_n) = 0 asks for integer points (z, X, Y) on the affine curve

  C = {P(z, X, Y) = 0, X² − D(t₀)Y² = 1} ⊂ A³

(if P lies in the ideal of the Pell surface, every n is a solution), subject to (X, Y) ∈ {(X_n, Y_n)}. That subset of the
Pell conic's integer points is a computable union of cosets of the unit group: (X, Y) ↔ ±η₀^m with η₀ fundamental and
η = ±η₀^s, and the condition is s | m with the right sign.

Project C to A² by a generic integral linear map. The map is finite on C, so it preserves integrality and the count of
places at infinity. Then:
- hyperbolic components have finitely many integer points, of height bounded by `AllDegrees.Siegel`;
- genus-0 components with ≤ 2 places are parametrised (Poulakis–Voskos), and on them the coset condition is a congruence
  on the parameter.

Decidable using `AllDegrees.Siegel`.

(d) **Fixed base with n in the coefficients** (P(n, z, X_n, Y_n)): splitting n into residue classes and using the
multiplication formulas does not remove the polynomial dependence on n. The problem is of Corvaja–Zannier type,
f(a^n, y) = 0 with coefficients polynomial in n. OPEN.

(e) **k ≥ 9.** PE_k ⊇ D_{k+2}(Z), which is undecidable for k + 2 ≥ 11 (Sun).

## 6. Adversarial self-check

- *Is N₀ really uniform in t?* Yes. The only t-dependence on the right side of λ^n ≤ (2δ+1)M² is polynomial in |t|. It
  is absorbed by λ ≥ |t|^{1/2} once n ≥ 4c. The constant 4c exists because the exponent of |t| in M² is
  ≤ δ(2 + deg D) = c.
- *Norm lower bound.* It needs q_J ∈ Z[θ] with θ irrational. Both hold for t ∉ T_bad. Denominators: there are none,
  because of the factor 2^a θ^b.
- *Base/index confusion.* Both the base t and the index n are unknowns. No extra unknown was hidden: X_n(t), Y_n(t) are
  functions of (t, n).
- *Where the Mordell family is essential.* Theorem 1 is unconditional, but the residual curve Γ can be **any** plane
  curve (Theorem 2, first reduction). So decidability of PE(ε) is equivalent to that of D_2*(Z), and that is exactly what
  `AllDegrees.Siegel` supplies. Nothing weaker than effective Siegel for arbitrary plane curves would do, because
  P = f(t, n) realises every plane curve.
- *Not checked.* The exact numerical value of N₀ is not optimised. The Poulakis–Voskos algorithm is cited.
