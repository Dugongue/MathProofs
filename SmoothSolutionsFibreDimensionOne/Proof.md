# Smooth solutions in one complex variable, generic fibre dimension at most one: proofs

Informal written proof, not independently audited.

## 0. Setting and what was missing

C^∞(C) is the ring of smooth complex-valued functions on C = R², with the constant z. A system P_1, …, P_s ∈ Q̄[z, u_1, …, u_m] defines V ⊂ C × C^m and f(z, u) = z; solutions are sections. We use the set-up and results of the package SmoothSectionsHolomorphicGermCriterion (cited as [HG]): a finite set B ⊂ C over whose complement f is a stratified submersion of a Whitney stratification (Thom–Mather locally trivial), the criterion (HG) (one class c of the fibre over a base point whose transport to each b ∈ B is reached by a holomorphic section germ at b), its necessity and decidability ([HG] Theorems 3.1, 4.1), and sufficiency for generically smooth systems ([HG] Theorem 5.1). The proof of sufficiency in general was reduced there to

**Lemma R.** Let Y = C ∖ ∪_b D_b^½ (open discs around the points of B removed), A ⊂ Y a union of closed annuli around the holes, and s a continuous section of f over Y which is smooth on a neighbourhood of A. Then there is a C^∞ section of f over Y equal to s on a neighbourhood of a slightly smaller union of annuli.

(The version in [HG] asks for a homotopy; the application only uses existence, which is what we prove.)

Here we prove Lemma R when the generic fibre of f has dimension ≤ 1, and conclude decidability of H10 over C^∞(C) for such systems.

## 1. Structure over the regular region

Assume dim V_z ≤ 1 for z ∉ B. Over C ∖ B the strata of V are of two kinds.

- *Point strata.* Strata S with dim_C S = 1, i.e. of fibre dimension 0. Since f|S is a submersion and f is locally trivial along S, f|S : S → C ∖ B is a finite covering map. Let X be the union of all point strata: it contains every point where the fibre is singular, every point of Sing(V) over C ∖ B, and the isolated points of fibres. X is a closed subset of V|_{C∖B}, and X → C ∖ B is a finite (unramified) covering.
- *Curve pieces.* The strata of fibre dimension 1. Their union is V° := V|_{C∖B} ∖ X; it is open in V, and it is a complex manifold of dimension 2 on which f is a submersion (each stratum is a manifold, these strata are open in V|_{C∖B}, and f restricted to them is a submersion).

Let ν : Ṽ → V be the normalisation of (the union of the horizontal components of) V. Ṽ is a normal surface, so its singular points are isolated; together with the critical points of f∘ν on the smooth part they project to a finite set Z_0 ⊂ C (algebraic Sard; we do not need Z_0 to be computed). Over C ∖ (B ∪ Z_0), Ṽ is a smooth complex surface and f̃ := f∘ν a submersion. ν restricts to an isomorphism ν^{−1}(V°) → V° (V° is smooth, hence normal). Put X̃ := ν^{−1}(X); over C ∖ (B ∪ Z_0) it is a finite covering of the base, each point x̃ ∈ X̃ corresponds to one local analytic branch of the fibre V_z at x = ν(x̃), and near x the fibre V_z is the union of the images of small discs of Ṽ_z centred at the points of ν^{−1}(x).

## 2. Lemma R in fibre dimension ≤ 1

**Theorem 1.** If the generic fibre of f has dimension ≤ 1, Lemma R holds.

*Proof.* We assume s(A) ∩ X = ∅. In the application s = h_b on the annulus around b, a holomorphic section germ; the set of z where h_b(z) ∈ X is analytic in the punctured disc, so it is either discrete (then choose the annulus avoiding it) or everything (then h_b is a branch of the covering X, and on that annulus we put the annulus into the set N below, where the new section is that branch, equal to s). Put Z := s^{−1}(X), a closed subset of Y.

*Step 1: a neighbourhood of Z on which s follows one branch of X.* Let δ(z) > 0 be a continuous function on C ∖ B smaller than one third of the minimal distance between distinct points of X_z (X_z is finite of constant cardinality and varies continuously). Let O := {z ∈ Y : dist(s(z), X_z) < δ(z)}, an open set containing Z. Choose a smooth function g : Y → [0, ∞) with g = 0 on Z, g ≥ 1 off O, and let N := {g ≤ c} for a regular value c ∈ (0, 1) of g with c ∉ g(Z_0 ∩ Y) (Sard; g(Z_0) is finite), so that ∂N avoids Z_0. Then N is a smooth closed subsurface, Z ⊂ int N, N ⊂ O, and N ∩ A = ∅ when s(A) ∩ X = ∅ (take O disjoint from a neighbourhood of A, which is possible since dist(s(z), X_z) is bounded below on the compact annuli). On each component N_i of N the point of X_z nearest to s(z) is unique and depends continuously on z, so it is a continuous section x_i of the covering X → C ∖ B, hence holomorphic. Choose also a closed collar K_i ≅ ∂N_i × [0, 1] of N_i outside N_i, with K_i ⊂ O ∖ Z, avoiding Z_0, and let t be the collar coordinate (t = 0 on ∂N_i).

*Step 2: one branch along each collar.* For z ∈ K_i, s(z) ∉ X and s(z) is within δ(z) of x_i(z), so it lies on the punctured image of one of the small discs of Ṽ_z at the points x̃ ∈ ν^{−1}(x_i(z)). The disc is a locally constant function of z ∈ K_i, hence constant on each component of K_i. So over each collar component K there is a continuous section x̃ of X̃ with ν∘x̃ = x_i and the lift s̃ := ν^{−1}∘s (well defined, s(K) ⊂ V°) lies in the punctured disc around x̃(z).

Since K avoids Z_0, Ṽ is a smooth surface near x̃(K) and f̃ is a submersion there. The vertical normal line bundle of the curve x̃(K) in Ṽ is a complex line bundle over K (an annulus or a strip), hence trivial, so there is a smooth function w on a neighbourhood of x̃(K) in Ṽ with (f̃, w) a diffeomorphism onto a neighbourhood of K × {0} ⊂ C × C and w = 0 exactly on x̃(K). In these coordinates s̃(z) = (z, w_s(z)) with w_s continuous and nowhere zero on K.

*Step 3: the new section near ∂N.* Let ŵ be a smooth function on K with |ŵ − w_s| < |w_s|/2 (Whitney approximation); it is nowhere zero. Let β : [0, 1] → [0, 1] be smooth with β(0) = 0, all derivatives of β vanishing at 0, β > 0 on (0, 1], β = 1 on [1/3, 1]; let φ : [0, 1] → [0, 1] be smooth, 0 on [0, 1/3], 1 on [1/2, 1]. Define on K

 w(z) := (1 − φ(t)) β(t) ŵ(z) + φ(t) w_s(z).

For t ≤ 1/3 this is β(t)ŵ(z); for t ∈ [1/3, 1/2] a convex combination of ŵ and w_s, which is nonzero since |ŵ − w_s| < |w_s|/2; for t ≥ 1/2 it is w_s. So w ≠ 0 for t > 0 and w = 0 for t = 0. Define the section

 σ(z) := x_i(z) for z ∈ N_i,  σ(z) := ν(f̃, w)^{−1}(z, w(z)) for z ∈ K,  σ(z) := s(z) on Y ∖ (N ∪ K).

σ is continuous, lies in V, and equals s for t ≥ 1/2. Near ∂N_i it is smooth: the function z ↦ β(t(z))ŵ(z), extended by 0 into N_i, is smooth because β is flat at 0, and σ = ν∘(f̃, w)^{−1}(z, β(t)ŵ) on a neighbourhood of ∂N_i on both sides (on N_i this gives ν(x̃(z)) = x_i(z)); ν and the chart are smooth. On int N_i, σ = x_i is holomorphic.

*Step 4: smoothing off N.* On W := Y ∖ int N the section σ takes values in V° except on ∂N, and away from ∂N it is a continuous section of the smooth fibre bundle V° → C ∖ B (a submersion; locally trivial as a smooth bundle over the regular region by Thom–Mather applied to the strata of the compactification, as in [HG] §5). It is already smooth on a neighbourhood of the closed set A ∪ {z ∈ K : t(z) ≤ 1/3}. Smoothing a continuous section of a smooth fibre bundle relative to a closed set where it is smooth (Whitney approximation in a tubular neighbourhood of the image, fibrewise; the approximation is chosen so close that it stays in V° on {t > 1/4} and does not change σ on {t ≤ 1/4} ∪ A) gives a smooth section on W ∖ {t < 1/4} agreeing with σ on {1/4 ≤ t ≤ 1/3} and near A. Together with σ on N ∪ {t ≤ 1/3} this is a C^∞ section on Y equal to s near A. ∎

Remarks. (i) The point of fibre dimension ≤ 1 is that every change of stratum is a passage between a branch point x(z) of the fibre (a holomorphic multisection) and a curve piece, and a curve piece meets x only through finitely many disjoint punctured discs of the normalisation. A section can therefore sit exactly on x over a region N and leave it in every collar direction by a flat radial function; there are no chains of strata X ⊂ cl(Y_1) ⊂ cl(Y_2) and no junctions between transitions based at different strata. (ii) Winding numbers of s around x̃ along ∂N are absorbed by ŵ (the direction of departure is allowed to rotate), so they impose no condition.

## 3. Consequence

**Theorem 2.** For systems over Q̄[z] whose generic fibre has dimension ≤ 1:

 solvable in C^∞(C)  ⇔  (HG).

Since (HG) is decidable ([HG] Theorem 4.1), and the dimension of the generic fibre is computable, H10 over C^∞(C) with the constant z (coefficients in Q̄[z], in particular the plain language {0, 1, +, ·, z}) is decidable for systems with generic fibre of dimension ≤ 1.

*Proof.* ⇒ is [HG] Theorem 3.1. ⇐: follow the proof of [HG] Theorem 5.1. Choose holomorphic germs h_b on closed discs D̄_b with classes τ_b(c); the continuous-section construction of the package ContinuousComplexFunctionsOneVariable (§4, Sufficiency, steps 2–6), which uses only local triviality of f over C ∖ B, produces a continuous section s on Y = C ∖ ∪ D_b^½ equal to h_b on the annuli A_b = D̄_b ∖ D_b^½. Theorem 1 gives a smooth section on Y equal to h_b near smaller annuli; glue with h_b on the half discs. ∎

Combined with [HG]: Sol(C^∞) is decided by holomorphic germs at the atypical points plus the continuous (topological) transport condition, for every system of fibre dimension ≤ 1. Theorem 5.1 of [HG] (generically smooth systems, any fibre dimension) and Theorem 2 here (singular fibres allowed, fibre dimension ≤ 1) are the two unconditional cases.

## 4. What remains

- Lemma R in fibre dimension ≥ 2. The obstacle is transitions between strata that are not of minimal dimension: for X ⊂ cl(Y_1) ⊂ cl(Y_2) a section can be pushed off X into Y_1 by a flat function, but leaving Y_1 into Y_2 near the frontier of the Y_1-region requires transition maps from Y_1 that degenerate as one approaches X, and junctions where three regions X, Y_1, Y_2 meet need a two-parameter version of the transition lemma of [HG]. A controlled-tubular-neighbourhood (Mather control data) version of Step 3 is the natural route.
- C^ω: unaffected; gluing without partitions of unity is still the obstacle.

## 5. Cited, not reproved

Thom–Mather isotopy lemmas (local triviality of stratified submersions, smooth on strata); normalisation of complex surfaces (isolated singularities, local branches ↔ points of the normalisation); algebraic Sard; Whitney approximation theorem (smooth approximation of continuous maps and sections, relative version); Sard's theorem for regular values; triviality of complex line bundles over annuli and strips. Earlier repository packages: SmoothSectionsHolomorphicGermCriterion, ContinuousComplexFunctionsOneVariable.
