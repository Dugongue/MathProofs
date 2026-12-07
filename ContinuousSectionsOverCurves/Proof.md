# Continuous sections of complex algebraic families over curves: open bases, compact bases, and the coupling obstruction

Informal written proof. Not independently audited. Priority not established; see §9.

This note continues the package `ContinuousComplexFunctionsOneVariable`, which proved that Hilbert's tenth problem over C(C, C) (continuous complex functions of one complex variable, constant z, coefficients in Q̄[z]) is decidable, by deciding whether a complex algebraic map V → A¹ has a continuous section. Here the base is a general complex curve.

## 0. Setting and statements

Throughout, *curve-like base* S means one of:

- (a) S = X(C) for a smooth irreducible curve X over Q̄ ∩ C, affine or projective; V is a quasi-projective variety over Q̄ and f : V → X a morphism;
- (b) S = U, a connected open semialgebraic subset of C = R² defined over the real algebraic numbers; V ⊆ C × C^m is a closed subvariety over Q̄ and f is the restriction of the first projection to f^{-1}(U).

A *section* is a continuous map s : S → V with f∘s = id. In case (a) with X affine, and in case (b), sections are exactly the solutions of the polynomial system defining V in the ring C(S, C) with constants Q̄[X] (resp. Q̄[z]).

**Theorem A (open bases are decidable).** If S is non-compact (X affine, or case (b)), there is an algorithm deciding whether f has a section. Explicitly: let B ⊂ S be a finite set off which f is a locally trivial fibration, and E° := f^{-1}(S ∖ B). A section exists iff there is a path component E′ of E° which meets one (hence every) fibre over S ∖ B in a connected set, such that for every b ∈ B some point p ∈ V_b has a Milnor-monodromy-fixed component κ of its Milnor fibre whose Milnor tube lies in E′.

**Theorem B (compact bases: the coupling criterion).** Let S be any curve-like base, B′ ⊂ S finite containing all atypical values, and B′ ≠ ∅ if S is compact. Fix x₀ ∈ S ∖ B′, a component c of F := V_{x₀}, v₀ ∈ c, and put Π_c := π₁(E°, v₀) with E° := f^{-1}(S ∖ B′), p : Π_c → π₁(S ∖ B′, x₀), N := π₁(c, v₀) ⊆ Π_c. For b ∈ B′ let ℓ_b be a loop "path β_b to a small circle C_b around b, once round counterclockwise, back", and Λ_b ⊆ p^{-1}(ℓ_b) the set of classes [β̃ τ β̃^{-1}] where τ is a section over C_b that extends over the disc bounded by C_b and β̃ is a lift of β_b from v₀ to τ(q_b). Then f has a section iff for some c there is a homomorphism ψ : π₁(S ∖ B′, x₀) → Π_c with p∘ψ = id and ψ(ℓ_b) ∈ Λ_b for every b ∈ B′. (The condition does not depend on the paths β_b; Lemma 3.4.)

For S non-compact, π₁(S ∖ B′) is free on a basis containing the ℓ_b, so the condition collapses to π₀ data (Theorem A). For S = X(C) compact of genus g, π₁(S ∖ B′) = ⟨a_i, b_i, ℓ_b | ∏[a_i, b_i] ∏_b ℓ_b = 1⟩ and the condition becomes the group equation

  ∏_{i=1}^{g} [x_i, y_i] · ∏_{b ∈ B′} λ_b = 1 in Π_c,  x_i ∈ p^{-1}(a_i), y_i ∈ p^{-1}(b_i), λ_b ∈ Λ_b,

in which the local classes are coupled through the full fundamental group of the fibre.

**Theorem C (homological obstruction; abelian fibres decidable).** Let S = X(C) be compact. For a component E′ of E° meeting the fibres in connected sets, let H_b(E′) ⊆ H₁(E′; Z) be the set of homology classes of loops τ over C_b (counterclockwise) lying in E′ and extending to sections over the disc bounded by C_b.
 (i) If f has a section, then for some such E′ there are η_b ∈ H_b(E′) (b ∈ B′) with Σ_b η_b = 0 in H₁(E′).
 (ii) Each H_b(E′) is a finite union of cosets of subgroups and is computable, so the condition in (i) is decidable for every instance.
 (iii) If π₁ of every component of the generic fibre is abelian, the condition in (i) is also sufficient. Hence existence of a continuous section over a compact curve is decidable for families whose generic fibre components have abelian fundamental groups (for example tori (C*)^a × C^b, elliptic curves, simply connected fibres).

**Proposition D (the coupling is real).** Let V := {((z₀ : z₁), u₁, u₂, a, c) ∈ P¹ × C⁴ : z₀u₂ = z₁u₁, a u₁ + c u₂ = 1}, closed in P¹ × C⁴, with f the projection to P¹. Then f has a continuous section over each of the two affine charts of P¹ (indeed over P¹ minus any point) but none over P¹. All fibres are isomorphic to C* × C.

So the compact-base problem is not the conjunction of the open-base problems on a cover; and Theorem C(i) is exactly what detects the failure in Proposition D.

---

## 1. Inputs

From `ContinuousComplexFunctionsOneVariable` (cited, not reproved there either): **(T1)** generic fibration (Verdier; computable B via Whitney stratification), **(T2)** Lê's fibration theorem for the Milnor tube T_ε(p) → ∂D_δ(b), **(T3)** independence of ε (collar retraction), **(T4)** constancy of Milnor data along connected strata of V_b. All are local statements near a point of V_b and apply verbatim over any smooth curve base (use a local coordinate at b). We use the slight strengthening:

**(T4′)** if p, p′ lie in one connected stratum of V_b, the Milnor tubes T(p), T(p′) (with common small δ) are connected inside f^{-1}(∂D_δ(b)) by a homotopy of tubes along a path in the stratum, so the sets of homotopy classes of their sections, transported into f^{-1}(∂D_δ(b)), coincide. This is the same relative Lê fibration plus Thom second isotopy lemma argument as (T4), applied at the level of loops rather than components. It is cited, and listed among the weakest steps.

Standard topology:

**(F1)** A locally trivial bundle over a paracompact base is a Hurewicz fibration; for a CW pair (Y, L) any fibration has the homotopy lifting extension property relative to L.

**(F2)** A locally trivial bundle over Z × [0, 1] (Z paracompact) is isomorphic to the pullback of its restriction to Z × {1}.

**(F3)** For a fibration E → S¹ with connected fibre M, the based loops in E over the generator that start in M are exactly the classes λ·π₁(M), for any one of them λ; two sections of E → S¹ are vertically homotopic iff their loops (joined at a common base point by a fibre path) are equal in π₁(E) up to π₁(M)-conjugation; a section exists iff the monodromy fixes a component (Whitehead, *Elements of Homotopy Theory*, sections over a circle).

---

## 2. The base

**Lemma 2.1 (collapse).** Let W be a compact connected triangulated surface with boundary, whose boundary components are split as A ⊔ A′ with A′ ≠ ∅. Then W collapses simplicially (hence strong deformation retracts) onto a 1-dimensional subcomplex Γ ⊇ A.

*Proof.* Collapse, one at a time, a triangle having an edge outside A that lies in no other remaining triangle. Suppose this is impossible while triangles remain, and let P be the set of remaining triangles. An edge of a triangle of P not in A is either interior to W (then in exactly two triangles of W, hence of P, otherwise it is free) or lies in A′ (then in exactly one triangle, hence free; excluded). So the mod 2 chain Σ_{τ ∈ P} τ has boundary supported in A: it is a relative 2-cycle of (W, A). Since there are no 3-simplices, it represents a class of H₂(W, A; F₂) ≅ H⁰(W, A′; F₂) (Lefschetz duality), which is 0 because W is connected and A′ ≠ ∅. A nonzero chain cannot be a zero class here, so P = ∅. Elementary collapses never remove an edge of A. The result Γ has dimension ≤ 1, contains A, and is a strong deformation retract. ∎

**Lemma 2.2 (cores).** In both cases (a), (b), with S non-compact, there is a compact connected surface W ⊂ S with ∂W ≠ ∅ such that S ∖ int W ≅ ∂W × [0, 1) (a collar of the ends); in particular S strong deformation retracts onto W, and W can be taken to contain any given finite set B and closed discs around its points in its interior.

*Proof.* (a) X(C) is a compact Riemann surface minus r ≥ 1 points; remove small open coordinate discs around the punctures. (b) Compactify R² to S² by inverse stereographic projection (semialgebraic). Take a semialgebraic triangulation of S² in which Z := S² ∖ U (compact, contains ∞) and the points of B are subcomplexes (Łojasiewicz–Hironaka triangulation; computable by cylindrical decomposition). Let N(Z) be the second derived neighbourhood of Z. By regular neighbourhood theory (Rourke–Sanderson, *Introduction to piecewise-linear topology*, Ch. 3) W := cl(S² ∖ N(Z)) is a compact PL surface with boundary the frontier of N(Z), and N(Z) ∖ Z ≅ ∂W × [0, 1). W is a deformation retract of U, hence connected; ∂W ≠ ∅ since Z ≠ ∅ and W ≠ S². Points of B are vertices outside Z, hence outside N(Z); shrink the discs. ∎

**Notation.** S compact: W″ := S ∖ ∪_{b ∈ B′} D°_b, where D_b are small closed coordinate discs around b (pairwise disjoint, no other point of B′), C_b := ∂D_b. S non-compact: W″ := W ∖ ∪_b D°_b with W from Lemma 2.2. In both cases S ∖ B′ strong deformation retracts onto W″ (radially on punctured discs, along the collar on the ends), and W″ is a compact connected surface with boundary.

By Lemma 2.1 applied to a triangulation of W″:
- S non-compact: A := {C_b : b ∈ B′}, A′ := ∂W; W″ ↘ Γ ⊇ ∪_b C_b.
- S compact: choose b* ∈ B′; A := {C_b : b ≠ b*}, A′ := {C_{b*}}; W″ ↘ Γ ⊇ ∪_{b ≠ b*} C_b.

---

## 3. Local sets of classes

Fix b ∈ B′ and the circle C_b of radius r; for small 0 < r′ < r write A_b for the closed annulus between radii r′ and r.

**Lemma 3.1 (moving along a collar).** Let τ, τ′ be sections over C_b that are vertically homotopic. If τ′ extends to a section over D_b, so does τ.

*Proof.* Let σ′ extend τ′. The bundle over A_b ≅ C_b × [0, 1] is, by (F2), isomorphic to (bundle over C_b) × [0, 1]; under this identification σ′|_{A_b} is a vertical homotopy from σ′|_{radius r′} to τ′. Concatenate it with a vertical homotopy from τ′ to τ and reparametrise into [0, 1]: this is a section over A_b equal to σ′ on the inner circle and to τ on C_b. Glue with σ′ on the inner disc. ∎

**Lemma 3.2 (local classes from Milnor tubes).** The set of vertical homotopy classes of sections over C_b that extend over D_b equals the set of classes obtained as follows: pick p ∈ V_b, a Milnor-monodromy-fixed component κ of the Milnor fibre M_p, any section of the Milnor tube T(p)|κ over the small circle ∂D_δ(b), and transport it to C_b through the annulus by (F2). By (T4′) it suffices to let p run over one sample point per connected stratum of V_b.

*Proof.* If σ is a section over D_b, then by continuity at b, for small δ its restriction to ∂D_δ(b) lies in the Milnor tube of p := σ(b) (proof of Lemma 3.1 of the earlier package), in a fixed component κ by (F3); σ restricted to the annulus between δ and r is the transport. Conversely, every section of the Milnor tube over ∂D_δ(b) extends to a section over D_δ(b) through p by the shrinking-tube construction (Lemma 3.2 of the earlier package, steps 2 to 4, starting from the given section on the outer circle), and transport plus Lemma 3.1 give an extension over D_b. ∎

**Lemma 3.3 (moving the base point).** Let τ be a section over C_b, β a path from x₀ to q_b ∈ C_b, β̃ a lift of β from v₀ to τ(q_b), and β̃′ another lift of β from v₀ ending at a point y of the same fibre component as τ(q_b). There is a section τ′ over C_b, vertically homotopic to τ, with τ′(q_b) = y and [β̃′ τ′ β̃′^{-1}] = [β̃ τ β̃^{-1}] in Π_c.

*Proof.* β̃^{-1}β̃′ lies over the null-homotopic loop β^{-1}β; lifting the null-homotopy rel endpoints gives a path δ in the fibre over q_b from τ(q_b) to y with β̃′ ≃ β̃δ rel endpoints. Lift the projection homotopy C_b × I → C_b (constant) with initial lift τ, prescribed to be δ on {q_b} × I (relative homotopy lifting for the CW pair (C_b, {q_b})). The end τ′ satisfies δτ′δ^{-1} ≃ τ as loops based at τ(q_b). ∎

So Λ_b (defined in Theorem B) is the set of [β̃ τ β̃^{-1}] over all extendable τ and all lifts β̃; by Lemma 3.3 any fixed lift β̃ of β may be used, provided τ is allowed to range over the extendable sections through the endpoint. Λ_b is invariant under conjugation by N (change β̃ by a fibre loop).

**Lemma 3.4 (independence of paths).** If β′ is another path from x₀ to q_b and γ := β′β^{-1}, then for every splitting ψ: ψ(ℓ_b^{β′}) ∈ Λ_b^{β′} ⇔ ψ(ℓ_b^{β}) ∈ Λ_b^{β}.

*Proof.* Every lift of β′ from v₀ is homotopic rel endpoints to γ̃β̃ with γ̃ ∈ p^{-1}(γ) a loop at v₀ (split at the passage over x₀ and insert a fibre path; c is fixed by p(Π_c) ∋ γ). Hence Λ_b^{β′} = ∪_{γ̃ ∈ p^{-1}(γ)} γ̃ Λ_b^{β} γ̃^{-1} = ψ(γ) Λ_b^{β} ψ(γ)^{-1}, using p^{-1}(γ) = Nψ(γ) and N-invariance of Λ_b^β. Also ℓ_b^{β′} = γ ℓ_b^{β} γ^{-1}. ∎

---

## 4. Proof of Theorem B

*Necessity.* Let s be a section; c := component of s(x₀), v₀ := s(x₀). Then ψ := s_* : π₁(S ∖ B′, x₀) → π₁(E°, v₀) satisfies p∘ψ = id, and ψ(ℓ_b) = [(s∘β_b)(s|_{C_b})(s∘β_b)^{-1}] ∈ Λ_b because s|_{C_b} extends (by s itself). Its image lies in Π_c.

*Sufficiency.* Let ψ be given. Since p∘ψ = id, p(Π_c) is everything, so c is fixed by the whole monodromy and every loop of S ∖ B′ lifts to loops at v₀.

1. *Graph.* Take Γ ⊆ W″ from §2 and a base vertex x₀ ∈ Γ (move x₀ by a path; harmless by Lemma 3.4 applied to all b at once). Choose a maximal tree T of Γ containing, for each circle C_b ⊂ Γ, all its edges but one, e_b. (The arcs C_b ∖ e_b form a forest; extend it to a maximal tree.) Let q_b be the vertex of C_b closest to x₀ in T and β_b the tree path from x₀ to q_b; all paths in T from x₀ to vertices of C_b pass through q_b. The loops of Γ given by the non-tree edges form a free basis of π₁(Γ, x₀) ≅ π₁(W″) ≅ π₁(S ∖ B′); the loop of e_b is β_b C_b β_b^{-1} = ℓ_b (up to orientation, fixed counterclockwise). By Lemma 3.4 we may use these β_b.
2. *Section on T and on the circles.* Process vertices of T in order of tree distance from x₀, starting with s(x₀) = v₀. A tree edge not on a circle: lift it from the already defined end (path lifting). On reaching q_b, β̃_b := s∘β_b is already defined. Since ψ(ℓ_b) ∈ Λ_b, Lemma 3.3 gives an extendable section τ_b over C_b with τ_b(q_b) = β̃_b(1) and [β̃_b τ_b β̃_b^{-1}] = ψ(ℓ_b); set s := τ_b on all of C_b (this also defines s on the tree arc C_b ∖ e_b and on e_b, consistently with the order of processing since paths to C_b pass through q_b).
3. *Remaining edges.* For a non-tree edge e not on a circle, with loop γ_e ∈ π₁(Γ, x₀), take any lift of e between the already defined endpoint values (they lie in fibre components that correspond under transport since c is fixed) and correct it by a fibre loop at its end so that the loop class equals ψ(γ_e): the lifts form an N-coset, p^{-1}(γ_e) = Nψ(γ_e). Now s_Γ is a section over Γ with (s_Γ)_* = ψ on π₁(Γ, x₀).
4. *Extend over W″.* Let r_t be the strong deformation retraction of W″ onto Γ (Lemma 2.1). The bundle over W″ ⊂ S ∖ B′ is a Hurewicz fibration (F1). Lift the homotopy (y, t) ↦ r_{1−t}(y), starting at s_Γ∘r_1 and prescribed as s_Γ on Γ × I (consistent since r_t|_Γ = id); the end of the lift is a section s_{W″} extending s_Γ. Also (s_{W″})_* = ψ, since π₁(Γ) → π₁(W″) is an isomorphism.
5. *Non-compact S.* Extend s_{W″} over the collar ends S ∖ int W ≅ ∂W × [0, 1) the same way (W is a deformation retract of S ∖ ∪ D°_b), and over each D_b by an extension of τ_b; glue on the circles C_b (closed locally finite cover). Done.
6. *Compact S.* Extend over D_b, b ≠ b*, by extensions of τ_b. At b*: the based class of s_{W″}|_{C_{b*}} is ψ(ℓ_{b*}) ∈ Λ_{b*}, i.e. equals [β̃ τ β̃^{-1}] for an extendable τ. By Lemma 3.3 move τ to τ′ with τ′(q_{b*}) = s(q_{b*}); then s|_{C_{b*}} and τ′ are equal in π₁(E°), hence in π₁ of the bundle over C_{b*} (that map is injective: N injects into both, and ℓ_{b*} has infinite order in the free group π₁(S ∖ B′)). By (F3) they are vertically homotopic, so s|_{C_{b*}} extends over D_{b*} by Lemma 3.1. Glue. ∎

**Corollary 4.1 (proof of the criterion in Theorem A).** For S non-compact, π₁(W″) is free on a basis consisting of the ℓ_b (b ∈ B′) and further loops (the classification of compact surfaces with at least one boundary component not among the C_b). A splitting ψ can be chosen freely on a basis. So a section exists iff some c is fixed by the monodromy of π₁(S ∖ B′) and Λ_b ≠ ∅ for all b. c fixed ⇔ the path component E′ of E° containing c meets F in c only. Λ_b ≠ ∅ ⇔ (Lemma 3.2 and (F3)) some sample point p ∈ V_b has a fixed Milnor component κ whose tube lies in E′ (the transport in Lemma 3.2 is a path inside E°, so "lies in E′" is the transported component condition). ∎

This reproves Theorem 2 of the earlier package for S = C and extends it with complete proofs of the base topology to affine curves and open semialgebraic U.

---

## 5. Proof of Theorem A (algorithm)

Input: X affine over Q̄ (given by equations) and V, f; or U (given by a quantifier-free formula over the real algebraic numbers) and V ⊆ C × C^m.

1. Compute B (T1) and a Whitney stratification of V with each V_b a union of strata. In case (b) keep b ∈ B ∩ U (decidable by real quantifier elimination). In case (a) work in a local coordinate at each b (a uniformiser over Q̄; or embed X in A^n and use a coordinate projection étale at b).
2. Pick x₀ ∈ S ∖ B with real algebraic coordinates. Compute the path components of the semialgebraic set E° = f^{-1}(S ∖ B) and, for each, whether its intersection with F = V_{x₀} is connected (components of semialgebraic sets and membership are computable: Collins; Basu–Pollack–Roy).
3. For each b ∈ B and each sample point p of each connected stratum of V_b, compute Milnor radii ε(p), δ(p) (as in step 4 of §5 of the earlier package), the Milnor fibre M_p over a point at radius δ ≤ min δ(p), its components, and which are monodromy-fixed (a component κ is fixed iff the component of the tube containing κ meets M_p only in κ). For each fixed κ record the component of E° containing its tube.
4. Answer yes iff some fibre-connected component E′ is recorded for every b ∈ B.

Correctness: Corollary 4.1 with B′ = B (for S non-compact B′ may be empty; then the answer is "some fibre-connected E′ exists", which is correct by the same proof with no circles). ∎

---

## 6. Proof of Theorem C

Let S = X(C) be compact of genus g, B′ ≠ ∅. Then π₁(S ∖ B′) =: Φ is free of rank 2g + |B′| − 1, with the presentation ⟨a_i, b_i, ℓ_b | ∏[a_i, b_i]∏_b ℓ_b = 1⟩ for suitable paths β_b, and Σ_b [C_b] = 0 in H₁(S ∖ B′).

**(i) Necessity.** Given a section s, let E′ be the component of E° containing s(x₀) (fibre-connected since s(x₀)'s component is monodromy-fixed). Apply the Hurewicz map h : Π_c → H₁(E′) to the relation ∏[ψa_i, ψb_i]∏ψ(ℓ_b) = 1 with ψ = s_*: commutators vanish, so Σ_b h(ψ(ℓ_b)) = 0. And h(ψ(ℓ_b)) = [s|_{C_b}] ∈ H_b(E′) (conjugation by β̃ does not change the homology class). ∎

**(ii) Computability.** By Lemma 3.2 and (T4′), H_b(E′) = ∪_{(p, κ)} Z_{p,κ}, the union over sample points p and fixed components κ whose tube T_κ lies in E′, where Z_{p,κ} is the image in H₁(E′) of {ξ ∈ H₁(T_κ) : ξ ↦ 1 in H₁(∂D_δ(b))}. (Transport through the annulus is a homotopy inside E′.) By the Wang sequence of T_κ → S¹ this set is a coset of the image of H₁(κ), so Z_{p,κ} is a coset of a subgroup of H₁(E′). H₁ of semialgebraic sets and the maps induced by semialgebraic inclusions are computable from semialgebraic triangulations, so each Z_{p,κ} is computable as a coset in an explicitly presented finitely generated abelian group. Whether 0 ∈ Σ_b Z_{p_b,κ_b} for some choice of (p_b, κ_b) is a finite disjunction of membership questions in finitely generated abelian groups (Smith normal form). ∎

**(iii) Sufficiency for abelian fibres.** Assume A := π₁(c, v₀) = N is abelian, and E′, η_b = h(λ_b) with λ_b ∈ Λ_b (b ∈ B′), Σ η_b = 0, are given (λ_b exist: every class in H_b(E′) is the image of an element of Λ_b by definition, joining with β̃). Since E′ is fibre-connected, p : π₁(E′) → Φ is onto with kernel A; Φ is free, so p splits and π₁(E′) ≅ A ⋊_ρ Φ, ρ the monodromy action on A. Write elements as (u, γ); (u, γ)(v, δ) = (u + ρ(γ)v, γδ).

*Abelianisation.* H₁(E′) = (A ⋊ Φ)^{ab} = A/I ⊕ Φ^{ab}, where I := ⟨a − ρ(γ)a⟩ = Σ_{γ ∈ G} (1 − ρ(γ))A for any generating set G of Φ (because (1 − ρ(γδ))a = (1 − ρ(γ))a + (1 − ρ(δ))a − (1 − ρ(γ))(1 − ρ(δ))a, and (1 − ρ(γ^{-1}))A = (1 − ρ(γ))A). So ker(A → H₁(E′)) = I.

*The equation.* Choose x_i ∈ p^{-1}(a_i), y_i ∈ p^{-1}(b_i) arbitrarily and put z := ∏[x_i, y_i]∏_b λ_b. Then p(z) = 1, so z ∈ A, and h(z) = Σ_b η_b = 0, so z ∈ I. Consider the variations x_i ↦ (u_i, 1)x_i, y_i ↦ (v_i, 1)y_i, λ_b ↦ (g_b, 1)λ_b(g_b, 1)^{-1} (u_i, v_i, g_b ∈ A); the last keeps λ_b ∈ Λ_b (N-invariance). The A-component of the product is z + L(u, v, g) with L additive. Direct computation in A ⋊ Φ:
 - conjugating a factor λ = (w, ℓ) by (g, 1) changes it to (w + (1 − ρ(ℓ))g, ℓ);
 - for x = (u, a), y = (v, b), the A-component of [x, y] is (1 − ρ(aba^{-1}))u + ρ(a)(1 − ρ(ba^{-1}b^{-1}))v, which as u, v range over A spans ρ(a)((1 − ρ(b))A + ρ(b)(1 − ρ(a))A) = (1 − ρ(a))A + (1 − ρ(b))A (use ρ(γ)y ∈ y + (1 − ρ(γ))A and that ρ(γ) is an automorphism);
 - a factor at position j enters multiplied by ρ(P_j), P_j the product of the earlier factors' images in Φ.
Let I_j be the sum of (1 − ρ(γ))A over the generators occurring in factors 1, …, j. By induction, the span of the first j factors' contributions is I_{j−1} + ρ(P_j)Q_j = I_{j−1} + Q_j = I_j, because ρ(P_j)y ∈ y + I_{j−1}. Hence the image of L is I (the generators a_i, b_i, ℓ_b generate Φ). Choose a variation with L = −z. The modified elements satisfy ∏[x_i, y_i]∏λ_b = 1, so ψ(a_i) := x_i, ψ(b_i) := y_i, ψ(ℓ_b) := λ_b defines a homomorphism Φ → π₁(E′) with p∘ψ = id and ψ(ℓ_b) ∈ Λ_b. Theorem B gives a section. ∎

*Remarks.* If the fibre components are simply connected, A = 0 and the condition of Theorem C holds automatically whenever every H_b(E′) is non-empty (Σ η_b maps to Σ [C_b] = 0 and A/I = 0): over compact bases with simply connected fibres the answer is again the π₀ criterion of Theorem A. The promise "π₁ abelian" cannot be checked algorithmically in general (generic fibres can have any finitely presented fundamental group, e.g. unions of Q-linear affine subspaces realising nerves), but it can for many natural classes: smooth curve fibres (genus and punctures are computable; abelian iff C, C*, P¹ or an elliptic curve), tori, products of these.

---

## 7. Proof of Proposition D

V lies in P¹ × C⁴; the first equation says (u₁, u₂) is on the line ζ = (z₀ : z₁), the second that (u₁, u₂) ≠ (0, 0) with (a, c) a witness. The fibre over ζ = (x : y) is {(λx, λy, a, c) : λ ∈ C*, λ(ax + cy) = 1} ≅ C* × C. f is a locally trivial bundle (B = ∅).

*Sections over charts.* Over {z₁ ≠ 0}, ζ = (z : 1): (u₁, u₂, a, c) := (z, 1, 0, 1). Over {z₀ ≠ 0}: (1, w, 1, 0). Over P¹ minus any point: the complement is a disc, the bundle is trivial there, sections exist.

*No section over P¹.* A section gives a continuous nowhere-zero section ζ ↦ (u₁, u₂) of the tautological line bundle O(−1) ⊂ P¹ × C², whose first Chern class is −1 ≠ 0. Contradiction.

*In terms of Theorem C.* Take B′ = {∞}, E° = f^{-1}(C) ≅ C × C* × C with H₁ = Z generated by the λ-loop. The sections over the small circle around ∞ that extend over the disc at ∞ are, by the chart section (1, w, 1, 0) (w = 1/z), the loops (u₁, u₂) = (1, 1/z) = λ·(z, 1) with λ = 1/z, so H_∞ = {−1} (with counterclockwise orientation around ∞). Σ = −1 ≠ 0: Theorem C(i) detects the non-existence. ∎

---

## 8. What remains open: undecidability over compact bases

Theorem B turns the compact-base problem into a group-theoretic one in π₁ of the total space over S ∖ B′: find a splitting ψ with prescribed N-conjugation-invariant local sets for the boundary loops. For non-abelian fibre groups this is a twisted "product of local classes equals 1" problem, of the shape of equations in π₁ of the fibre with N-saturated constraints. The topological analogue (finite simplicial data, arbitrary local sets) contains the word problem, so no general algorithm can exist there. Whether the algebraic constraints prevent an encoding is open. Observations, not used elsewhere:

1. If B = ∅ and the bundle over P¹ is obtained by clutching two trivial charts along an algebraic loop of automorphisms based at the identity (for example the bundle associated with the Hopf C*-bundle and an algebraic C*-action on the fibre), a section exists iff some point's clutching loop is null-homotopic. Those loops lie in the Gottlieb subgroup, hence in the centre of π₁ of the fibre (Gottlieb 1965). So locally trivial algebraic bundles only see central elements.
2. Local classes at a degenerate point come from Milnor tubes, which lie in small balls of V, so a section loop near b is null-homotopic in V near b. An encoding of a word w therefore needs a degeneration in which w dies near the special fibre, for instance a component of V_b approached "from infinity" in the fibre, as in Broughton's example x(xy − 1), where the new component forces the loop around the fibre's puncture. When the fibre is a union of affine linear subspaces, every algebraic arc to infinity eventually lies in one subspace, where its loop is contractible. This blocks the simplest drift construction.
3. A reduction would need, for a fixed fibre with undecidable word (or Mihailova-type membership) problem, a computable family of algebraic degenerations whose local sets are exactly prescribed conjugacy classes or cosets. No such construction is known to us.

So: **decidable** for non-compact bases (Theorem A), for compact bases with abelian fibre groups (Theorem C), with a sound decidable obstruction in general; **open** in general over compact bases.

---

## 9. Relation to earlier work, novelty

- Classical obstruction theory (Steenrod; Whitehead): for sections over a 2-dimensional base the primary obstruction lies in H² with local coefficients in π₁ of the fibre when that group is abelian. Theorem C is this obstruction, adapted to degenerate fibres via Milnor data and turned into a finite computation. No novelty is claimed for the abelian obstruction mechanism itself.
- Algorithmic homotopy theory: Čadek, Krčál, Matoušek, Vokřínek, Wagner, "Extendability of continuous maps is undecidable" (Discrete Comput. Geom. 2014) and Čadek–Krčál–Vokřínek, "Algorithmic solvability of the lifting-extension problem" (Discrete Comput. Geom. 2017, arXiv 1307.6444): decidable in the stable range with highly connected targets, undecidable in general. Our fibres are arbitrary (not simply connected), but the base is 2-dimensional and the fibration comes from an algebraic map with finitely many degenerate fibres.
- Milnor fibration and singularity inputs: Lê (1977), Verdier (1976), Briançon–Maisonobe–Merle (1994); computability of Whitney stratifications: Mostowski–Rannou (1991), Helmer–Nanda (2023); semialgebraic algorithms: Collins; Basu–Pollack–Roy.
- Gottlieb (1965) for the centrality remark; Broughton (1988) for the polynomial x(xy − 1); Rourke–Sanderson for regular neighbourhoods.
- Light web searches (2026-12-07) found no statement of Theorems A to C for algebraic families over curves. No priority is claimed.

---

## 10. Weakest steps

1. (T1)–(T4) and especially (T4′): cited singularity theory. (T4′) is a loop-level version of (T4) and is used only for finiteness in the algorithms (Theorems A and C(ii)); Theorems B and C(i), C(iii) do not need it.
2. Computability of H₁ classes of Milnor tubes and of their images (Theorem C(ii)) uses effective semialgebraic triangulation compatible with finitely many semialgebraic subsets. This is standard but has no complexity bound.
3. In case (a), local coordinates at points of B over a curve embedded in A^n: any coordinate projection étale at b gives a local holomorphic coordinate, and the Milnor tubes are taken in that coordinate. Different choices give isotopic tubes.
4. (F3) and the path-lifting manipulations in Lemma 3.3 and §4 step 6 are standard homotopy theory, written briefly.
