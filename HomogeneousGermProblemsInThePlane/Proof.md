# Weighted homogeneous germ problems: reduction to the link, and decidability in the plane

Written proof, not independently audited.

This folder continues `RealFunctionRingsDimensionDichotomy` ("the dichotomy folder") and `AnalyticNashSingularCurvesAndRigidGerms`. The dichotomy folder proves that H10 for C^k germs at 0 ∈ Rⁿ (0 ≤ k < ∞) is undecidable for n ≥ 3 (its Theorem 8, a homogeneous cone construction) and leaves n = 2 open. The rigid-germs folder settles systems with generically finite fibres. Here we settle a second class in n = 2: systems invariant under a positively weighted scaling. This is the class that contains Theorem 8's family.

## 0. Setting

A system is P(x, y) = 0 with P = (P₁,…,P_s), P_σ ∈ Z[x₁,…,x_n, y₁,…,y_m]. V := {(x, y) ∈ Rⁿ × R^m : P(x, y) = 0}. A C^k germ solution is a C^k map F on a neighbourhood U of 0 with (x, F(x)) ∈ V for all x ∈ U.

**Weights.** Fix integers a₁,…,a_n > 0 and b₁,…,b_m > 0. For λ > 0 put
  λ·x := (λ^{a₁}x₁,…,λ^{a_n}x_n),  λ⋆y := (λ^{b₁}y₁,…,λ^{b_m}y_m).
The system is *weighted homogeneous* if each P_σ satisfies P_σ(λ·x, λ⋆y) = λ^{c_σ}P_σ(x, y) for some integer c_σ. More generally, V is *scaling invariant* if (x, y) ∈ V ⇒ (λ·x, λ⋆y) ∈ V for all λ > 0. Weighted homogeneous systems have scaling-invariant V.

**Weighted sphere.** Let L := lcm(a₁,…,a_n), N(x) := Σ_i x_i^{2L/a_i}. Then N(λ·x) = λ^{2L}N(x), N > 0 off 0. Put Σ_w := {N = 1}.

**Lemma 0.1.**
- (a) Σ_w is a compact nonsingular real algebraic hypersurface defined over Q.
- (b) The map Rⁿ ∖ 0 → (0, ∞) × Σ_w, x ↦ (λ(x), θ(x)) with λ(x) := N(x)^{1/(2L)} and θ(x) := λ(x)^{−1}·x, is a Nash diffeomorphism with inverse (λ, θ) ↦ λ·θ.
- (c) λ is continuous on Rⁿ, λ⁻¹(0) = {0}, and the sets {λ < ρ} form a neighbourhood basis of 0.
- (d) For n = 2, Σ_w is a smooth compact connected curve (a topological circle).

*Proof.* (a) N is a sum of even powers, so Σ_w is closed and bounded. Euler's identity for weighted homogeneous functions gives Σ_i a_i x_i ∂_iN = 2L·N, which is 2L ≠ 0 on Σ_w. So dN ≠ 0 there.
(b) For x ≠ 0, t ↦ N(t·x) = t^{2L}N(x) is strictly increasing from 0 to ∞, so the orbit {t·x : t > 0} meets Σ_w exactly once, at t = λ(x)^{−1}. Both maps are Nash and inverse to each other.
(c) λ is continuous and vanishes only at 0. The sublevel sets {N ≤ ρ^{2L}} are compact and shrink to {0}.
(d) By (b), Σ_w is homeomorphic to the quotient of R² ∖ 0 by the scaling, which is homeomorphic to the Euclidean circle (each orbit meets the unit circle once, by the same monotonicity argument for |t·x|²). ∎

**Lemma 0.2.** If V is scaling invariant, closed, and V ∩ (Σ_w × R^m) ≠ ∅, then (0, 0) ∈ V. In particular, if a weighted homogeneous system has a solution over one point of Σ_w, every non-constant P_σ vanishes at (0, 0), and every constant P_σ is 0.

*Proof.* If (θ, y) ∈ V, then (λ·θ, λ⋆y) ∈ V tends to (0, 0) as λ → 0, because all weights are positive. V is closed. For the second sentence: a constant P_σ must vanish at a point of V, so it is 0. ∎

**Lemma 0.3 (removable point).** Let f be continuous on an open U ∋ 0 in Rⁿ and C^k on U ∖ 0. If every ∂^αf with |α| ≤ k has a limit at 0, then f ∈ C^k(U).

*Proof.* Induction on k; k = 0 is the hypothesis. For k ≥ 1 and each coordinate direction e_l: for small t ≠ 0, the segment from 0 to te_l meets 0 only at its endpoint, f is continuous on it and C¹ on the rest, with ∂_lf bounded there. So f(te_l) − f(0) = ∫₀ᵗ ∂_lf(se_l) ds, and dividing by t shows that ∂_lf(0) exists and equals lim_{x→0} ∂_lf(x). So ∂_lf is continuous on U. Apply the induction hypothesis to each ∂_lf (orders ≤ k − 1). ∎

## 1. Theorem A: reduction to the link

**Theorem A.** Let V be scaling invariant for positive weights (a, b), and let 0 ≤ k < ∞.
1. If the system has a C^k germ solution at 0, it has a C^k solution on Σ_w, i.e. a C^k map G: Σ_w → R^m with (θ, G(θ)) ∈ V for all θ ∈ Σ_w. (No condition on the weights.)
2. Conversely, assume b_j > k·a_i for all i, j (for k = 0 this is automatic). If the system has a C^k solution G on Σ_w, then F(x) := λ(x)⋆G(θ(x)) for x ≠ 0, F(0) := 0, is a C^k solution on all of Rⁿ, and F(μ·x) = μ⋆F(x).

*Proof.*
1. Let F be a C^k solution on U ∋ 0. By Lemma 0.1(c) choose ρ > 0 with {λ ≤ ρ} ⊂ U. Put G(θ) := ρ^{−1}⋆F(ρ·θ). The map θ ↦ ρ·θ is linear, so G is C^k on Σ_w. Since (ρ·θ, F(ρ·θ)) ∈ V, scaling invariance with factor ρ^{−1} gives (θ, G(θ)) ∈ V.
2. *Equation.* For x ≠ 0: (θ(x), G(θ(x))) ∈ V; scaling by λ(x) gives (x, F(x)) ∈ V. At 0, (0, 0) ∈ V by Lemma 0.2.
   *Regularity off 0.* θ is a Nash map Rⁿ ∖ 0 → Σ_w and λ is Nash and positive there (Lemma 0.1(b)), so F is C^k on Rⁿ ∖ 0.
   *Homogeneity of derivatives.* F_j(μ·x) = μ^{b_j}F_j(x). Differentiating in x_l gives μ^{a_l}(∂_lF_j)(μ·x) = μ^{b_j}∂_lF_j(x). By induction, for |α| ≤ k,
     (∂^αF_j)(μ·x) = μ^{b_j − ⟨α, a⟩}(∂^αF_j)(x),  with b_j − ⟨α, a⟩ ≥ b_j − k·max_i a_i > 0.
   *Limits at 0.* Put x = λ(x)·θ(x). Then |∂^αF_j(x)| = λ(x)^{b_j − ⟨α,a⟩}|∂^αF_j(θ(x))| ≤ λ(x)^{b_j − ⟨α,a⟩}·max_{Σ_w}|∂^αF_j|, which tends to 0 as x → 0. (The maximum is finite because Σ_w is compact and ∂^αF_j is continuous on Rⁿ ∖ 0.) For α = 0 this is continuity of F at 0 with F(0) = 0.
   By Lemma 0.3, F ∈ C^k(Rⁿ). ∎

So for these systems the germ problem at 0 is the same as H10 for C^k functions on the (n − 1)-dimensional manifold Σ_w, with the same system restricted to Σ_w.

## 2. Theorem B: decidability in the plane

**Theorem B.** Let n = 2 and 0 ≤ k < ∞. Consider systems over Z[x₁, x₂] that are weighted homogeneous for some positive integer weights (a, b) with b_j > k·a_i for all i, j. For these systems, existence of a C^k germ solution at 0 is decidable.

*Proof.*
1. *Finding weights.* For a given system, the admissible (a, b, c) are the rational solutions of finitely many linear equations (every monomial of P_σ has weight c_σ) and strict linear inequalities (a_i > 0, b_j > k·a_i). Feasibility of such a system is decidable by exact linear programming (Fourier–Motzkin). A rational solution can be scaled to an integer one. Germ solvability does not depend on which admissible weights are used, so any one will do.
2. *Constants.* If some P_σ is a non-zero constant, there is no solution on either side. Drop the zero ones.
3. *Reduction.* By Theorem A, a C^k germ solution exists iff the restricted system has a solution in C^k(Σ_w). By Lemma 0.1, Σ_w is a compact nonsingular real algebraic curve defined over Q.
4. *The curve problem.* For k = 0 this is decidable by Theorem 2 of the dichotomy folder (continuous sections over a real algebraic curve: a finite constraint problem on a graph). For 1 ≤ k < ∞ it is decidable by Theorem 3 there (all classes on nonsingular real algebraic curves). On a compact nonsingular curve, the intrinsic C^k functions coincide with restrictions of C^k functions on R² (dichotomy folder §1), so the rings agree. ∎

The same proof works for any scaling-invariant V with prescribed weights: then invariance is a first-order sentence (the weights are fixed integers), checked by Tarski–Seidenberg.

## 3. Consequences

**Corollary C (dichotomy inside the homogeneous class).** Fix 0 ≤ k < ∞ and restrict to systems that are weighted homogeneous with positive weights satisfying b_j > k·a_i.
- n ≤ 2: germ solvability is decidable (Theorem B; n = 1 is immediate, since Σ_w is two points).
- n ≥ 3: germ solvability is undecidable.

*Proof of the second item.* The family Γ_w of the dichotomy folder's Theorem 8 is in this class. Its unknowns are F (6 components), H and Q, with x weight 1, F weight M, H weight L = k + 1 and Q weight M − 2. Check:
- g_h(F)·H² has weight E·M + 2L (g_h is homogeneous of degree E), and (x₁² + x₂² + x₃²)^{(EM+2L)/2} has the same weight;
- D_wF − P̃_w has weight M (P_w is homogeneous of degree M), and (x₃² − x₁² − x₂²)·Q has weight 2 + (M − 2) = M.

The weight conditions hold: L = k + 1 > k, and M ≥ k + 3 gives M − 2 > k. Theorem 8 then gives undecidability for n = 3, and for n > 3 by its own reduction. ∎

By Theorem A, Theorem 8 is in effect H10 on the weighted 2-sphere, where the dichotomy folder's Theorem 1 (dim ≥ 2 undecidable) applies. In the plane the link is a curve, and curves are decidable.

**Corollary D (what an undecidable plane family must look like).** Let u ↦ Π_u be a computable family of systems over Z[x₁, x₂] whose C⁰ germ solvability is undecidable. Then the members that are weighted homogeneous for some positive weights form a decidable subfamily on which solvability is decidable. So any undecidability must come from the non-homogeneous members. In particular, the homogeneous cone construction does not transfer to n = 2.

**Proposition E (the weight condition is needed for k ≥ 1).** The system y² = x₁² + x₂² (weights a = (1, 1), b = 1, so b ≤ 1·max a) has the C^∞ solution y ≡ 1 on the unit circle Σ_w, but no C¹ germ solution at 0.

*Proof.* Let y be a continuous solution near 0. Off 0, y/|x| takes values in {±1} and is continuous on the connected punctured disc, so y = ε|x| with fixed ε ∈ {±1}. Then t ↦ y(t, 0) = ε|t| is not differentiable at 0. ∎

## 4. Why the general plane problem stays open

For a general system, Hardt's theorem trivialises V over each open sector of a conic stratification of the base near 0. A section over the punctured disc is then a continuous family, in r ∈ (0, δ), of sections over the circles S_r. Deciding existence needs:
- a trivialisation of this family in r that is compatible with the projection to S_r. This is a triviality statement for a one-parameter family of maps with one-dimensional target, of second-isotopy-lemma type;
- control of the limits at the apex.

For weighted homogeneous systems, the scaling λ·x supplies both: it is an exact trivialisation, and positive weights force convergence to 0. That is Theorem A.

**A method no-go.** Encodings in the style of the undecidable side need a disc avoiding 0 whose boundary loop is forced while its interior is free. After a conic homeomorphism of the base, every constraint region near 0 is a union of sectors and arcs. A disc avoiding 0 whose boundary lies in a union of sectors lies inside it, because every ray through the disc leaves it through the boundary. Over each sector the family is a product, so boundary and interior see the same fibres. Scaling fibres towards the apex, as in the n = 3 construction, removes the apex constraint but leaves an annulus, not a disc. This is a no-go for a method, not a theorem about all systems.

## 5. Inputs

- The dichotomy folder (`RealFunctionRingsDimensionDichotomy`): Theorem 2 (C⁰ sections over real algebraic curves, decidable), Theorem 3 (all classes on nonsingular real algebraic curves, decidable), §1 (ring definitions on curves), Theorem 8 (undecidability of C^k germs, n ≥ 3).
- Tarski–Seidenberg; exact linear programming (Fourier–Motzkin elimination).
- Hardt triviality and local conic structure (Bochnak–Coste–Roy, *Real Algebraic Geometry*, 9.3.2 and 9.3.6), used only in §4.

## 6. Weakest steps

1. For k ≥ 1, Theorem B inherits the written-proof status of the dichotomy folder's Theorem 3.
2. Lemma 0.1(d) and the identification of intrinsic C^k functions on Σ_w with restrictions are standard (tubular neighbourhood of a compact smooth curve). They are stated, not reproved.
