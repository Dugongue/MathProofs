# Continuous germ problems at a point of the plane are decidable

Written proof, not independently audited.

This folder continues `RealFunctionRingsDimensionDichotomy` ("the dichotomy folder") and `HomogeneousGermProblemsInThePlane`. The dichotomy folder proves that H10 for C^k germs at 0 ∈ Rⁿ is undecidable for n ≥ 3 (its Theorem 8) and leaves n = 2 open. `HomogeneousGermProblemsInThePlane` settles the weighted homogeneous systems in n = 2 and names the missing ingredient for the general case: a triviality statement in the radius r for the family of maps V ∩ π⁻¹(S_r) → S_r, compatible with limits at the apex. Here we supply it for k = 0, using the definable triviality theorem for families of *functions* (one-dimensional target), and the apex limit is handled by a second parameter, the radius of a tube around the limit value.

## 0. Setting

V ⊂ R² × R^m is a semialgebraic set defined over Q (for instance the zero set of P₁,…,P_s ∈ Z[x₁,x₂,y₁,…,y_m]; inequalities and real algebraic constants are allowed). π: V → R² is the projection. A *continuous germ solution* is a continuous map F: U → R^m on a neighbourhood U of 0 with (x, F(x)) ∈ V for all x ∈ U. We assume V is closed in R² × R^m (true for zero sets; in general replace "closed" below by working inside the closure, see Remark 4.3).

For y₀ ∈ R^m, ε > 0, r > 0 put

  X(y₀, ε, r) := {(θ, y) ∈ S¹ × R^m : (rθ, y) ∈ V, |y − y₀| ≤ ε},  τ: X(y₀, ε, r) → S¹ the projection.

Here S¹ ⊂ R² is the unit circle and rθ ∈ R² is the point of the circle of radius r in direction θ. X(y₀,ε,r) is compact, and (y₀, ε, r) ↦ X(y₀, ε, r) is a semialgebraic family over Q parametrised by R^{m+2}. Put

  S := {(y₀, ε, r) : ε > 0, r > 0, and τ: X(y₀, ε, r) → S¹ has a continuous section}.

## 1. Input: triviality of families of functions

**Theorem T (definable triviality of families of functions; Coste, *An Introduction to O-minimal Geometry*, Thm 5.24).** Let f: X → R be a semialgebraic function on a semialgebraic family X ⊂ R^p × R^N parametrised by t ∈ R^p, and Y₁,…,Y_l ⊂ X semialgebraic. There is a finite partition of R^p into semialgebraic sets C₁,…,C_q such that over each C = C_j there are a semialgebraic set F, a semialgebraic function g: F → R, semialgebraic subsets G₁,…,G_l ⊂ F, and semialgebraic homeomorphisms

  Φ: C × F → X_C, Φ(t, u) = (t, Φ_t(u)),  Ψ: C × R → C × R, Ψ(t, c) = (t, ψ_t(c)),

with f(t, Φ_t(u)) = ψ_t(g(u)) and Φ(C × G_i) = Y_i ∩ X_C.

The theorem is stated for o-minimal expansions of R; semialgebraic sets form one. The analogous statement for families of maps with two-dimensional target is false (Coste, loc. cit., after Cor. 5.27). That is exactly why the plane is different from Rⁿ, n ≥ 3, where the link S^{n−1} has dimension ≥ 2.

**Lemma 1.1 (circle-valued version).** Let X ⊂ R^p × (S¹ × R^m) be a semialgebraic family of compact sets and τ_t: X_t → S¹ the projection. There is a finite semialgebraic partition of R^p such that for each piece C and each t₀ ∈ C there are homeomorphisms H_t: X_{t₀} → X_t and κ_t: S¹ → S¹ (t ∈ C) with τ_t ∘ H_t = κ_t ∘ τ_{t₀}, such that (t, z) ↦ H_t(z), (t, z) ↦ H_t⁻¹(z) (on the appropriate total spaces), (t, θ) ↦ κ_t(θ) and (t, θ) ↦ κ_t⁻¹(θ) are continuous. In particular:
- (a) on each piece, either every τ_t has a continuous section or none does;
- (b) if s is a continuous section of τ_{t₀}, then s_t := H_t ∘ s ∘ κ_t⁻¹ is a continuous section of τ_t, and (t, θ) ↦ s_t(θ) is continuous on C × S¹.

*Proof.* Apply Theorem T to f(t, θ, y) := cos θ (θ = (cos θ, sin θ) ∈ S¹), with Y_+ = {sin θ > 0}, Y_− = {sin θ < 0}, Y_0 = {sin θ = 0}. Fix a piece C and t₀ ∈ C, put H_t := Φ_t ∘ Φ_{t₀}⁻¹ and λ_t := ψ_t ∘ ψ_{t₀}⁻¹, a homeomorphism of R. Then cos ∘ H_t = λ_t ∘ cos on X_{t₀}, and H_t maps Y_{±,t₀}, Y_{0,t₀} onto Y_{±,t}, Y_{0,t}.

First suppose τ_{t₀} is surjective. Then Y_{0,t₀} contains points with cos = 1 and with cos = −1. Their images lie in Y_{0,t}, where cos ∈ {±1}, and λ_t is injective, so {λ_t(1), λ_t(−1)} = {1, −1}. Hence λ_t maps [−1, 1] onto [−1, 1]. Define κ_t(θ) as the point θ′ ∈ S¹ with cos θ′ = λ_t(cos θ) and sign(sin θ′) = sign(sin θ). This is well defined, it is a homeomorphism of S¹ (on each closed half-circle it is arccos ∘ λ_t ∘ cos, and the two halves agree at ±1), and it is jointly continuous in (t, θ) because Ψ is a homeomorphism of C × R. For z = (θ, y) ∈ X_{t₀}, H_t(z) has cosine λ_t(cos θ) and the same sign of sine, so τ_t(H_t(z)) = κ_t(θ). The joint continuity of H_t and H_t⁻¹ is that of Φ and Φ⁻¹.

The same argument with any t₁ ∈ C in place of t₀ shows that if one τ_{t₁} on C is surjective then all are. If none is, none has a section. This gives (a) in both cases. For (b), τ_t(H_t(s(κ_t⁻¹θ))) = κ_t(τ_{t₀}(s(κ_t⁻¹θ))) = κ_t(κ_t⁻¹θ) = θ, and joint continuity follows from that of H and κ⁻¹. ∎

## 2. S is a computable semialgebraic set

**Lemma 2.1.** S is semialgebraic, and a quantifier-free formula over Q defining S can be computed from V.

*Proof.* Apply Lemma 1.1 to the family X(y₀, ε, r) over the parameter t = (y₀, ε, r) ∈ R^{m+2} (put X_t = ∅ when ε ≤ 0 or r ≤ 0). By (a), S is a union of pieces of the partition, hence semialgebraic.

*Computing it.* Theorem T holds over the real closed field Q^rc of real algebraic numbers (Hardt's theorem and its proof are valid over any real closed field), so for a family defined over Q there are a partition and trivialisations defined over Q^rc. Enumerate candidate data (pieces C_j, sets F_j, functions g_j, subsets G_{ij}, maps Φ_j, Ψ_j given by formulas with real algebraic parameters). For a candidate, the statements "the C_j partition R^{m+2}", "Φ_j and Ψ_j are homeomorphisms of the stated form", "f ∘ Φ_j = Ψ_j ∘ (Id × g_j)" and "Φ_j(C_j × G_{ij}) = Y_i ∩ X_{C_j}" are first-order (continuity of a semialgebraic map is first-order). Tarski–Seidenberg decides them, so the search terminates with valid data. On each piece C_j compute a real algebraic point t_j (Tarski) and decide whether τ_{t_j} has a continuous section by Theorem 2 of the dichotomy folder (the base S¹ is a nonsingular real algebraic curve over Q and X_{t_j} is semialgebraic with real algebraic parameters). By Lemma 1.1(a), S is the union of the C_j with a positive answer. ∎

## 3. The main theorem

**Theorem A (characterisation).** V has a continuous germ solution at 0 if and only if there is y₀ with (0, y₀) ∈ V such that

  (L) ∃ ε₀ > 0 ∀ ε ∈ (0, ε₀) ∃ η > 0 ∀ r ∈ (0, η): (y₀, ε, r) ∈ S.

*Proof of ⇒.* Let F be a continuous germ solution and y₀ := F(0). Then (0, y₀) ∈ V. Let ε > 0. By continuity there is η > 0 with |F(x) − y₀| ≤ ε for |x| < η. For r ∈ (0, η), θ ↦ (θ, F(rθ)) is a continuous section of X(y₀, ε, r) → S¹. So (L) holds, with any ε₀.

*Proof of ⇐.* Fix y₀ with (0, y₀) ∈ V and (L). Apply Lemma 1.1 to the two-parameter family t = (ε, r) ↦ X(y₀, ε, r) (y₀ fixed). Take a cylindrical decomposition of the (ε, r)-plane, ε first, adapted to the pieces of that partition and to the line {r = 0}. Over the first ε-interval (0, ε₁) (with ε₁ > 0 small) the cells are graphs and bands of continuous semialgebraic functions of ε. Since the line {r = 0} is a union of cells, there is a continuous semialgebraic ξ: (0, ε₁) → (0, ∞) such that the band

  W := {(ε, r) : 0 < ε < ε₁, 0 < r < ξ(ε)}

is a cell. W is connected and lies in a single piece, so Lemma 1.1 applies on W.

*W meets S.* Choose ε ∈ (0, min(ε₀, ε₁)), let η be as in (L), and r ∈ (0, min(η, ξ(ε))). Then (ε, r) ∈ W and (y₀, ε, r) ∈ S.

*A path into the apex.* For t ∈ (0, 1] put ε(t) := tε₁/2 and

  r(t) := (t/2)·min{ξ(ε(s)) : s ∈ [t, 1]}.

The minimum is positive (ξ is continuous and positive on the compact interval [tε₁/2, ε₁/2]) and non-decreasing in t, so r is continuous and strictly increasing, r(t) → 0 as t → 0, and 0 < r(t) < ξ(ε(t)). Thus γ(t) := (ε(t), r(t)) ∈ W.

*Transport.* By Lemma 1.1(a) on W, X(y₀, γ(1)) → S¹ has a continuous section s. By Lemma 1.1(b) (with t₀ = γ(1)), s_t := H_{γ(t)} ∘ s ∘ κ_{γ(t)}⁻¹ is a section of X(y₀, γ(t)) → S¹, jointly continuous in (t, θ) ∈ (0, 1] × S¹. Write s_t(θ) = (θ, G(t, θ)).

*The solution.* Since r: (0, 1] → (0, r(1)] is a homeomorphism, F(x) := G(r⁻¹(|x|), x/|x|) for 0 < |x| ≤ r(1), F(0) := y₀, defines a map on the closed disc of radius r(1), continuous off 0. For x ≠ 0, (x, F(x)) ∈ V by definition of X, and |F(x) − y₀| ≤ ε(r⁻¹(|x|)) → 0 as x → 0. So F is continuous at 0, and (0, F(0)) = (0, y₀) ∈ V. F is a continuous germ solution. ∎

**Theorem B (decidability).** H10 for germs at 0 ∈ R² of continuous functions is decidable: given polynomial equations (more generally a semialgebraic V over Q, closed), one can decide whether a continuous germ solution exists.

*Proof.* By Lemma 2.1 compute a formula for S. By Theorem A, solvability is equivalent to the first-order sentence

  ∃ y₀ [ (0, y₀) ∈ V ∧ ∃ ε₀ > 0 ∀ ε ∈ (0, ε₀) ∃ η > 0 ∀ r ∈ (0, η) : (y₀, ε, r) ∈ S ],

which Tarski–Seidenberg decides. ∎

**Corollary C (semialgebraic witnesses).** If a continuous germ solution exists, a semialgebraic one exists.

*Proof.* In the proof of ⇐ take y₀ real algebraic (the set of admissible y₀ is semialgebraic over Q and non-empty). Theorem T provides semialgebraic Φ, Ψ, so H, κ are semialgebraic; Theorem 2 of the dichotomy folder provides a semialgebraic section s; ξ, ε(t) and r(t) are semialgebraic (r(t) is defined by a first-order formula from ξ). So F is semialgebraic. ∎

**Corollary D (dichotomy for continuous germs).** H10 for germs at 0 ∈ Rⁿ of continuous functions is decidable for n ≤ 2 and undecidable for n ≥ 3 (dichotomy folder, Theorem 8, case k = 0).

## 4. Remarks

**4.1 Where dimension two enters.** The proof uses two facts about the link S¹ of 0 ∈ R²: continuous sections over a curve are decided by a finite constraint problem (dichotomy folder, Theorem 2), and families of maps to a one-dimensional target are generically trivial (Theorem T). For n ≥ 3 the link is S^{n−1}; sections over it are undecidable (dichotomy folder, Theorem 1), and families of maps to a target of dimension ≥ 2 need not be generically trivial. Theorem A itself (with S^{n−1} in place of S¹) remains true in the direction ⇒ for every n.

**4.2 Why the tube parameter is needed.** Triviality in r alone (for X(·, r) with no ε) transports sections between radii but says nothing about the limit as r → 0: the transported values can wander in the fibre. Shrinking the tube |y − y₀| ≤ ε along the path, with r ≪ ε, forces convergence. The band W, adjacent to the half-axis {r = 0, ε > 0}, is the region "r small compared with ε" in which a single trivialisation is available.

**4.3 Non-closed V.** If V is not closed, a solution must avoid the frontier. The proof of ⇐ uses closedness only to know (0, y₀) ∈ V; this is part of the condition anyway, and X(y₀, ε, r) is then a semialgebraic family of possibly non-compact sets. Theorem T and Theorem 2 of the dichotomy folder do not need compactness, and in Lemma 1.1 surjectivity of τ_{t₀} still gives points of Y_0 over both ±1, so the proof goes through unchanged.

**4.4 Relation to the homogeneous case.** For a weighted homogeneous system the scaling gives an explicit trivialisation of the family in r, compatible with the projection, and positive weights force the apex limit. Theorem A replaces both by Theorem T and the tube parameter. The C^k case (k ≥ 1) for general systems is not covered: jets at 0 are not controlled by a topological trivialisation.

## 5. Inputs

- M. Coste, *An Introduction to O-minimal Geometry* (Dottorato di Ricerca in Matematica, Pisa, 2000), Theorem 5.24 (definable triviality of families of functions) and the remark after Corollary 5.27 (failure for maps to R²).
- R. Hardt, Semi-algebraic local-triviality in semi-algebraic mappings, Amer. J. Math. 102 (1980); validity over real closed fields (Bochnak–Coste–Roy, *Real Algebraic Geometry*, 9.3.2).
- Cylindrical algebraic decomposition and Tarski–Seidenberg (Bochnak–Coste–Roy, Ch. 2).
- The dichotomy folder (`RealFunctionRingsDimensionDichotomy`): Theorem 2 (continuous sections over real algebraic curves, decidable, with semialgebraic witnesses), Theorem 8 (undecidability for n ≥ 3).

## 6. Weakest steps

1. Lemma 2.1 relies on Theorem T over the real closed field Q^rc, so that the search over real-algebraic candidate trivialisations terminates. Hardt's theorem is proved over arbitrary real closed fields in Bochnak–Coste–Roy; Coste's proof of Theorem T reduces it to a Hardt-type statement via a triangulation of the target, which is also valid over any real closed field, but we did not recheck every step of that reduction over Q^rc. If only the real version were available, S would still be semialgebraic, but the formula for S would have to be obtained another way (e.g. by a parametric version of the algorithm behind Theorem 2).
2. Theorem 2 of the dichotomy folder is used for semialgebraic (not only algebraic) V over S¹ with real algebraic parameters. Its statement and proof are for semialgebraic V, and Lemma 3.1 there allows real algebraic parameters.
3. Joint continuity in Lemma 1.1 is the statement that Φ and Ψ are homeomorphisms of the total spaces, which is part of Theorem T.
