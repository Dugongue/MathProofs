# Proofs: polynomial packing functions on planar lattice sectors

Announced input: `PolynomialValues.lean`, part `Sectors` = `AnySector.DegreeTwo ∧ SectorPacking.SectorPacking`, and
`FueterPolyaConjecture.lean`, part `PairingUnique` (L. Alpöge and coauthor, announced statements, December 2026,
alpo.ge/statements_only.tar.gz; full proof not yet public).

## 0. Definitions and exact reading

A *packing polynomial* on a set I ⊂ R² is a polynomial f ∈ R[x, y] mapping I bijectively onto N₀ = {0, 1, 2, …}.

- `SectorPacking`: for every real α > 0 and f ∈ R[x, y], if f maps I(α) := {(x, y) ∈ N₀² : y ≤ αx} bijectively onto
  N₀, then f has total degree 2 and α is rational.
- `AnySector.DegreeTwo`: for all real s < t and f ∈ R[x, y], if f maps Z² ∩ Sec(s, t) bijectively onto N₀, then f
  has total degree 2. Here Sec(s, t) = {r(cos θ, sin θ) : r ≥ 0, s ≤ θ ≤ t}. If t − s < π this is the convex cone
  spanned by two rays; if t − s = π a closed half-plane through 0; if π < t − s < 2π a non-convex sector; if
  t − s ≥ 2π the whole plane. The statement covers all of these.
- `PairingUnique` (Fueter–Pólya conjecture): a polynomial packing N₀² is one of the two Cantor polynomials.

Say that a ray has *rational* (resp. *algebraic*) slope if it is spanned by a vector in Q² (resp. in Q̄² ∩ R²).

Write the quadratic part of a quadratic f as Q(v) = vᵀMv with M symmetric, Δ := 4 det M.

## 1. Two general facts

**Fact 1 (integrality).** If f has degree ≤ 2 and is integer valued on Z² ∩ S for a set S containing a disc of radius
3, then f(x, y) = A·x(x−1)/2 + Bxy + C·y(y−1)/2 + Dx + Ey + F with A, …, F ∈ Z after a translation; in particular M
has entries in ½Z and Δ = AC − B² ∈ Z.

*Proof.* S contains a 3 × 3 block v₀ + {0, 1, 2}²; in the binomial basis centred at v₀ the coefficients of f are
iterated finite differences of its values on that block, hence integers, and translation by v₀ ∈ Z² preserves the
form. ∎

Every sector Sec(s, t) has nonempty interior, hence contains discs of every radius, so Fact 1 applies to any
quadratic packing polynomial (QPP) on any sector.

**Fact 2 (counting).** If f packs I = Z² ∩ S, then #{v ∈ I : f(v) ≤ X} = ⌊X⌋ + 1 for all X ≥ 0. If moreover Q is
positive definite on S \ {0} (closure), then Area(S ∩ {Q ≤ 1}) = 1.

*Proof.* The first claim is bijectivity onto N₀. For the second, complete the square, f(v) = Q(v − v₀) + c₀ (when Q is
positive definite on R²) or bound f between Q(v) ± O(|v| + 1) on S; the region S ∩ {f ≤ X} is a union of at most two
convex sets of diameter O(√X), whose lattice-point count is its area + O(√X), and its area is
X·Area(S ∩ {Q ≤ 1}) + O(√X). Divide by X. ∎

## 2. Sectors of angle at least π: no quadratic packing polynomial (unconditional)

**Lemma 3.** If t − s ≥ π and f is a QPP on Z² ∩ Sec(s, t), then Q is positive definite.

*Proof.* S := Sec(s, t) contains a closed half-plane H through 0, so for every direction w, w or −w lies in S.

(i) Q is not negative anywhere: if Q(w) < 0, the open cone {Q < 0} is symmetric, so it meets the interior of H in an
open cone U; lattice points of U tending to infinity inside a compact subcone have f = Q + O(|v|) → −∞, contradicting
f ≥ 0.

(ii) Q ≠ 0 since deg f = 2. Suppose Q is semidefinite of rank 1: Q = λℓ² with λ > 0, ℓ ≠ 0 linear, null direction w
(ℓ(w) = 0). Write v = tw + su with u a unit normal, so f = λκ²s² + a t + b s + c (κ = ℓ(u), a = L(w), b, c constants,
L the linear part).

- If S contains a half-plane H′ ⊂ S whose boundary is not the null line (always the case if t − s > π), exactly one of
  ±w, call it w′, lies in the interior of H′; replace w by w′. The half-strip {tw + su : t ≥ T, |s| ≤ 1} lies in S for
  T large and contains infinitely many lattice points (a strip of width 2 contains lattice points along its whole
  length). If a < 0, f → −∞ there; if a = 0, f is bounded there, giving infinitely many v with f(v) ≤ X. If a > 0, H′
  reads t ≥ −μs for some real μ, and {v ∈ S : f(v) ≤ X} contains {−μs ≤ t ≤ (X − λκ²s² − |b||s| − |c|)/a}, which
  for |s| ≤ √X/(2κ√λ) and X large contains a parallelogram of side lengths ≍ √X and ≍ X; it carries ≫ X^(3/2)
  lattice points, contradicting Fact 2.
- Remaining case: t − s = π and the boundary of the half-plane S is the null line, S = {s ≥ 0}. On the half-strip
  {0 ≤ s ≤ 2} ⊂ S, f = at + O(1): if a ≠ 0 it tends to −∞ in one direction, if a = 0 it is bounded; both contradict
  bijectivity onto N₀ (the half-strip, or the strip, contains infinitely many lattice points in each direction). ∎

**Theorem 4 (unconditional).** There is no quadratic packing polynomial on Z² ∩ Sec(s, t) if

1. t − s ≥ 2π (the whole lattice Z²), or
2. t − s = π (the lattice points of ANY closed half-plane through 0, whatever the slope of its boundary), or
3. π < t − s < 2π and both boundary rays have algebraic slope.

*Proof.* By Lemma 3, Q is positive definite; by Fact 1, Δ is a positive integer. The linear map M^(1/2) sends
{Q ≤ 1} to the unit disc, with Jacobian √det M = √Δ/2, and S to a sector of angle φ (φ = 2π, π, or φ ∈ (π, 2π) in
the three cases, since linear maps preserve "whole plane" and "half-plane"). So
Area(S ∩ {Q ≤ 1}) = (φ/2)/(√Δ/2) = φ/√Δ, and Fact 2 gives φ = √Δ.
1. φ = 2π: then π = √Δ/2 is algebraic, false.
2. φ = π: π = √Δ, false.
3. cos φ = ⟨r₁, r₂⟩_M / (|r₁|_M |r₂|_M), with r₁, r₂ algebraic boundary vectors and M rational, is algebraic, and
   φ = √Δ is a nonzero algebraic number. By the Lindemann–Weierstrass theorem e^(iφ) is transcendental, but it is a
   root of z² − 2cos(φ)z + 1 with algebraic coefficients. Contradiction. ∎

In case 3 with a transcendental boundary slope the area identity φ = √Δ ∈ (π, 2π) (so 10 ≤ Δ ≤ 39) can hold; whether
a QPP exists there is OPEN.

## 3. Convex sectors: the degenerate case forces rational boundary rays (unconditional)

**Theorem 5.** Let S be a convex sector (t − s < π) and f a QPP on Z² ∩ S whose quadratic part is degenerate. Then
both boundary rays of S have rational slope.

*Proof.* By Fact 1, Q = (A/2)x² + Bxy + (C/2)y² with integers, and degenerate means B² = AC, so Q = λℓ² with ℓ a
rational linear form and λ > 0 (Q ≥ 0 on S is forced as in Lemma 3(i), since S has interior). Let w be a primitive
integer null vector. If ±w lies on the boundary of S, that boundary ray is rational, and the other one is rational by
Gjaldbæk's theorem (a QPP on a sector with one rational ray forces the other ray rational: Gjaldbæk, Cor. 6;
independently Sury–Vsemirnov; transported to S(α) by Brandt–Gjaldbæk's Remark 6). If ±w lies in the interior of S,
the half-strip argument of Lemma 3 gives a contradiction. So assume ±w ∉ S. After a unimodular change of coordinates
w = (0, 1) and ℓ is a multiple of x; S avoids the line x = 0 except at 0, so after possibly x ↦ −x,

    S = {(x, y) : x ≥ 0, τ₁x ≤ y ≤ τ₂x},   τ₁ < τ₂ real,

and (Fact 1, with B = C = 0 now) f(x, y) = A·x(x−1)/2 + Dx + Ey + F =: g(x) + Ey with A > 0. Unimodular maps preserve
rationality of slopes, so we must show τ₁, τ₂ ∈ Q. Suppose τ₁ ∉ Q.

E ≠ 0, since otherwise the column x (which has ⌊τ₂x⌋ − ⌈τ₁x⌉ + 1 ≥ 2 points for large x) carries a repeated value.
By the reflection y ↦ −y (which swaps and negates τ₁, τ₂) we may take E > 0; put k = E. On column x the values form
the arithmetic progression g(x) + k·{⌈τ₁x⌉, …, ⌊τ₂x⌋}, all in the residue class g(x) mod k, which depends only on x
mod 2k.

(a) Two columns whose values lie in the same class mod k have disjoint ranges: if two step-k progressions in one
class have intersecting convex hulls, the larger of their two minima belongs to both.

(b) Minima increase: min(x) = g(x) + kτ₁x + O(k), so for x′ > x ≥ x₁ (x₁ large) min(x′) > min(x).

(c) Fix a class. Order its columns by their minima; consecutive ranges R < R′ with large values satisfy
min R′ = max R + k, because a value of the class in between could only be covered by a range lying between them.
By (b), for x large in a fixed residue class x ≡ x₀ (mod 2k) the successor of column x is column x + c with
c = c(x₀) ≥ 1. Hence for all large x ≡ x₀:

    g(x + c) + k⌈τ₁(x + c)⌉ = g(x) + k⌊τ₂x⌋ + k.

Since g(x + c) − g(x) = Acx + e (e a constant), this reads

    ⌊τ₂x⌋ − ⌈τ₁x + τ₁c⌉ = (Ac/k)x + e′.

The left side is (τ₂ − τ₁)x − τ₁c + (bounded), so τ₂ − τ₁ = Ac/k =: ρ ∈ Q, and then, restricting x further to an
arithmetic progression on which ρx is constant mod 1, say ≡ γ,

    {τ₁x + γ} − {τ₁x + τ₁c} = constant

for all large x in an infinite arithmetic progression x = x₂ + qj. As τ₁ is irrational, τ₁x mod 1 is dense along
this progression, while the function u ↦ {u + γ} − {u + τ₁c} on R/Z takes two different values on two nonempty open
arcs unless γ ≡ τ₁c (mod 1). Hence τ₁c ≡ γ (mod 1) with γ rational, so τ₁ ∈ Q (c ≥ 1): contradiction. Thus τ₁ ∈ Q and
τ₂ = τ₁ + ρ ∈ Q. ∎

**Corollary 6 (unconditional).** If a convex sector S has both boundary slopes algebraic and is not rational (some
boundary slope irrational), there is no QPP on Z² ∩ S.

*Proof.* By Theorem 5 the quadratic part is nondegenerate. If it is positive definite on R², Fact 2 gives
φ/√Δ = 1 with cos φ algebraic, impossible as in Theorem 4.3. If it is indefinite (positive on S \ {0}), write
Q = γℓ₁ℓ₂ with ℓ₁, ℓ₂ real algebraic linear forms and γ > 0 algebraic; in the coordinates (p, q) = (ℓ₁, ℓ₂)
(Jacobian J algebraic) S becomes {p > 0, m₁p ≤ q ≤ m₂p} with m₁ < m₂ algebraic of the same sign and
Area(S ∩ {Q ≤ 1}) = log(m₂/m₁)/(2γJ). Fact 2 gives log(m₂/m₁) = 2γJ, a nonzero algebraic number, so
m₂/m₁ = e^(2γJ) is transcendental by Hermite–Lindemann: contradiction. (Q cannot be semidefinite here by Theorem 5,
and cannot be negative somewhere on S by Lemma 3(i).) ∎

Brandt and Gjaldbæk (Integers 25 (2025), Question 4) ask whether sectors with both boundary rays irrational admit
packing polynomials. Corollary 6 answers it negatively in the quadratic case for algebraic boundary slopes. What is
left in the quadratic case is: at least one boundary slope transcendental and neither rational, quadratic part
nondegenerate, and the area identity (φ = √Δ, or log(m₂/m₁) = 2γJ).

## 4. All degrees, from the announced statements

**Theorem 7 (I(α), every α > 0).** A polynomial f ∈ R[x, y] of any degree packs I(α) = {(x, y) ∈ N₀² : y ≤ αx} iff
α = n/m with gcd(m, n) = 1, n | l² where l = gcd(m − 1, n), and f is one of the quadratic polynomials of
Brandt–Gjaldbæk, Theorem 3 (with k ∈ {±1, ±2, ±3} subject to (m − 1)/l ≡ k (mod n/l), l²/n = 4 if |k| = 2,
l²/n = 3 if |k| = 3). For the quadrant I(∞) = N₀² the packing polynomials are the two Cantor polynomials.

*Proof.* `SectorPacking` gives degree 2 and α ∈ Q; Brandt–Gjaldbæk classify QPPs on rational sectors. The quadrant is
`PairingUnique`. ∎

**Theorem 8 (all sectors).** Let s < t.
1. If t − s ≥ π and either t − s ∈ {π} ∪ [2π, ∞) or both boundary slopes are algebraic, there is no polynomial of any
   degree packing Z² ∩ Sec(s, t). In particular there is no polynomial bijection from the lattice points of any
   half-plane through 0 (e.g. Z × N₀) onto N₀.
2. If t − s < π and one boundary slope is rational, or both are algebraic, then packing polynomials exist iff both
   slopes are rational and the unimodular normal form S(n/m) of Brandt–Gjaldbæk (Remark 6) satisfies the conditions
   of Theorem 7; they are exactly the transports of the Theorem 7 list.
3. In the remaining cases (some boundary slope transcendental, none rational in the convex case) every packing
   polynomial is quadratic with nondegenerate quadratic part satisfying the area identity. OPEN whether any exists.

*Proof.* `AnySector.DegreeTwo` reduces every case to degree 2. Part 1 is Theorem 4. Part 2: with a rational boundary
ray, Remark 6 of Brandt–Gjaldbæk moves S to S(α) by an element of GL₂(Z) (with the transformations listed there),
and Gjaldbæk / Sury–Vsemirnov force α rational; with both slopes algebraic, Corollary 6 forces both rational. Part 3
is Lemma 3, Theorem 5 and Fact 2. ∎

Remark (whole plane). For Z² itself Theorem 8.1 is also implied by the announced `NotOntoNat` of
`FueterPolyaConjecture.lean` (no f ∈ Q[x, y] has f(Z²) = N₀), since an integer-valued polynomial on Z² has rational
coefficients. The half-plane and non-convex cases are not covered by `NotOntoNat`, because f(Z²) may contain negative
values there.

## 5. Self-check

- Lemma 3 uses only that S contains a closed half-plane; Theorem 5 uses convexity only to place S on one side of the
  null line.
- In Theorem 5 the successor structure (c depends only on x mod 2k) uses that the class of column x is periodic mod
  2k and that minima are eventually increasing; finitely many small columns only affect finitely many values.
- Consistency: `SectorPacking` asserts α ∈ Q, which is already a theorem in degree 2 (Gjaldbæk, Sury–Vsemirnov), so
  that conjunct is redundant once degree 2 is known; no conflict found with Brandt–Gjaldbæk.
- Weakest step: Theorem 5(c), the reduction to the fractional-part identity (in particular the bookkeeping that the
  successor column in a class is x + c for x in a fixed residue class, for all large x).
