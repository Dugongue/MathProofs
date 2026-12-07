# Real-analytic solutions in one complex variable: sufficiency of the holomorphic-germ criterion

Informal written proof. Not independently audited.

## 0. Setting and notation

C^ω(C) is the ring of real-analytic complex-valued functions on C = R², with the constant z. A system is P₁, …, P_s ∈ K[z, u₁, …, u_m], K = Q̄ ∩ C; V = {P = 0} ⊂ C × C^m, f(z, u) = z. A C^ω solution is a section z ↦ (z, u(z)) of f with real-analytic u.

We use the package `SmoothSectionsHolomorphicGermCriterion` (cited as [HG]): its base point x₀, arcs α_b, end segments ρ_b, transports τ_b, the sets Ψ_b of classes of holomorphic section germs, the criterion (HG), Theorem 2.1 / Corollary 2.2 (local equivalence of C^∞, C^ω, holomorphic and formal germs), Theorem 3.1 (necessity), Theorem 4.1 (decidability of (HG)), Theorem 5.1 (sufficiency for C^∞ when the system is generically smooth) and Proposition 6.1 (a C^ω solution lies on one horizontal irreducible component W, and W satisfies (HG)).

**Regular part of a subvariety.** Let W ⊆ V be a Zariski-closed irreducible subvariety, defined over Q̄, dominating C (horizontal), of dimension d + 1. Put

W^reg := { p ∈ W : p is a smooth point of W and d(f|_W)_p ≠ 0 }.

This is Zariski open and dense in W (regular locus is dense; generic smoothness in characteristic 0 applied to W_reg → C). It is a complex manifold of dimension d + 1 and f : W^reg → C is a holomorphic submersion. An algebraic map has a finite bifurcation set (Thom–Mather / Verdier 1976 / Hardt 1980), and for a submersion the trivialisations can be taken smooth, so there is a finite set B_W ⊂ C, containing the B of the system, with

W^♮ := W^reg ∩ f^{-1}(C ∖ B_W) → C ∖ B_W a locally trivial C^∞ fibre bundle.

Define base point, arcs, end segments and transports for W^♮ exactly as in [HG, §0], and

Ψ_b^♮(W) := the set of classes [h|ρ_b] ∈ π₀(W^♮_{q_b}) of holomorphic germs h of W at b (convergent u(z) ∈ C{z − b}^m with (z, u(z)) ∈ W) such that h(z) ∈ W^♮ for 0 < |z − b| small.

**(HG♮)(W):** there is c ∈ π₀(W^♮_{x₀}) with τ_b(c) ∈ Ψ_b^♮(W) for every b ∈ B_W.

W is called *generically smooth* if W ∩ f^{-1}(C ∖ B) ⊆ W^reg for some finite B. Then (after enlarging B_W) W^♮ = W ∩ f^{-1}(C ∖ B_W), every holomorphic germ h of W at b ∈ B_W has h(z) ∈ W^♮ for small z ≠ b, and (HG♮)(W) is literally (HG) for the system defining W.

## 1. Local chart: an atypical point made regular

**Lemma 1 (dilatation chart).** Let h be a holomorphic germ of W at b with h(z) ∈ W^♮ for 0 < |z − b| small. There are r, ρ > 0 and a holomorphic map H : D(b, r) × Δ_ρ^d → C^m (Δ_ρ the disc of radius ρ) such that

(i) H(z, 0) = h(z);
(ii) (z, H(z, t)) ∈ W for all (z, t);
(iii) the map (z, t) ↦ (z, H(z, t)) restricted to (D(b, r) ∖ {b}) × Δ_ρ^d is an open holomorphic embedding into W^♮.

*Proof.* Let c = m − d. Choose generators G₁, …, G_k of the ideal I(W) ⊂ Q̄[z, u]. At a point p of W^reg, W is a (d+1)-manifold on which f is a submersion, so the u-Jacobian of (G_j) at p has rank c. Hence for each p ∈ W^reg some choice F = (G_{j₁}, …, G_{j_c}) and some splitting of coordinates u = (u′, u″) with u′ ∈ C^d, u″ ∈ C^c has δ(p) ≠ 0, where δ := det ∂F/∂u″. There are finitely many such choices; for each, z ↦ δ(z, h(z)) is holomorphic near b, and since h(z) ∈ W^reg for small z ≠ b, at least one of them is not identically zero. Fix it. Then δ(z, h(z)) = (z − b)^e υ(z) with υ(b) ≠ 0, e ≥ 0.

Let J′(z) = ∂_{u′}F(z, h(z)), J″(z) = ∂_{u″}F(z, h(z)) and A(z) = adj J″(z), so A J″ = (z − b)^e υ I. Fix M ≥ 2e + 1 and substitute

u′ = h′(z) + (z − b)^M t,  u″ = h″(z) + (z − b)^{M−e} w.

Expanding F(z, h + Δ) = Σ_α F_α(z) Δ^α (F₀ = 0, convergent for |Δ| small) with Δ = ((z − b)^M t, (z − b)^{M−e} w):

A · F(z, h + Δ) = (z − b)^M [ A J′ t + υ w ] + Σ_{|α|≥2} A F_α Δ^α,

and every term with |α| ≥ 2 is divisible by (z − b)^{2(M−e)}, hence by (z − b)^{M+1}. So

G(z, t, w) := (z − b)^{−M} A(z) F(z, h + Δ)

is holomorphic near (b, 0, 0), G(z, 0, 0) ≡ 0 (because F(z, h) = 0), and ∂_w G(b, 0, 0) = υ(b) I is invertible. The holomorphic implicit function theorem gives r, ρ, η > 0 and a unique holomorphic ω : D(b, r) × Δ_ρ^d → Δ_η^c with G(z, t, ω(z, t)) = 0; by uniqueness ω(z, 0) = 0. Put

H(z, t) := ( h′(z) + (z − b)^M t, h″(z) + (z − b)^{M−e} ω(z, t) ).

(i) holds. For z ≠ b, det A = ((z − b)^e υ)^{c−1} ≠ 0, so F(z, H(z, t)) = 0; by continuity also at z = b. Moreover |H(z, t) − h(z)| = O(|z − b|^{M−e}) uniformly in t, so δ(z, H(z, t)) = (z − b)^e υ(z) + O(|z − b|^{M−e}) ≠ 0 for 0 < |z − b| < r after shrinking r (M − e > e).

Now fix z with 0 < |z − b| < r. Near each point where δ ≠ 0 the set Y := {F = 0} ⊂ C × C^m is a (d+1)-manifold, the graph of u″ over (z, u′), and f|_Y is a submersion. The map Θ(z, t) := (z, H(z, t)) is injective (its u′-coordinate determines t) and an immersion (∂_t u′ = (z − b)^M I, ∂_z of the first coordinate is 1), between (d+1)-manifolds; so Θ is an open embedding of (D(b, r) ∖ {b}) × Δ_ρ^d into Y ∩ {δ ≠ 0}. Its image U is connected over each fibre: U_z = Θ({z} × Δ_ρ^d) is a connected open subset of the d-manifold Y_z ∩ {δ ≠ 0}. Since W ⊆ Y and h(z) ∈ W^reg, near h(z) both W_z and Y_z are d-manifolds with W_z ⊆ Y_z, so W_z contains a neighbourhood of h(z) in Y_z. W_z ∩ U_z is a closed analytic subset of the connected manifold U_z with non-empty interior, so it is all of U_z (identity theorem). Hence U ⊆ W. As U is open in the manifold Y and W ⊆ Y, near each point of U the set W coincides with Y; so these are smooth points of W where f|_W is a submersion, i.e. U ⊆ W^reg, and U lies over C ∖ B_W once r is smaller than the distance from b to B_W ∖ {b}. This proves (ii) and (iii). ∎

## 2. The regularised total space

For each b ∈ B_W fix, using (HG♮)(W), a holomorphic germ h_b with [h_b|ρ_b] = τ_b(c) and h_b(z) ∈ W^♮ for small z ≠ b, and let H_b : D_b × Δ^d → C^m be the chart of Lemma 1 (D_b = D(b, r_b), the discs disjoint). Define

E := W^♮ ⊔ ⨆_b (D_b × Δ^d) / ~ ,  (z, t) ~ (z, H_b(z, t)) for z ≠ b.

**Lemma 2.** E is a Hausdorff, second countable complex manifold of dimension d + 1. The maps f on W^♮ and (z, t) ↦ z on the charts glue to a holomorphic submersion π : E → C, and the identity of W^♮ and (z, t) ↦ (z, H_b(z, t)) glue to a holomorphic map Φ : E → W with f ∘ Φ = π.

*Proof.* The gluing maps are the open holomorphic embeddings of Lemma 1(iii). Gluing two Hausdorff manifolds along an open embedding gives a Hausdorff space iff the graph of the embedding is closed in the product. Let (z_n, t_n) → (z*, t*) in D_b × Δ^d with (z_n, H_b(z_n, t_n)) → p ∈ W^♮. Then f(p) = z* and W^♮ has no point over b, so z* ≠ b and p = (z*, H_b(z*, t*)) by continuity: the limit lies on the graph. Second countability is clear. π is a submersion on W^♮ and on the charts. Φ is well defined by construction. ∎

Note that π is a submersion everywhere, including over the points of B_W; the singular fibres of W over B_W have been replaced by polydiscs.

## 3. Sufficiency

**Theorem A.** If (HG♮)(W) holds for some horizontal irreducible subvariety W ⊆ V, then the system has a solution in C^ω(C).

*Proof.* Step 1 (smooth section of E). Follow the proof of [HG, Theorem 5.1] with the bundle W^♮ → C ∖ B_W in place of V° → C ∖ B: shrink each D_b to a closed disc D̄′_b on which h_b is defined, move q_b radially along h_b (classes unchanged); the construction of `ContinuousComplexFunctionsOneVariable` (§4, sufficiency) over Y := C ∖ ∪_b D_b^½ gives a continuous section of the smooth bundle W^♮|_Y that equals h_b on the annuli D′_b ∖ D_b^½, and fibrewise Whitney smoothing rel a neighbourhood of the annuli gives a C^∞ section s₁ of W^♮ over C ∖ ∪_b D_b^½ equal to h_b near the inner boundary circles. Define σ : C → E by σ(z) = (z, 0) in the chart over D′_b and σ(z) = s₁(z) elsewhere. On the overlap H_b(z, 0) = h_b(z) = s₁(z), so σ is a well-defined C^∞ section of π.

Step 2 (real-analytic approximation of a section of a real-analytic submersion). E is a real-analytic manifold. By Grauert (Ann. of Math. 68 (1958)) there is a proper real-analytic embedding ι : E → R^n and a real-analytic retraction R : U → ι(E) of an open neighbourhood U. By Whitney's approximation theorem (Trans. AMS 36 (1934)) there is a real-analytic map φ : R² → R^n arbitrarily close to ι ∘ σ in the strong (Whitney) C¹ topology; choose it so that φ(C) ⊂ U and θ := π ∘ ι^{-1} ∘ R ∘ φ : C → C is strongly C¹-close to the identity. Diffeomorphisms form an open set in the strong C¹ topology (Hirsch, Differential Topology, Thm 2.1.7), so θ is a real-analytic diffeomorphism and θ^{-1} is real-analytic (inverse function theorem). Then

s_E := ι^{-1} ∘ R ∘ φ ∘ θ^{-1}

is a real-analytic section of π (π ∘ s_E = θ ∘ θ^{-1} = id).

Step 3. Φ ∘ s_E : C → W ⊆ V is a real-analytic section of f; its u-coordinates are real-analytic functions on C solving the system. ∎

## 4. Consequences

**Corollary B (generically smooth components).** Let W be a horizontal irreducible component of V that is generically smooth. Then the system defining W is solvable in C^ω(C) iff W satisfies (HG).

*Proof.* ⇐ Theorem A (for generically smooth W, (HG♮)(W) is (HG) for W, §0). ⇒ [HG, Theorem 3.1] applied to the system defining W. ∎

**Corollary C (decidable class).** Suppose every horizontal irreducible component of V is generically smooth. Then V is solvable in C^ω(C) iff some horizontal component W satisfies (HG). This is decidable. In particular, for a generically smooth system V,

solvable in C^∞(C) ⇔ solvable in C^ω(C) ⇔ (HG),

so generically smooth systems do not separate C^ω from C^∞.

*Proof.* ⇒ [HG, Proposition 6.1]. ⇐ Corollary B. Decidability: the components are computable over Q̄ (effective primary decomposition), horizontality is decidable, generic smoothness is decidable (it fails iff Sing(W) ∪ Crit(f|_W) has a component dominating C; elimination), and (HG) for each component is decidable by [HG, Theorem 4.1]. For generically smooth V, the components are pairwise disjoint over C ∖ B (a point on two components is singular), each is generically smooth, and a class c ∈ π₀(V_{x₀}) lies in exactly one component W, its germs at b with class τ_b(c) being germs of W; so (HG)(V) ⇔ (HG)(W) for some W. Combine with [HG, Theorem 5.1]. ∎

The bump system ab = 0, a = 1 + zq, b = 1 + (z − 1)r of `RealAnalyticVersusSmoothOneComplexVariable` is consistent with this: V is not generically smooth (the components {a = 0} and {b = 0} meet over every z ∉ {0, 1}), both components are generically smooth, and each fails (HG) (no holomorphic q = −1/z at 0, no r = −1/(z − 1) at 1); C^ω-unsolvable by Corollary C, C^∞-solvable by disjointly supported bump functions (that package, Theorem 1).

**Corollary D (sandwich for arbitrary systems).** For a horizontal component W let W̃ → W be a resolution of singularities defined over Q̄ (proper, birational, W̃ smooth; computable by algorithmic resolution, e.g. Villamayor, Bierstone–Milman), realised as a closed subvariety of W × P^N. W̃ is smooth, so by generic smoothness W̃ is generically smooth over C. Then

[ some horizontal component W has (HG) for W̃ ] ⇒ V is C^ω-solvable ⇒ [ some horizontal component W has (HG) ].

*Proof.* Left: Theorem A for W̃ (§§1–3 use only that W̃ is a closed subvariety of C × X with X smooth quasi-projective; Lemma 1 is local in affine charts of W × P^N containing h_b(b)), and composition with the morphism W̃ → W. Right: [HG, Proposition 6.1]. ∎

The right-hand condition is decidable by [HG, Theorem 4.1]. The left-hand condition is decidable by the same proof run in W × P^N (P^N(C) is a real algebraic variety, all sets involved are semialgebraic, and Greenberg/Artin apply chart by chart); we have not written this adaptation out.

## 5. What remains open

The gap in Corollary D consists of systems whose only real-analytic solutions meet the singular or critical locus of their Zariski closure Z along a real curve or at points, in a way that cannot be lifted to a resolution. Lifting real-analytic maps from a 2-dimensional real source through a blow-up can fail even when the map meets the centre at one point ((x, y) ↦ (x, y) ∈ C² does not lift to the blow-up of the origin), so the sufficiency argument does not reach such solutions. Whether (HG) for one horizontal component is sufficient in general — equivalently, whether such systems exist — is open.

## 6. Weakest steps

1. Finite bifurcation set with smooth trivialisations for the submersion f : W^reg → C (cited: Thom–Mather, Verdier, Hardt).
2. Step 2 of Theorem A uses Grauert's embedding with a real-analytic tubular retraction and Whitney approximation in the strong C¹ topology; standard but cited, not reproved.
3. Decidability of the left-hand condition in Corollary D for projective-over-affine W̃ is only sketched.

## 7. References

- M. Artin, On the solutions of analytic equations, Invent. Math. 5 (1968).
- H. Grauert, On Levi's problem and the imbedding of real-analytic manifolds, Ann. of Math. 68 (1958).
- H. Whitney, Analytic extensions of differentiable functions defined in closed sets, Trans. AMS 36 (1934).
- M. W. Hirsch, Differential Topology, Springer GTM 33, Thm 2.1.7.
- J.-L. Verdier, Stratifications de Whitney et théorème de Bertini–Sard, Invent. Math. 36 (1976); R. Hardt, Semi-algebraic local triviality in semi-algebraic mappings, Amer. J. Math. 102 (1980).
- J. C. Tougeron, Idéaux de fonctions différentiables (1972) — the dilatation in Lemma 1 is a Tougeron-type implicit function theorem; S. Bosch, W. Lütkebohmert, M. Raynaud, Néron Models, §3.1 (dilatations / smoothening).
- O. Villamayor (1989); E. Bierstone, P. Milman, Invent. Math. 128 (1997) (algorithmic resolution).
- P. Gianni, B. Trager, G. Zacharias (1988), effective primary decomposition.
- Earlier packages of this repository: `SmoothSectionsHolomorphicGermCriterion`, `ContinuousComplexFunctionsOneVariable`, `RealAnalyticVersusSmoothOneComplexVariable`.
