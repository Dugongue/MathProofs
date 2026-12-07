# Entire solutions in spray-fibred families: proofs

Status: written proof, not independently audited. Two inputs are cited and not reproved: Forstnerič's Oka principle for sections of maps that are elliptic submersions away from a subvariety of the base (Forum Math. 15 (2003), Theorem 2.1), and algorithmic embedded resolution of singularities in characteristic 0. Everything else is proved here.

## 0. Setting

A system is a finite list of polynomials F_1, …, F_m ∈ Q̄[z, u_1, …, u_n]. Its solution variety is V = {F = 0} ⊂ A¹ × Aⁿ (reduced structure; solutions only see points), with projection f(z, u) = z. An entire solution is an n-tuple of entire functions s with F(z, s(z)) ≡ 0, that is, a holomorphic section z ↦ (z, s(z)) of f : V(C) → C. K = Q̄(z), K̄ an algebraic closure, V_K the generic fibre.

A component of V means an irreducible component over Q̄. It is horizontal if it dominates A¹. For a horizontal component W we write W_K for its generic fibre.

**Standing assumption (S0).** V_K is smooth over K. Section 2 removes it.

Under (S0), generic smoothness (characteristic 0) gives a finite set B_0 ⊂ C such that V ∩ f⁻¹(C ∖ B_0) → C ∖ B_0 is a smooth morphism; in particular V is a complex manifold there, f is a submersion there, and distinct components of V are disjoint there.

**Definition 0.1 (spray-fibred component).** A horizontal component W is *spray-fibred* if there is a finite set B ⊃ B_0 such that every point x ∈ C ∖ B has an open neighbourhood U ⊂ C ∖ B over which the submersion W ∩ f⁻¹(U) → U admits a fibre-dominating spray: a holomorphic vector bundle p : E → W_U and a holomorphic map s : E → W_U with s(E_w) ⊂ fibre of w, s(0_w) = w, and ds_{0_w}(E_w) = the vertical tangent space T_w(W_{f(w)}).

Recognisable sufficient conditions (Section 6): W|_{C∖B} → C ∖ B is locally trivial in the étale topology with fibre a Gromov-elliptic manifold (Cᵏ, (C*)ᵏ, complex homogeneous spaces of complex Lie groups, smooth flexible affine varieties); or W|_{C∖B} carries finitely many fibre-tangent complete holomorphic vector fields (for instance locally nilpotent derivations of the coordinate ring over Q̄[z][1/∏(z − b)]) spanning every vertical tangent space.

## 1. Cited inputs

**(I1) Forstnerič, Forum Math. 15 (2003) 309–328, Theorem 2.1** (single-valued case of the Oka principle for ramified maps). Let X be an irreducible Stein space, h : Z → X a holomorphic map of complex spaces, X_0 ⊂ X a closed complex subvariety containing the image of the ramification locus of h, and assume h is an elliptic submersion over X ∖ X_0 (fibre-dominating sprays over a neighbourhood of each point of X ∖ X_0). If F : X → Z is a continuous section that is holomorphic in a neighbourhood of X_0, then F is homotopic, through continuous sections holomorphic near X_0 and tangent to F to any prescribed finite order along X_0, to a holomorphic section.

The ramification locus is the set where Z or X is singular or dh is not surjective; Z need not be a submersion, need not be smooth, and need not be Stein over X_0. We use X = C, X_0 = B (a finite set).

**(I2) Algorithmic resolution and principalization in characteristic 0** (Villamayor 1989; Bierstone–Milman, Invent. Math. 128 (1997); Encinas–Villamayor). For a quasi-projective variety Y over Q̄ and a closed subscheme D, there is a computable proper birational morphism π : Ỹ → Y, an isomorphism over the open set where Y is regular and D is already a simple normal crossings divisor, with Ỹ smooth and π⁻¹(D) a simple normal crossings divisor.

**(I3) Elementary algebra over Q̄(z)**: primary decomposition, absolute irreducibility of the generic fibre, computation of a finite set outside which a morphism is smooth with nonempty fibres. All are standard Gröbner-basis computations over Q̄.

**(I4) Topology.** For an algebraic map W → A¹ there is a finite set outside which it is a C^∞ locally trivial fibration (Verdier 1976; Thom–Mather). A locally trivial fibre bundle over a paracompact space is a Hurewicz fibration (Hurewicz uniformisation), and a Hurewicz fibration has the right lifting property with respect to every closed cofibration that is a homotopy equivalence (Strøm). We never need to compute this finite set.

## 2. Reduction to smooth generic fibre

**Lemma 2.1.** Let π : Ṽ → V be a resolution of singularities (computable by (I2)), an isomorphism over the regular locus of V. An entire solution s of V with s(C) ⊄ Sing(V) lifts uniquely to a holomorphic section of Ṽ → C; conversely every holomorphic section of Ṽ projects to an entire solution of V.

*Proof.* The set T = s⁻¹(Sing V) is a proper analytic subset of C, hence discrete. On C ∖ T the lift is π⁻¹ ∘ s. Near t ∈ T, π is proper, so the lift is locally bounded in a local embedding of Ṽ; by Riemann's extension theorem it extends holomorphically over t. The extension is a section because f ∘ π ∘ s̃ = z off T. ∎

Hence: entire solutions of V are the images of sections of Ṽ (whose generic fibre is smooth, since Ṽ is smooth) together with entire solutions of the strictly lower-dimensional system Sing(V). By induction on dim V every statement below for systems satisfying (S0) extends to all systems, with the hypotheses imposed on Ṽ and recursively on the singular strata. In the rest of the proof (S0) is assumed.

## 3. The local–global theorem

**Lemma 3.1 (which components can carry solutions).** Let s be an entire solution. There is exactly one horizontal component W with s(z) ∈ W for all z ∉ B_0, and the generic fibre W_K is geometrically irreducible.

*Proof.* Over C ∖ B_0 the components of V are disjoint closed submanifolds, and C ∖ B_0 is connected, so s(C ∖ B_0) lies in one of them, W. Let W' → C' → A¹ be the Stein factorisation of W over a smaller open set C ∖ B_1 (C' a finite étale cover, W' → C' with connected fibres); the geometric components of W_K correspond to the sheets of C' and the monodromy of π_1(C ∖ B_1) (equal to the geometric Galois group, Q̄ being algebraically closed) permutes them transitively because W is irreducible over Q̄. The section s selects one sheet over each point of C ∖ B_1, continuously, so that sheet is monodromy-invariant; transitivity forces C' = C ∖ B_1, i.e. W_K is geometrically irreducible. ∎

From now on W is a horizontal component with W_K smooth and geometrically irreducible, and B ⊃ B_0 is a finite set such that W_B := W ∩ f⁻¹(C ∖ B) → C ∖ B is smooth, surjective, with connected fibres, and a C^∞ fibre bundle (enlarge B using (I4) and EGA IV 9.7.7). Let Z = W (a closed analytic subspace of V(C)); Z ∩ f⁻¹(C ∖ B) = W_B.

A *holomorphic germ of W at b* is a holomorphic map σ from a disc D around b to W(C) with f ∘ σ = id; since W_B is closed in f⁻¹(C ∖ B) ∩ V, σ(D ∖ {b}) ⊂ W_B automatically once σ lands in W.

**Theorem A (local–global principle).** Let W be spray-fibred. Then W carries an entire solution if and only if for every b ∈ B there is a holomorphic germ of W at b.

*Proof.* Necessity is trivial (restrict the solution). For sufficiency, fix for each b ∈ B a germ σ_b on a closed disc D_b = {|z − b| ≤ r} (r small, the discs pairwise disjoint).

*Step 1: a continuous section holomorphic near B.* Let D'_b = {|z − b| < r/2} and Ω = C ∖ ∪_b D'_b, a closed subset of C ∖ B. Pick x_0 ∈ Ω, a point y_b on the circle C_b = ∂D'_b, and pairwise disjoint embedded arcs α_b ⊂ Ω from y_b to x_0 meeting ∪C_b only at y_b. Then G = ∪_b (C_b ∪ α_b) is a finite graph, a subcomplex of a CW structure on Ω, and Ω strong-deformation retracts onto G (the plane minus |B| disjoint open discs retracts onto its boundary circles joined by arcs to a point), so G ↪ Ω is a closed cofibration and a homotopy equivalence. We build a section over G. On C_b take σ_b. Fix a point e in the fibre W_{x_0}. For each b, lift α_b (from y_b to x_0) to a path in W_B starting at σ_b(y_b), using path lifting; it ends at some e_b ∈ W_{x_0}. The fibre W_{x_0} is connected (a connected complex manifold, hence path-connected), so choose a path ρ_b from e_b to e in W_{x_0}; in a trivialisation U × W_{x_0} of W_B over a small disc U around x_0, replace the last portion of the lifted path inside U by one whose fibre coordinate follows ρ_b while the base point moves along α_b. The result is a continuous lift of α_b from σ_b(y_b) to e. These lifts agree at x_0, so together with the σ_b on the circles they form a continuous section of W_B over G.

W_B|_Ω → Ω is a fibre bundle over a paracompact space, hence a Hurewicz fibration, and (Ω, G) is a closed cofibration that is a homotopy equivalence; by (I4) the section over G extends to a continuous section over Ω. Put it together with σ_b on each D'_b ∪ C_b: this is a continuous section F of Z → C, holomorphic on the open discs D'_b, a neighbourhood of B.

*Step 2: Oka principle.* Apply (I1) with X = C, X_0 = B, h = f|_Z. The ramification locus of h projects into B (over C ∖ B, Z = W_B is a manifold and h a submersion), and h is an elliptic submersion over C ∖ B by the spray-fibred hypothesis. So F is homotopic to a holomorphic section of Z → C, that is, an entire solution lying in W. ∎

**Remarks.** (1) The topology of the generic fibre, including its fundamental group and higher homotopy, plays no role: the base C ∖ B has free fundamental group and one end at infinity with no condition, so the only global datum is the choice of the component W, which is already forced by Lemma 3.1. This is the same decoupling that makes continuous solvability decidable (repository package ContinuousComplexFunctionsOneVariable); Oka theory says that for spray-fibred components holomorphy adds only the local germ conditions.

(2) Theorem A is a statement about existence. The proof gives more: every continuous section that is holomorphic near B is homotopic to an entire solution, with jets at B prescribed to any finite order (from the jet-interpolation clause in (I1)). So, for instance, any finitely many prescribed Taylor coefficients at the points of B that are realised by local germs are realised by an entire solution.

## 4. The local criterion

Let b ∈ B. Apply (I2) to Y = W and D = the fibre divisor f*(b) = {z = b} ∩ W, giving π : W̃ → W, an isomorphism over W ∖ f⁻¹(b) near f⁻¹(b) (W is regular off f⁻¹(B) and f*(b) is empty there), with W̃ smooth and (f ∘ π)*(b) = Σ_i m_i D_i a simple normal crossings divisor, D_i irreducible, m_i ≥ 1.

**Proposition B (reduced component criterion).** W has a holomorphic germ at b if and only if some m_i = 1. Equivalently, if and only if W has a C[[z − b]]-point whose generic point lies in W_K, if and only if it has such a point algebraic over Q̄(z).

*Proof.* (⇒) Let σ be a germ on a disc D. On D ∖ {b}, π is an isomorphism, so σ̃ = π⁻¹ ∘ σ is defined there; π is proper, so σ̃ is locally bounded near b and extends holomorphically (Riemann), with f ∘ π ∘ σ̃ = id. Let p = σ̃(b). In local coordinates x_1, …, x_N on W̃ at p with the D_i through p given by x_i = 0, (z − b) ∘ π = u · ∏_{i ∈ I} x_i^{m_i}, u a unit, I the set of components through p (nonempty since p lies over b). Pulling back by σ̃ and taking orders at b: 1 = Σ_{i∈I} m_i · ord_b(x_i ∘ σ̃) with every ord ≥ 1. Hence |I| = 1 and m_i = 1 for the unique i ∈ I.

(⇐) If m_i = 1, pick p ∈ D_i not on any other D_j (possible: D_i ∖ ∪_{j≠i} D_j is dense in D_i). Near p, (z − b) ∘ π = u · x_i with u a unit, so d(f ∘ π) ≠ 0 at p and f ∘ π is a submersion at p. The implicit function theorem gives a holomorphic local section σ̃ through p, and σ = π ∘ σ̃ is a holomorphic germ of W at b.

The equivalences: a holomorphic germ is a C{z − b}-point, hence a C[[z − b]]-point. Conversely the (⇒) argument works verbatim for a formal arc (orders of formal power series), and the (⇐) construction can be done algebraically (the local section through a smooth point of a submersion exists in the henselisation of Q̄[z]_{(z−b)}, i.e. is an algebraic power series). ∎

The criterion is the classical one for local sections of degenerations (multiplicity-one components of a normal crossings model); we include the proof because the precise form, with a non-proper total space, is what is used.

## 5. Decidability

**Theorem C.** There is an algorithm which, given a system over Q̄[z] satisfying (S0), and the promise that each of its horizontal components with geometrically irreducible generic fibre is spray-fibred, decides whether the system has an entire solution. The same algorithm decides solvability of the system in the ring of formal-local data in the sense of Theorem A: the answer is yes if and only if some such component W has, for every one of finitely many computable points b, a C[[z − b]]-point lying generically on W.

*Algorithm.* (i) Decompose V over Q̄ (I3); keep the horizontal components W with W_K geometrically irreducible. By Lemma 3.1 these are the only candidates. (ii) For each W compute a finite set B_1(W) containing every b such that W → A¹ fails to be smooth at some point over b or W_b = ∅ (I3; the latter set is the finite complement of the constructible image of W). (iii) For each b ∈ B_1(W), compute the principalization of (I2) and test whether some m_i = 1. (iv) Answer yes iff some W passes every test.

*Correctness.* Let B ⊃ B_1(W) be any finite set as in Section 3 (it exists; it need not be computed). For b ∈ B ∖ B_1(W), W_b is nonempty and W is smooth over A¹ at its points, so a germ exists by the implicit function theorem. For b ∈ B_1(W) a germ exists iff the test in (iii) succeeds (Proposition B). By Theorem A and Lemma 3.1 the system is solvable iff some W passes. ∎

Without the promise, the same algorithm is a semi-decision procedure for *unsolvability* (if it answers no, the system has no entire solution, because the conditions checked are necessary for every W), and an exact decision procedure on any input all of whose candidate components are spray-fibred.

## 6. Examples and corollaries

**6.1 Recognising spray-fibred components.** A component W is spray-fibred if one of the following holds over C ∖ B for some finite B.

(a) *Étale-locally trivial with elliptic fibre.* W_B ×_{C∖B} U' ≅ U' × F over an étale (in particular, locally biholomorphic) cover U' → C ∖ B, where F carries a dominating spray. Then over a small disc U ⊂ C ∖ B, W_U ≅ U × F holomorphically and the spray of F gives a fibre-dominating spray. Elliptic F include Cᵏ, (C*)ᵏ, every complex Lie group and every homogeneous manifold G/H of a complex Lie group G (spray (x, v) ↦ exp(v)·x, v in the Lie algebra; Gromov), and every smooth flexible affine variety (Arzhantsev–Flenner–Kaliman–Kutzschebauch–Zaidenberg, Duke Math. J. 162 (2013): flexible varieties carry complete vector fields spanning the tangent space everywhere, which gives a dominating spray as in (b)).

(b) *Fibre-tangent complete fields.* There are holomorphic vector fields θ_1, …, θ_k on W_B, tangent to the fibres, complete (flows φ^j_t defined for all t ∈ C), and spanning every vertical tangent space. Then s(w, t_1, …, t_k) = φ^1_{t_1} ∘ ⋯ ∘ φ^k_{t_k}(w) on the trivial bundle W_B × Cᵏ is a global fibre-dominating spray (its differential at t = 0 is (t_j) ↦ Σ t_j θ_j(w)).

**6.2 Fibre dimension one.** A smooth affine curve that is C or C* gives case (a): after enlarging B the family is a P¹-bundle minus one or two moving points, which is holomorphically locally trivial (Fischer–Grauert for the P¹-bundle, local Möbius families to fix the points). Every other smooth affine curve is Kobayashi hyperbolic. So in fibre dimension one every candidate component is spray-fibred or hyperbolic; Theorem C decides the first kind unconditionally. This agrees with, and recovers in a uniform way, the jet criteria for line-type and torus-type components and the local–global principle for entire points on C(z)-torus models proved in the repository packages EntireSolutionsOfTranscendenceDegreeOne and EntirePointsOnTwistedToriLocalGlobal; the hyperbolic kind is the one where entire solutions are polynomial (EntireSolutionsOfTranscendenceDegreeOne, Theorem 1) and decidability is conditional (PolynomialSectionsOfHyperbolicCurveFamilies).

**6.3 Pell equations.** a² − (z² − 1)b² = 1: the fibre over z ≠ ±1 is a smooth conic with two points at infinity, ≅ C*, trivialised over the double cover w² = z² − 1. Spray-fibred. Over z = ±1 the fibre is a² = 1, two disjoint lines, reduced; germs exist (a = ±1, b arbitrary). So entire solutions exist, with any prescribed finite jets at ±1 realised by local germs, consistent with the explicit description in EntireSolutionsOfTranscendenceDegreeOne, Theorem 4 (b(1) takes every value). Note that the Pell equation is the engine of Denef's undecidability proof for C[z]: holomorphic flexibility (Oka) is exactly what destroys the integer winding number's evaluation.

**6.4 A continuously solvable, holomorphically unsolvable torus system.** u²v³ = z. The G_m-action λ·(u, v) = (λ³u, λ⁻²v) preserves u²v³, is free on {uv ≠ 0} (gcd(3, 2) = 1), and for z ≠ 0 the fibre u²v³ = z is a smooth irreducible curve, hence a single orbit (t ↦ (z²t³, z⁻¹t⁻²) parametrises it). The complete linear field θ = 3u∂_u − 2v∂_v is fibre-tangent and nonvanishing on the fibres, so the family is spray-fibred by 6.1(b). At b = 0 every arc has 2·ord(u) + 3·ord(v) = 1, impossible; so no germ, no entire solution (and no polynomial one). But u = |z|^{1/5}(z/|z|)², v = |z|^{1/5}(z/|z|)⁻¹ (extended by 0 at z = 0) is a continuous solution: u²v³ = |z| · (z/|z|) = z. So the gap between C(C, C) and O(C) for spray-fibred systems is exactly the local germ condition.

**6.5 A unit system separating O(C) from C[z].** u·w = 1, u(0) = 1, u(1) = 2, written as u·w = 1, u = 1 + z·p, u = 2 + (z − 1)·q. The candidate component has fibre C* over every z (coordinates (u, p, q, w) with p, q determined by u off z ∈ {0, 1}; at z = 0 the fibre is u = w = q = 1 with p free, and the Jacobian of (uw − 1, u − 1 − zp, u − 2 − (z − 1)q) in (u, w, p, q) has rank 3 there, so V is still smooth over A¹; symmetrically at z = 1). Spray-fibred, germs exist; entire solution u = 2^z. No polynomial solution (a polynomial unit is constant).

**6.6 Twisted Danielewski families.** W : x·y = p(z, w) with p ∈ Q̄[z][w] squarefree in w over Q̄(z). Outside the finite set where the discriminant in w vanishes, the fields θ_1 = x ∂_w + p_w ∂_y and θ_2 = y ∂_w + p_w ∂_x are fibre-tangent, locally nilpotent (hence complete), and span the vertical tangent space at every point: at points with (x, y) ≠ (0, 0) by direct inspection, at x = y = 0 because p_w ≠ 0 at roots of p. So the family is spray-fibred though not isotrivial (the roots of p(z, ·) move). Theorem C decides entire solvability of every system of the form x·y = p(z, w) plus finitely many conditions defining such fibres. (These families were shown not to define the exponential relation in the repository package SplitGroupActionsAndRigidEntireWitnesses; Theorem A explains why: their entire solutions are as flexible as continuous ones.)

**6.7 Corollary (where an undecidability proof must live).** Suppose H10 over O(C) with coefficients in Q̄[z] is undecidable. Then for every computable reduction from the halting problem to entire solvability, infinitely many of the produced systems have a candidate component (in the sense of Lemma 3.1, after the reduction of Section 2) that is not spray-fibred and on which the local–global principle of Theorem A fails or is not known; more precisely, the set of instances where the algorithm of Section 5 answers yes but no entire solution exists is not recursive. Proof: on instances whose candidate components are all spray-fibred, the algorithm is correct; if it were correct on all but a recursive set of instances, entire solvability would be decidable. ∎

## 7. What is left

Fix a candidate component W (smooth generic fibre F, geometrically irreducible). Three regimes for the fibres over C ∖ B:

**(R1) Spray-fibred.** Decided by Theorem C.

**(R2) Hyperbolic.** If W_B is hyperbolically embedded in a relative compactification W̄ → P¹ (in Kobayashi's sense), Noguchi's extension theorem for hyperbolically embedded fibre spaces (J. Noguchi, Publ. RIMS 21 (1985) 27–46, and its sequels) says that holomorphic sections over C ∖ B extend meromorphically over B ∪ {∞}. An entire section is then a rational section that is entire, i.e. a polynomial section. So on such components O(C)-solvability equals C[z]-solvability, and decidability reduces to deciding polynomial points on hyperbolic families: Mordell–Lang/Lang-type finiteness over function fields with effective heights. In fibre dimension one this is the conditional decidability of the repository package PolynomialSectionsOfHyperbolicCurveFamilies. (We state (R2) as a reduction with a cited input; we did not check Noguchi's hypotheses in the non-proper higher-dimensional case beyond the hyperbolically embedded condition stated here.)

**(R3) Neither.** The dichotomy "Oka or hyperbolic" is false for fibres of dimension ≥ 2, so this regime is not empty. Kill-first answer to the question "is every remaining instance forced into hyperbolic or non-Oka non-hyperbolic fibres": not literally, because three kinds of fibre family fall outside (R1) and (R2):

- (R3a) Families with Oka fibres but no known local fibre-dominating sprays. Oka manifolds need not come with sprays, and non-locally-trivial families of Oka fibres need not have the Oka property for liftings (Forstnerič, survey of Oka theory, Example 6.6: the complement of the graph of a smooth non-holomorphic function in D × C; that example is not algebraic). Whether the local–global principle of Theorem A holds for every algebraic family over C ∖ B whose fibres are Oka is, as far as we found, not addressed in the literature. For fibres Cᵏ minus an algebraic subset of codimension ≥ 2, and for families that are stratified holomorphic fibre bundles with Oka fibres, the stratified Oka principle (Forstnerič, Pure Appl. Math. Q. 6 (2010)) suggests yes, but its statement requires a submersion everywhere, and we did not verify that its proof tolerates the ramified fibres over B.
- (R3b) Fibres that are neither Oka nor hyperbolic, but with entire curves confined to a proper algebraic subset uniformly in the family. Example: F = P² minus four lines in general position; every entire curve in F lies in one of the three diagonal lines (M. Green, Trans. AMS 169 (1972), via Borel's lemma). For the constant family C × F the entire solutions are constant or lie in a diagonal (≅ C*), which is spray-fibred; more generally complements of hyperplane arrangements embed in tori by the ratios of the linear forms, and all torus-witness systems are already decidable (repository package EntirePointsOnSubvarietiesOfTwistedTori).
- (R3c) The genuinely open part: families of fibres of dimension ≥ 2 that are neither Oka nor hyperbolically embedded and whose entire curves are Zariski dense in the fibres (for instance fibres that are products C × H with H hyperbolic twisted non-trivially over the base, or log K3 and log Enriques type surfaces containing Zariski-dense entire curves). Here neither the Oka principle nor the extension theorem applies.

A fibre product W = W' ×_{C∖B} W'' of a spray-fibred family W' and a hyperbolically embedded family W'' reduces to (R1) after substituting the (polynomial) sections of W'', but the reduction is effective only if the polynomial sections of W'' can be enumerated with a stopping rule, which again is the effective function-field Mordell–Lang question.

## 8. Open questions

1. Does the local–global principle of Theorem A hold for every candidate component whose fibres over C ∖ B are Oka manifolds (no local spray hypothesis)?
2. Is there a candidate component of regime (R3c) on which the local–global principle fails, i.e. a system with holomorphic germs at every bad point, a continuous solution holomorphic near the bad points, and no entire solution, whose fibres are not hyperbolic? Corollary 6.7 says any undecidability proof needs infinitely many of these.
3. Uniform version: is there a computable bound, in terms of the system, on the order of the jets at B that matter (the multiplicities in Proposition B suggest one)?
