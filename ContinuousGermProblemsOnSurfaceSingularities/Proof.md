# Continuous germ problems at points of two-dimensional semialgebraic sets

Written proof, not independently audited.

This folder extends `ContinuousGermProblemsInThePlane` (call it "the plane folder"), which proves that H10 for germs of continuous functions at 0 ∈ R² is decidable. Here the base point is an arbitrary point p of a semialgebraic set X of local dimension ≤ 2: a cone vertex, a point where several sheets meet, a Whitney-umbrella point, a point where 2-dimensional and 1-dimensional pieces meet, and so on. The link of p in X is then a finite graph instead of a circle. Two changes to the plane argument are needed: the radial structure comes from the local conic structure theorem instead of polar coordinates, and the circle-valued triviality lemma is replaced by a graph-valued one. We also record the matching undecidability at nonsingular points of dimension ≥ 3, which gives a local dimension dichotomy for continuous germs.

## 0. Setting

- X ⊂ R^N is a semialgebraic set defined over Q (more generally over the field Q^rc of real algebraic numbers), locally closed near p, and p ∈ X is a real algebraic point with dim_p X ≤ 2 (the dimension of X ∩ B(p, ρ) for all small ρ).
- V ⊂ R^N × R^m is a closed semialgebraic set over Q^rc, for instance the zero set of P₁,…,P_s ∈ Z[x₁,…,x_N, y₁,…,y_m]. (Non-closed V: see the plane folder, Remark 4.3; the same remark applies here.)
- A *continuous germ solution at p* is a continuous map F: X ∩ U → R^m, U an open neighbourhood of p in R^N, with (x, F(x)) ∈ V for all x ∈ X ∩ U.

For X = R^n this is the germ problem at p of the dichotomy folder `RealFunctionRingsDimensionDichotomy`. The constants of the language are the integer polynomials in x₁,…,x_N, which is the usual convention there.

## 1. Inputs

**(C) Local conic structure** (Bochnak–Coste–Roy, *Real Algebraic Geometry*, Thm 9.3.6, proved via Hardt triviality of the function x ↦ |x − p|² on X). There are δ > 0 and a semialgebraic homeomorphism

  Φ: (0, δ] × L → X ∩ {0 < |x − p| ≤ δ},  |Φ(r, ℓ) − p| = r,

where L := X ∩ {|x − p| = δ} and Φ(δ, ·) is the identity of L. Hardt's theorem holds over every real closed field (Bochnak–Coste–Roy 9.3.2), so δ and Φ can be taken over Q^rc. They can be computed by enumerating candidate formulas with real algebraic parameters and checking the first-order statement "Φ is a homeomorphism of the stated form" by Tarski–Seidenberg. Since dim (X ∩ {0 < |x − p| < δ}) = 1 + dim L and dim_p X ≤ 2, L is a compact semialgebraic set of dimension ≤ 1 (possibly empty, possibly with isolated points).

**(T) Definable triviality of families of functions** (Coste, *An Introduction to O-minimal Geometry*, Thm 5.24), exactly as stated in the plane folder §1: for a semialgebraic family (X_t)_{t ∈ R^q}, a semialgebraic function f on it and finitely many semialgebraic subsets Y_i, there is a finite semialgebraic partition of R^q such that over each piece C there are homeomorphisms Φ: C × F → X_C, Ψ: C × R → C × R of the form (t, ·), with f(t, Φ_t(u)) = ψ_t(g(u)) and Φ(C × G_i) = Y_i ∩ X_C. Over Q^rc and computable, with the same caveat as in the plane folder (§6, item 1).

**(S) Continuous sections over a one-dimensional base are decidable** (dichotomy folder, Theorem 2): given a compact semialgebraic set B of dimension ≤ 1 and a semialgebraic family Z → B over Q^rc, one can decide whether Z → B has a continuous section, and if it has one it has a semialgebraic one. The dichotomy folder phrases this for real algebraic curves; Remark 4.2 below reduces a semialgebraic graph base to closed intervals of R.

**Triangulation** (Bochnak–Coste–Roy 9.2.1). There is a semialgebraic homeomorphism from L to (the polyhedron of) a finite simplicial complex K of dimension ≤ 1. Call the images of the vertices the *vertices* L⁰ ⊂ L and the images of the open 1-simplices the *edges* e. Each closed edge ē is a semialgebraic arc with two distinct endpoints, and L = L⁰ ⊔ ⨆ e.

## 2. Graph-valued triviality

Fix the triangulation. Number the vertices v₁,…,v_s and define h: L → R by h(v_i) := i, and on the closed edge with endpoints v_i, v_j by linear interpolation in the simplicial coordinate. Then h is continuous and semialgebraic, and h is injective on every closed edge ē, with h(ē) the interval between the two distinct integers attached to its endpoints.

**Lemma 2.1.** Let (Z_t)_{t ∈ R^q} be a semialgebraic family with Z_t ⊂ L × R^m, and τ_t: Z_t → L the projection. There is a finite semialgebraic partition of R^q such that for every piece C:
- (a) either every τ_t (t ∈ C) has a continuous section, or none does;
- (b) if t₀ ∈ C and s is a continuous section of τ_{t₀}, there are continuous sections s_t of τ_t (t ∈ C), s_{t₀} = s, with (t, ℓ) ↦ s_t(ℓ) continuous on C × L.

*Proof.* Apply (T) to f(t, (ℓ, y)) := h(ℓ), with the subsets Y_v := {(t, ℓ, y) : ℓ = v} (v ∈ L⁰) and Y_e := {(t, ℓ, y) : ℓ ∈ e} (e an edge). Fix a piece C and t₀ ∈ C, and suppose τ_{t₀} has a continuous section s. Put H_t := Φ_t ∘ Φ_{t₀}⁻¹: Z_{t₀} → Z_t and λ_t := ψ_t ∘ ψ_{t₀}⁻¹, a homeomorphism of R. Then

  h ∘ τ_t ∘ H_t = λ_t ∘ h ∘ τ_{t₀},  H_t(Y_{v,t₀}) = Y_{v,t},  H_t(Y_{e,t₀}) = Y_{e,t},

and (t, z) ↦ H_t(z), (t, z) ↦ H_t⁻¹(z), (t, c) ↦ λ_t^{±1}(c) are continuous (they are Φ, Φ⁻¹, Ψ, Ψ⁻¹ composed with fixed maps).

*Vertices are fixed.* Since s exists, every Y_{v,t₀} is non-empty. On Y_v the function h ∘ τ is the constant h(v), and H_t maps Y_{v,t₀} into Y_{v,t}, so λ_t(h(v)) = h(v) for every vertex v and every t ∈ C.

*The base homeomorphism.* Let e be an edge with endpoints v ≠ w. λ_t is a homeomorphism of R fixing the distinct numbers h(v), h(w), so it maps the closed interval I_e := h(ē) onto itself. Define κ_t on ē by κ_t := (h|_ē)⁻¹ ∘ λ_t ∘ h|_ē, and κ_t := id on L⁰. On each closed edge κ_t is a homeomorphism fixing both endpoints, the definitions agree at the vertices, and L is the union of finitely many closed edges and isolated vertices; so κ_t is a homeomorphism of L. By the pasting lemma over the finitely many closed sets C × ē, (t, ℓ) ↦ κ_t(ℓ) and (t, ℓ) ↦ κ_t⁻¹(ℓ) are continuous.

*Compatibility.* τ_t ∘ H_t = κ_t ∘ τ_{t₀}. For z ∈ Y_{v,t₀}, both sides equal v. For z ∈ Y_{e,t₀} with τ_{t₀}(z) = ℓ ∈ e: H_t(z) ∈ Y_{e,t}, so τ_t(H_t(z)) ∈ e, and h(τ_t(H_t(z))) = λ_t(h(ℓ)). As h is injective on ē, τ_t(H_t(z)) = (h|_ē)⁻¹(λ_t(h(ℓ))) = κ_t(ℓ).

*Transport.* s_t := H_t ∘ s ∘ κ_t⁻¹ satisfies τ_t ∘ s_t = κ_t ∘ τ_{t₀} ∘ s ∘ κ_t⁻¹ = id, and it is jointly continuous. This proves (b), and (a) follows because t₀ ∈ C was arbitrary. ∎

Compared with the circle version in the plane folder, no surjectivity argument is needed: the existence of a section already makes every vertex fibre non-empty, and that pins λ_t at the integers h(v).

## 3. The tube set

For y₀ ∈ R^m, ε > 0 and r ∈ (0, δ] put

  Z(y₀, ε, r) := {(ℓ, y) ∈ L × R^m : (Φ(r, ℓ), y) ∈ V, |y − y₀| ≤ ε},

a semialgebraic family over Q^rc with parameter t = (y₀, ε, r) (empty for parameters outside the range), and

  S := {(y₀, ε, r) : ε > 0, 0 < r ≤ δ, Z(y₀, ε, r) → L has a continuous section}.

**Lemma 3.1.** S is semialgebraic, and a formula defining it is computable from (X, p, V).

*Proof.* As in the plane folder, Lemma 2.1: compute δ, Φ (input C), a triangulation of L, and a partition as in Lemma 2.1 above (search over real algebraic candidates, verified by Tarski–Seidenberg). By Lemma 2.1(a), S is a union of pieces. For each piece choose a real algebraic point and decide section existence there by (S). ∎

## 4. Main theorem

**Theorem A.** V has a continuous germ solution at p if and only if there is y₀ with (p, y₀) ∈ V such that

  (L) ∃ ε₀ > 0 ∀ ε ∈ (0, ε₀) ∃ η > 0 ∀ r ∈ (0, η): (y₀, ε, r) ∈ S.

*Proof of ⇒.* Let F be a solution on X ∩ U and y₀ := F(p). Then (p, y₀) ∈ V (if p is isolated in X, L = ∅, every Z → L has the empty section, and (L) is trivially true). Given ε > 0, continuity gives η ∈ (0, δ] with X ∩ B(p, η) ⊂ U and |F(x) − y₀| ≤ ε there. For r < η, ℓ ↦ (ℓ, F(Φ(r, ℓ))) is a continuous section of Z(y₀, ε, r) → L.

*Proof of ⇐.* Fix y₀ with (p, y₀) ∈ V and (L). Apply Lemma 2.1 to the two-parameter family (ε, r) ↦ Z(y₀, ε, r). Take a cylindrical decomposition of the (ε, r)-plane, ε first, adapted to the pieces and to the line r = 0. As in the plane folder there are ε₁ > 0 and a continuous semialgebraic ξ: (0, ε₁) → (0, δ] such that the band W := {0 < ε < ε₁, 0 < r < ξ(ε)} is a cell contained in one piece. By (L), W meets S, so by Lemma 2.1(a) every Z(y₀, ε, r) with (ε, r) ∈ W has a section.

Take the path γ(t) = (ε(t), r(t)) ∈ W, t ∈ (0, 1], with ε(t) = tε₁/2 and r(t) = (t/2)·min{ξ(ε(u)) : u ∈ [t, 1]}. Exactly as in the plane folder, r is continuous and strictly increasing with r(t) → 0. By Lemma 2.1(b) there are sections s_t(ℓ) = (ℓ, G(t, ℓ)) of Z(y₀, γ(t)) → L, with G continuous on (0, 1] × L.

Define F on X ∩ B̄(p, r(1)) by F(p) := y₀ and, for x ≠ p, writing Φ⁻¹(x) = (|x − p|, ℓ(x)),

  F(x) := G(r⁻¹(|x − p|), ℓ(x)).

Off p, F is continuous (Φ⁻¹ and r⁻¹ are continuous) and (x, F(x)) = (Φ(r(t), ℓ), G(t, ℓ)) ∈ V by definition of Z. At p, (p, y₀) ∈ V, and |F(x) − y₀| ≤ ε(r⁻¹(|x − p|)) → 0 as x → p. So F is a continuous germ solution. ∎

**Theorem B (decidability).** Let X ⊂ R^N be semialgebraic over Q^rc and p ∈ X a real algebraic point with dim_p X ≤ 2. Then H10 for germs at p of continuous functions on X is decidable: given polynomial equations over Z[x, y] (more generally a closed semialgebraic V over Q^rc), one can decide whether a continuous germ solution at p exists.

*Proof.* Compute S (Lemma 3.1). By Theorem A, solvability is the first-order sentence ∃y₀ [(p, y₀) ∈ V ∧ (L)], decided by Tarski–Seidenberg. ∎

The algorithm is uniform in (X, p, V): all three are inputs.

**Corollary C (semialgebraic witnesses).** If a continuous germ solution exists, a semialgebraic one exists. (Φ, the trivialisations of (T), the section given by (S), ξ and the path are semialgebraic; y₀ can be chosen real algebraic.)

**Corollary D (local dimension dichotomy for continuous germs).** Let X ⊂ R^N be a real algebraic set defined over Q and p ∈ X a rational point.
1. If dim_p X ≤ 2, H10 for continuous germs at p is decidable (Theorem B).
2. If p is a nonsingular point of X and dim_p X = d ≥ 3, H10 for C^k germs at p is undecidable for every 0 ≤ k < ∞. One computable family of systems works.

*Proof of 2.* Choose a linear map π: R^N → R^d with integer matrix whose restriction to the tangent space T_pX is an isomorphism (the condition is a non-vanishing determinant, so integer choices exist). By the Nash inverse function theorem, π restricts to a Nash diffeomorphism from X ∩ U onto an open neighbourhood U′ of q := π(p) ∈ Q^d, for a suitable neighbourhood U of p. Composition with π is a bijection between C^k germs at q on R^d and C^k germs at p on X (for every reasonable definition of C^k functions on X at a nonsingular point: restrictions of ambient C^k functions and intrinsic C^k functions agree there). The dichotomy folder's Theorem 8 gives a computable family of systems Σ_w(u, y) = 0 over Z[u, y], u ∈ R^d, whose C^k germ solvability at 0 is undecidable (d ≥ 3; for d > 3 by its own reduction). Translate to q: Σ_w(u − q, y) has rational coefficients; multiply by a common denominator. Substituting u = π(x) gives systems over Z[x, y]. A germ F at q solves the translated system iff F ∘ π solves the substituted system on X at p. ∎

So, for continuous germs at nonsingular points, the dividing line is between local dimension 2 and 3, and on the decidable side singular points cost nothing.

## 5. Remarks

**5.1 What dim ≤ 2 is used for.** Only through dim L ≤ 1: function-family triviality (T) handles one-dimensional targets, and sections over one-dimensional bases are decidable (S). Theorem A, with Lemma 2.1(a) as a hypothesis, holds in every dimension; for dim_p X ≥ 3 the analogue of Lemma 2.1 fails (families of maps to a 2-dimensional target need not be generically trivial, Coste loc. cit. after Cor. 5.27), and section problems over the link are undecidable.

**5.2 Graph bases in (S).** If one only wants to cite decidability of continuous sections over closed intervals of R: a section of Z → L is a choice of points z_v ∈ Z_v (v ∈ L⁰) and, for each closed edge ē ≅ [0, 1] (semialgebraic parametrisation), a section over [0, 1] with prescribed end values. For fixed e, apply Lemma 2.1 with L replaced by [0, 1] (vertices 0, 1; h the identity) to the family, parametrised by (z_v, z_w) ∈ Z_v × Z_w, of sets Z_ē ∖ ((Z_v ∖ {z_v}) ∪ (Z_w ∖ {z_w})). So the set E_e of admissible end pairs is semialgebraic and computable from interval instances. Existence of a compatible choice (z_v) with (z_v, z_w) ∈ E_e for all edges is a first-order sentence.

**5.3 Mixed dimension.** Points where X has 2-dimensional and 1-dimensional pieces, or isolated points, are covered: the link is then a graph with isolated vertices, which Lemma 2.1 allows. For dim_p X ≤ 1 the result recovers the C⁰ germ case of curves.

## 6. Weakest steps

1. As in the plane folder, computability uses (T) over Q^rc; the semialgebraicity of S needs only the real version.
2. The computability of the conic structure map Φ: existence over Q^rc is Hardt over a real closed field; the search terminates because the verification is first-order.
3. (S) for semialgebraic families over a compact one-dimensional base is cited from the dichotomy folder (with the reduction 5.2 to intervals).
4. Corollary D(2) relies on the dichotomy folder's Theorem 8 and on the equality of C^k function notions at nonsingular points.

## 7. References

- J. Bochnak, M. Coste, M.-F. Roy, *Real Algebraic Geometry*, Springer 1998: 9.2.1 (triangulation), 9.3.2 (Hardt over real closed fields), 9.3.6 (local conic structure), Ch. 2 (Tarski–Seidenberg, cylindrical decomposition).
- M. Coste, *An Introduction to O-minimal Geometry*, Pisa 2000, Thm 5.24.
- R. Hardt, Semi-algebraic local-triviality in semi-algebraic mappings, Amer. J. Math. 102 (1980).
- Earlier packages in this series: `RealFunctionRingsDimensionDichotomy` (Theorems 2 and 8), `ContinuousGermProblemsInThePlane`.
