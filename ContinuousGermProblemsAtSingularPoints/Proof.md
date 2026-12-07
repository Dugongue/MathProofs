# Continuous germ problems at singular points of dimension at least three are undecidable

Written proof, not independently audited. Date 2026-12-07. No computation is used.

## 0. Question and answer

`ContinuousGermProblemsOnSurfaceSingularities` proves that H10 for germs of continuous functions at a point p of a
semialgebraic set X is decidable when dim_p X ≤ 2, and undecidable at nonsingular points with dim_p X ≥ 3 (via a
Nash chart and Theorem 8 of `RealFunctionRingsDimensionDichotomy`). It left open whether some singular point of
local dimension ≥ 3 (cone points, isolated singularities with exotic links, points where the top-dimensional part is
a thin horn) could still be decidable.

**Theorem 1.** Let X ⊂ R^N be a locally closed semialgebraic set defined over the real algebraic numbers Q^rc and
p ∈ X a point with real algebraic coordinates and dim_p X = d ≥ 3. Then H10 for germs at p of continuous functions on
X (systems over Z[x], unknowns continuous real functions on X ∩ U, U an open neighbourhood of p) is undecidable.
One computable family of systems works for each fixed (X, p).

**Corollary 2 (complete local dimension dichotomy for continuous germs).** For every real algebraic point p of a
semialgebraic set X over Q^rc: continuous germ problems at p are decidable iff dim_p X ≤ 2. Singular points are
never exceptional, on either side.

The new difficulty compared with nonsingular points is that the d-dimensional part of X near p may be a horn
(e.g. {|y| ≤ t², t ≥ 0}), so no linear chart and no round cone of directions is available, and generic linear sections
through p can miss the top-dimensional part entirely. We replace the round cone of Theorem 8 by a horn-shaped tube
around a Puiseux arc, and use continuous odd/even roots, which are uniquely definable by equations, as extra
"constants".

## 1. Ingredients from Theorem 8

From `RealFunctionRingsDimensionDichotomy` §2.1 and §5.2 we use only the following (Novikov–Boone behind it):
a homogeneous polynomial g_h on R^6 of even degree E, compact sets N₁ ⊂ int N₂ ⊂ R^5, and the component Y₀^h of
{g_h > 0} containing the cone over N₁ × {1}, such that for a computable family of words w and trigonometric loops
T_w: S¹ → N₁ (degree J_w, rational coefficients, T_w(φ) = Σ_{j ≤ J}(a_j cos jφ + b_j sin jφ), a_j, b_j ∈ Q^5):

 (★) the loop φ ↦ (T_w(φ), 1) is null-homotopic in Y₀^h iff w = 1 in a fixed finitely presented group with
 unsolvable word problem.

Y₀^h is invariant under positive scalings (g_h is homogeneous), so Y₀^h ≅ Y × R_{>0} with Y := Y₀^h ∩ S^5, and (★)
holds equally for the normalised loop in Y. Write c_j := a_j − i b_j ∈ C^5, so T_w(φ) = Σ_j Re(c_j e^{ijφ}).

## 2. Definable constants

Two facts about continuous solutions, used to enlarge the stock of constants.

**(D1) Real algebraic constants.** If α ∈ Q^rc has minimal polynomial m and α is the only root of m in [q, q′]
(q, q′ ∈ Q), the equations m(u) = 0, (u − q)(q′ − u) = z² force every continuous solution u to be the constant α
(u takes values in a finite set and is continuous; z = √((u − q)(q′ − u)) is continuous). So real algebraic
numbers may be used as coefficients.

**(D2) Roots.** For a polynomial f and e ≥ 1, the equations τ^{2e} = f², τ = a² have exactly one continuous solution
τ = |f|^{1/e}, a = |f|^{1/(2e)}.

A system using (D1), (D2) auxiliary unknowns is still a system over Z[x] after clearing denominators.

## 3. Geometry near p

**3.1 A finite projection.** The tangent cone C_pX has dimension ≤ d. For a generic linear map π: R^N → R^d
(rational entries suffice; the bad set is a proper semialgebraic subset), ker π ∩ C_pX = {0}, hence p is isolated in
X ∩ π^{-1}(π(p)); and on each d-dimensional Nash-smooth piece of X the critical locus of π has dimension < d.
Replace π by x ↦ π(x − p) (constants π(p) are real algebraic, (D1)). Fix ρ > 0 with X ∩ B̄_ρ(p) compact and
π^{-1}(0) ∩ X ∩ B̄_ρ = {p}. By compactness, for every δ > 0 there is ε > 0 with π^{-1}(B_ε) ∩ X ∩ B̄_ρ ⊂ B_δ(p).

**3.2 The good region.** Let U_good be the set of x ∈ X ∩ B_ρ near which X is a d-dimensional Nash manifold and
dπ|T_xX is invertible. Let Bad := π(X ∩ B̄_ρ ∖ U_good), of dimension ≤ d − 1 near 0 except for π(X ∩ S_ρ), which
stays away from 0. Put G := {y ∈ B_ε ∖ {0} : y ∉ Bad, π^{-1}(y) ∩ X ∩ B̄_ρ ≠ ∅}. G is open and semialgebraic;
π: π^{-1}(G) ∩ X ∩ B̄_ρ → G is a proper local homeomorphism, hence a finite covering. Since dim_p X = d, U_good
meets every ball around p, π(U_good ∩ B_r) is a non-empty open set inside B_ε for small r, and removing the
lower-dimensional Bad leaves a non-empty open set. So 0 ∈ cl G.

**3.3 A Puiseux horn.** By curve selection there is a semialgebraic arc c: (0, s₀) → G, c(s) → 0, analytic at s = 0
after reparametrisation, with coefficients in Q^rc. Since c ≢ 0, some coordinate c_k ≢ 0; renumber so k = d and
change its sign if needed; reparametrising analytically, c_d(s) = s^e for some e ≥ 1. The function
s ↦ dist(c(s), R^d ∖ G) is positive and semialgebraic, so it is ≥ C₀ s^m for small s and some C₀ > 0, m ≥ 1.
Let A_i (1 ≤ i ≤ d − 1) be the Taylor polynomial of c_i of degree m + 1 (coefficients in Q^rc), so
|A_i(s) − c_i(s)| ≤ C₁ s^{m+2}.

**3.4 The functions.** On X define (all are polynomials in x, the constants of (D1) and the root τ of (D2)):

 τ := |π_d(x)|^{1/e}, R := τ^{m+1}, U_i := π_i(x) − A_i(τ) (1 ≤ i ≤ d − 1), U := U₁ + iU₂,
 h := U₁² + U₂² − R², Θ := h² + Σ_{i=3}^{d−1} U_i², ρ₀ := R⁴ + Θ.

**Lemma 3.5.** Near p: ρ₀(x) = 0 iff x = p. The set Z := {h = 0, U_3 = … = U_{d−1} = 0} meets X ∖ {p} only in
points with R > 0.

*Proof.* If R = 0 then τ = 0, π_d = 0, A_i(0) = c_i(0) = 0, so U_i = π_i and Θ = (π₁² + π₂²)² + Σ_{i≥3} π_i²;
ρ₀ = 0 forces π(x) = 0, so x = p (3.1). On Z, R = 0 gives U₁ = U₂ = 0 and the same conclusion. ∎

**3.6 Discs.** For small s > 0 let Δ_s ⊂ R^d be the flat disc {y_d = s^e, (y₁ − A₁(s))² + (y₂ − A₂(s))² ≤ s^{2(m+1)},
y_i = A_i(s) (3 ≤ i ≤ d − 1)}. It lies in the ball around c(s) of radius s^{m+1} + C₁√d s^{m+2} < C₀ s^m, hence in G.
Δ_s is simply connected, so it lifts through the covering to a disc D̂_s ⊂ X ∖ {p}, inside B_δ(p) once s is small
(3.1). On ∂D̂_s we have τ = s, R = s^{m+1}, h = 0 and U_i = 0 (i ≥ 3); and φ := arg U goes once around the circle,
because π maps ∂D̂_s homeomorphically onto ∂Δ_s.

This is where d ≥ 3 is used: one coordinate (y_d) is spent on the scale, two on the circle.

## 4. The systems

Let M = M_w be a multiple of 4 with M ≥ max(J_w, 4). Put

 P(x) := ( Σ_j Re(c_j U^j R^{M−j}), R^M ) ∈ R^6,

a polynomial in the functions of 3.4 (j ≤ J_w ≤ M). Let D clear all denominators. The system Γ_w, in unknowns
F ∈ R^6, G, H, Q, Q_3, …, Q_{d−1} and the auxiliary unknowns of (D1), (D2), is

 (E1) g_h(F)·H² = (F·F)^{E/2}·ρ₀,
 (E2) (F·F)·G = ρ₀^{M/2 + 1},
 (E3) D(F − P) = h·Q + Σ_{i=3}^{d−1} U_i·Q_i.

w ↦ Γ_w is computable (the data π, e, m, A_i, isolating intervals are fixed once for (X, p)).

## 5. w ≠ 1 ⇒ no germ solution

Let a continuous solution exist on X ∩ B_δ(p). The auxiliary unknowns are forced (2). Take s small with
D̂_s ⊂ B_δ(p) (3.6). For x ∈ D̂_s, ρ₀(x) > 0 (Lemma 3.5), so (E2) gives F(x) ≠ 0 and then (E1) gives g_h(F(x)) > 0.
On ∂D̂_s, (E3) gives F = P, and there |U| = R, U = R e^{iφ}, so F = R^M(T_w(φ), 1) with R = s^{m+1} constant on the
circle: a loop in the cone over N₁ × {1}, going once around. F(D̂_s) is connected, lies in {g_h > 0} and contains
this loop, so it lies in Y₀^h and the loop is null-homotopic in Y₀^h. By (★), w = 1. ∎

## 6. w = 1 ⇒ a continuous germ solution

Let X* := X ∩ B̄_δ(p) ∖ {p} with δ small. Put

 N := {x ∈ X* : |h| ≤ R²/2, Σ_{i≥3} U_i² ≤ R⁴}, N' := {x ∈ X* : |h| ≤ R²/4, Σ_{i≥3} U_i² ≤ R⁴/4}.

Both are closed in X* and N' lies in the interior of N (points of N have R > 0 by Lemma 3.5, as R = 0 forces x = p).
On N, |U|² ∈ [R²/2, 3R²/2], so φ := arg U is continuous on N, and R⁴ ≤ ρ₀ ≤ 3R⁴.
Off N, Θ > R⁴/4, so ρ₀ < 5Θ; off N', Θ ≥ R⁴/16. Off N, |U|² = h + R² ≤ 3Θ^{1/2}.

**6.1 Direction field.** Let ζ: S¹ → Y, ζ(φ) := (T_w(φ), 1)/|(T_w(φ), 1)|. By (★) and w = 1, ζ is null-homotopic in Y
through a homotopy with compact image K₀. By Hardt's theorem (local conic structure compatible with N), there is a
semialgebraic homeomorphism (0, δ] × (L, L_N) ≅ (X*, N) with (L, L_N) a compact triangulable pair; so (X*, N) has the
homotopy extension property, with a retraction X* × I → X* × 0 ∪ N × I. Extending the constant map on X* × 0 and the
homotopy (from the constant to ζ∘φ) on N × I through this retraction gives a continuous Φ: X* → Y with
Φ = ζ∘φ on N and Φ(X*) ⊂ K₀ ∪ {const}, a compact subset K of Y. So g_h(Φ) ≥ c_K > 0 on X*.

**6.2 Size.** On N define θ := R^M|(T_w(φ), 1)|/ρ₀^{M/4} ∈ [3^{−M/4}, C_w] (use |(T_w, 1)| ≥ 1). By Tietze, extend θ to
a continuous θ: X* → [3^{−M/4}, C_w]. Put

 F := ρ₀^{M/4} θ Φ on X*, F(p) := 0.

On N, F = R^M(T_w(φ), 1). |F| ≤ C_w ρ₀^{M/4} → 0 at p, so F is continuous on X ∩ B̄_δ.

**6.3 (E1), (E2).** G := ρ₀/θ², H := (ρ₀/g_h(Φ))^{1/2} on X*, G(p) = H(p) = 0. Both are continuous and tend to 0 at
p (θ ≥ 3^{−M/4}, g_h(Φ) ≥ c_K). (E2): (F·F)G = ρ₀^{M/2}θ²·ρ₀/θ² ✓. (E1): g_h(F)H² = ρ₀^{ME/4}θ^E g_h(Φ)·ρ₀/g_h(Φ)
= (F·F)^{E/2}ρ₀ ✓. At p both sides vanish.

**6.4 (E3).** *On N:* the first five coordinates of F − P are Σ_j Re(c_j e^{ijφ}(R^j − |U|^j)) R^{M−j} and the sixth
is 0. Since |U|^j − R^j = h·S_j with S_j := (|U|^j − R^j)/(|U|² − R²), continuous on N (a polynomial in |U|², R² for
even j; (|U| + R)^{-1}Σ_{a+b=j−1}|U|^aR^b for odd j) and |S_j| ≤ C R^{j−2} there, we get (F − P)/h =: V continuous on N
with |V| ≤ C_w R^{M−2}.
*Off N':* Θ > 0, and W := D(F − P)/Θ is continuous with |W| ≤ C(|F| + |P|)/Θ. Off N, |F| ≤ C ρ₀^{M/4} ≤ C Θ^{M/4} and
|P| ≤ C(|U| + R)^M ≤ C Θ^{M/4}; on N ∖ N', |F|, |P| ≤ C R^M ≤ C Θ^{M/4}. So |W|·Θ^{1/2} ≤ C Θ^{M/4 − 1/2} → 0.
Choose a continuous χ: X* → [0, 1] with χ = 1 on N' and χ = 0 off int N (Urysohn), and set

 Q := χ·D·V + (1 − χ)·h·W, Q_i := (1 − χ)·U_i·W (i ≥ 3), Q(p) = Q_i(p) := 0.

Then hQ + Σ U_iQ_i = χ D(F − P) + (1 − χ)W·Θ = D(F − P) ✓. Continuity off p is clear (V on N, W off N').
At p: |Q|, |Q_i| ≤ C R^{M−2} + |W|Θ^{1/2} → 0 (|h|, |U_i| ≤ Θ^{1/2}). At p itself F = P = 0 and (E3) holds.

**6.5 Auxiliary unknowns** are the forced continuous functions of (D1), (D2). So Γ_w has a continuous germ solution. ∎

Theorem 1 follows from §5, §6 and (★). Corollary 2 combines Theorem 1 with Theorem B of
`ContinuousGermProblemsOnSurfaceSingularities`.

## 7. Remarks

1. **Why the plane is different.** The construction spends one coordinate of R^d on the scale parameter and two on
 the circle; in R² the circles would fill an open set and the data on them would leave no room. This matches the
 decidability for dim_p X ≤ 2.
2. **Horns.** If the d-dimensional part of X is a horn, the round cone {x₃² = x₁² + x₂²} of Theorem 8 can miss the
 good region at every scale. The horn tube {|π₁₂ − A(τ)| = τ^{m+1}} around a Puiseux arc is what replaces it. The
 price is the non-smooth constant τ = |π_d|^{1/e}, which is why the argument is for continuous germs only.
3. **No Łojasiewicz exponents are needed** in the systems: the comparison function ρ₀ = R⁴ + Θ is built so that all
 quotients are bounded by powers of ρ₀ or Θ directly. This keeps w ↦ Γ_w computable from finitely many fixed data.
4. **Polynomial-only constants.** The systems use real algebraic constants and the root τ, both eliminated into extra
 unknowns over Z[x]. If one insists on X, p over Q, the (D1) unknowns are still needed when the arc of 3.3 has
 irrational coefficients.

## 8. Weakest steps

1. The ingredient (★) is quoted from Theorem 8 of `RealFunctionRingsDimensionDichotomy` (frontier claim for the
 homogeneous target), not re-proved.
2. dim C_pX ≤ dim_p X for semialgebraic sets, and genericity of the finite projection (3.1), are quoted as standard.
3. Hardt's local conic structure compatible with a closed semialgebraic subset (Bochnak–Coste–Roy 9.3.2, 9.3.6), and
 the HEP for the resulting product pair, are used as stated.
4. The curve-selection arc with coefficients in Q^rc and the polynomial lower bound for the distance to the complement
 of G (Puiseux for semialgebraic functions of one variable).

## 9. References

- J. Bochnak, M. Coste, M.-F. Roy, *Real Algebraic Geometry*, Springer 1998 (curve selection 2.5.5, Tietze 2.6.9,
 triangulation 9.2.1, Hardt triviality 9.3.2, local conic structure 9.3.6).
- R. Hardt, Semi-algebraic local-triviality in semi-algebraic mappings, Amer. J. Math. 102 (1980).
- P. S. Novikov (1955), W. W. Boone (1958): finitely presented groups with unsolvable word problem.
- Earlier packages in this repository: `RealFunctionRingsDimensionDichotomy` (Theorem 8),
 `ContinuousGermProblemsInThePlane`, `ContinuousGermProblemsOnSurfaceSingularities`.
