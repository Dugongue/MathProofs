# Proofs: quadratic injections of lattice sectors into the integers

Announced inputs used only in Section 4: `FueterPolyaConjecture.lean`, parts `NoIntPairing`, `NotOntoNat`,
`PairingUnique` (L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz; full
proofs not yet public). Sections 1–3 are unconditional.

## 0. Setting

S = Sec(s, t) = {r(cos θ, sin θ) : r ≥ 0, s ≤ θ ≤ t} for real s < t (convex if t − s < π, a half-plane if t − s = π,
non-convex if π < t − s < 2π, the plane if t − s ≥ 2π); I = Z² ∩ S. A *direction* of S is a nonzero vector of S; the
directions form an arc (the whole circle for the plane), with interior and (at most two) boundary rays.

f ∈ R[x, y] has total degree 2, quadratic part Q ≠ 0, linear part L, constant c; B is the bilinear form of Q. We
assume f(I) ⊂ Z and f injective on I. Because S contains a 3 × 3 block of lattice points, f is integer valued in the
binomial basis (iterated finite differences), so Q, L and c are rational, and in any unimodular coordinate system
f = A·x(x−1)/2 + Bxy + C·y(y−1)/2 + Dx + Ey + F with integers A, …, F after a lattice translation.

Basic counting constraint: injectivity and integrality give #{v ∈ I : |f(v)| ≤ Y} ≤ 2Y + 1 for all Y ≥ 0, and in
particular f takes every bounded set of values only finitely often.

## 1. Two lemmas on lattice points

**Lemma 1 (one-sided inhomogeneous approximation).** Let θ be irrational and γ real. There are infinitely many
integers q ≥ 1 with q·‖qθ − γ‖ ≤ 2. If γ = 0 there are infinitely many q ≥ 1 with 0 < qθ − p < 1/q for some integer
p, and also infinitely many with −1/q < qθ − p < 0.

*Proof.* Let p_k/q_k be the convergents, so |q_kθ − p_k| < 1/q_{k+1} and gcd(p_k, q_k) = 1. For 1 ≤ q ≤ q_k the residues
qp_k mod q_k run through all classes, so some such q has ‖qp_k/q_k − γ‖ ≤ 1/(2q_k); then
‖qθ − γ‖ ≤ 1/(2q_k) + q|θ − p_k/q_k| ≤ 1/(2q_k) + 1/q_{k+1} ≤ 3/(2q_k) ≤ 3/(2q). If these q stay bounded, some q₀
satisfies ‖q₀θ − γ‖ = 0, i.e. γ ≡ q₀θ (mod 1); then q = q₀ + q_k gives ‖qθ − γ‖ = ‖q_kθ‖ < 1/q_k and q ≤ 2q_k
(for large k), so q‖qθ − γ‖ < 2. The case γ = 0 is the alternation of signs of q_kθ − p_k. ∎

**Lemma 2 (harmonic overcount).** Suppose that for every integer x in an infinite arithmetic progression of
positive integers, I contains a lattice ray R_x = {(x, y) : y ≥ y₀(x)} with |y₀(x)| ≤ K(x + 1) (in some unimodular
coordinates), and that on R_x the function f is affine in y with slope d_x = Bx + E, B ≠ 0. Then f is not injective.

*Proof.* Values on R_x form an arithmetic progression with difference d_x starting at f(x, y₀(x)) = O(x²). For x ≥ x₁
the sign of d_x is that of B; say B > 0 (else use the window [−Y, −Y/2]). For x ≤ c√Y in the progression the start is
≤ Y/2 in absolute value, so R_x contributes at least Y/(2d_x) − 1 ≥ Y/(2(|B| + |E|)x) − 1 values in [Y/2, Y]. By
injectivity these are distinct across x, so their number is at most Y/2 + 1, while the sum over the progression up to
c√Y is ≫ Y log Y. Contradiction for Y large. ∎

## 2. Null directions of Q in S

**Lemma 3 (rational null direction).** If Q has a rational null direction w lying in S (interior or boundary), f is
not injective.

*Proof.* Choose unimodular coordinates with w = (0, 1); then C = 0 and f = A·x(x−1)/2 + Bxy + Dx + Ey + F. Since w is
a direction of S, S contains a convex subsector {x ≥ 0, y ≥ τx} (or its mirror x ≤ 0; we treat x ≥ 0), so every
column x ≥ 0 contains the ray y ≥ ⌈τx⌉ inside I, with slope d_x = Bx + E.
- B ≠ 0: Lemma 2.
- B = 0, E = 0: each column is constant on an infinite ray.
- B = 0, E ≠ 0: on each ray f runs through an infinite progression of difference E in one direction, in the residue
  class A·x(x−1)/2 + Dx + F mod |E|, which is periodic in x with period 2|E|. The rays of columns x and x + 2|E|
  carry two infinite progressions with the same difference, the same direction and the same residue class; they
  intersect. ∎

**Lemma 4 (irrational null direction).** Let w be an irrational null direction of Q lying in S, u a fixed vector with
(w, u) a basis, u pointing into S if w is a boundary ray. Then β := B(w, u) ≠ 0 and

    f(tw + su) = 2βt(s − s*) + g(s),   s* := −L(w)/(2β),   g a polynomial of degree ≤ 2.

(a) If w lies in the interior of S, f is not injective.
(b) If w is a boundary ray and s* ≥ 0, f is not injective.
(c) If w is a boundary ray, s* < 0 and β > 0, then for some ε > 0 and C, f(tw + su) ≥ −C on the thin subsector
    {t ≥ 0, 0 ≤ s ≤ εt} (symmetrically ≤ C if β < 0).

*Proof.* If β = 0, w would be in the radical of Q, so Q = λℓ² with ℓ rational and w rational; hence β ≠ 0. The
displayed identity is Q(tw + su) = 2tsβ + s²Q(u), Q(w) = 0. Write w = (1, θ) after possibly swapping coordinates and
replacing w by −w (θ irrational); lattice points (q, p) correspond to t ≍ q and s − s* proportional to
qθ − p − γ for a suitable γ.

(a) By Lemma 1 there are infinitely many lattice points with q ≥ 1 and |s − s*| ≤ κ/t (κ fixed); for large t they lie
in S (w interior, s bounded), and there |f| ≤ 2|β|κ + max_{|s−s*|≤1}|g| is bounded: infinitely many lattice points
with bounded values, contradicting injectivity.

(b) If s* > 0 the same band {|s − s*| ≤ κ/t, t large} lies inside S. If s* = 0 use the one-sided points of Lemma 1
with 0 < s < κ/t, which lie in S; again |f| is bounded on infinitely many lattice points.

(c) Write g(s) = Q(u)s² + L(u)s + c. On 0 ≤ s ≤ εt we have s − s* ≥ s + |s*| and t ≥ s/ε, so
f ≥ 2βs²/ε + 2β|s*|t − |Q(u)|s² − |L(u)|s − |c| ≥ (2β/ε − |Q(u)|)s² − |L(u)|s − |c|, which is bounded below once
ε < 2β/|Q(u)|. ∎

## 3. The theorem

**Theorem 5 (unconditional).** If a real quadratic polynomial f is integer valued and injective on the lattice points
I of a sector S (any opening, including the plane and half-planes), then f is bounded below or bounded above on I.
More precisely, Q has no null direction in the interior of S and no rational null direction in S, so Q has a constant
strict sign on the interior directions of S; the only null directions allowed are irrational boundary rays with
s* < 0 (Lemma 4(c)).

*Proof.* If Q took both signs on the arc of directions of S, by continuity it would vanish at an interior direction,
excluded by Lemmas 3 and 4(a). So Q ≥ 0 (say) on the arc, strictly inside; null directions can only be boundary rays,
which are irrational (Lemma 3) with s* < 0 (Lemma 4(b)), and then Lemma 4(c) gives β > 0 (since Q(tw + su) =
2βts + s²Q(u) ≥ 0 for small s > 0, large t) and a lower bound near each such ray. Away from the null boundary rays,
Q(v) ≥ c|v|² on the remaining compact set of directions, so f(v) ≥ c|v|² − O(|v| + 1) there. Hence f is bounded below
on I. ∎

**Corollary 6.** No quadratic polynomial maps the lattice points of any sector bijectively onto Z (nor injectively onto
any set of integers unbounded in both directions). In particular there is no quadratic polynomial bijection from Z²,
from Z × N₀, from any half-plane's lattice points, or from N₀², onto Z.

For maps onto N₀ the bounded-below regime of Theorem 5 is exactly where the quadratic packing polynomials of
Fueter–Pólya, Nathanson, Stanton and Brandt–Gjaldbæk live (strictly positive quadratic part on the closed sector, or a
degenerate quadratic part with null direction outside the sector).

## 4. All degrees: what the announced statements add

| Domain → target | Quadratic | Any degree |
|---|---|---|
| Z² → Z | none (Cor 6) | none: `NoIntPairing` (an integer-valued polynomial on Z² has rational coefficients, so real coefficients are covered) |
| Z² → N₀ | none | none: `NotOntoNat` (not even surjective) |
| N₀² → N₀ | Cantor pair (Fueter–Pólya) | Cantor pair: `PairingUnique` |
| sector → N₀ | classified for algebraic slopes (companion package) | degree 2 forced by `Sectors` of `PolynomialValues.lean` |
| half-plane, N₀², any sector → Z | none (Cor 6) | OPEN for degree ≥ 3 (no announced statement covers bijections onto Z from a proper sector) |

So the announcement settles the whole-plane questions in every degree, and Theorem 5 reduces every proper-sector
question onto Z to degree ≥ 3.

## 5. Self-check

- Lemma 2 uses only injectivity and the growth of slopes; Lemma 3 covers every rational null direction in S, interior
  or boundary, for every sector type (the convex subsector adjacent to w exists in all cases).
- Lemma 4 uses Lemma 1 only with q → +∞ in the direction of w, which is why the one-sided version was proved.
- Weakest step: Lemma 4(c) combined with the compactness step in Theorem 5 (uniformity of the lower bound near an
  irrational null boundary ray, where Q degenerates); the identity f = 2βt(s − s*) + g(s) is exact, so the bound holds
  on the thin subsector {0 ≤ s ≤ εt}, and the complementary directions form a compact arc on which Q > 0.
