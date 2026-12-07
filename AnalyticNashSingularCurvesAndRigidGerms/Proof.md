# Analytic and Nash functions on singular real curves, and rigid germ problems

Written proof, not independently audited.

This folder continues two earlier folders:
- `RealFunctionRingsDimensionDichotomy` ("the dichotomy folder");
- `RealFunctionRingsSingularCurves` ("the singular-curves folder").

Notation follows them. X ⊂ R^N is a real algebraic set of dimension ≤ 1 defined over the real algebraic numbers Q^rc. A system is P(x, y) = 0, with P ∈ Z[x₁,…,x_N, y₁,…,y_m]^s, and V := {(x, y) : x ∈ X, P(x, y) = 0}. For a ring R of functions on X, H10(R) asks whether V has a section with coordinates in R.

The rings concerned are:
- C^ω_loc(X): functions that near each point of X are restrictions of real-analytic germs;
- N_loc(X): the same with Nash germs.

## 0. Results

| # | Statement | Status |
|---|---|---|
| 1 | **Theorem 1.** For every real algebraic curve X over Q^rc (arbitrary singularities), H10(C^ω_loc(X)) and H10(N_loc(X)) are decidable, and a system is solvable in one ring iff it is solvable in the other. | PROVED (cited inputs listed in §6) |
| 1′ | With Theorem E of the singular-curves folder (C^ω_gl = C^ω_nb = C^ω_loc and N_gl = N_nb = N_loc on algebraic curves), all six analytic and Nash rings on X have the same solvable systems, and H10 is decidable for each. | PROVED (from 1 and that folder's Theorem E) |
| 2 | **Theorem 2 (rigid germ problems).** Fix n ≥ 1 and 0 ≤ k < ∞. Restrict to systems whose solution set V ⊂ R^n × R^m has finite fibres over a dense subset of some punctured neighbourhood of 0. For these, solvability in germs at 0 of C^k functions is decidable. The same holds for C^k(U), U ⊂ R^n open semialgebraic over Q^rc. | PROVED |
| — | C⁰/C^k germs at 0 ∈ R² for general systems (positive-dimensional generic fibres) | OPEN |
| — | C^k, 2 ≤ k < ∞, on curves with cusps or tacnodes | OPEN (§5) |

Theorem 1 is the dichotomy folder's Theorem 6, which was stated there at sketch level. The new ingredients are:
- a complete conductor lemma (§1);
- a chain of singular loci replacing an unspecified "resolution tree" (§2);
- an algebraic, computable description of the jet sets (§3).

---

## 1. Local structure at a point of the curve

Let X₁ be the set of non-isolated points of X; it is closed, and X ∖ X₁ is finite. Let C be the Zariski closure of X₁: a reduced curve over Q^rc whose real points lie in X. Let ν: C^ν → C be its normalisation.
- C^ν is a smooth affine curve over Q^rc. Embed it in affine space so that x₁,…,x_N are the first coordinates and ν is the projection.
- Put X̃ := C^ν(R) ⊂ R^{N′}. It is a closed nonsingular real algebraic set. Each of its points has a 1-dimensional neighbourhood, since C^ν is smooth of dimension 1.
- S := Sing(C)(R) ∩ X₁ is finite, and ν is an isomorphism of schemes over C ∖ Sing C.

**Lemma 1.1.** ν(X̃) = X₁. Over a ∈ X₁ ∖ S, ν restricts to a Nash diffeomorphism from a neighbourhood of the unique point of ν^{−1}(a) ∩ X̃ onto a neighbourhood of a in X. ν: X̃ → X₁ is proper with finite fibres.

*Proof.*
- ν is finite, so it is proper on real points with finite fibres.
- ν(X̃) ⊂ X₁: a point of X̃ is a limit of points b with ν(b) ∉ Sing C. Such ν(b) is a smooth real point of the curve C, so it has a 1-dimensional real neighbourhood and lies in X₁, which is closed.
- ν(X̃) ⊃ X₁: ν(X̃) is closed, and it contains X₁ ∖ S, which is dense in X₁ because X₁ has no isolated points.
- The last claim holds because ν is an isomorphism over C ∖ Sing C. ∎

Fix a ∈ X₁ and let b₁,…,b_r be the points of ν^{−1}(a) ∩ X̃ (r ≥ 1).
- For each i, choose a linear form ℓ_i with ℓ_i(b_i) = 0 whose restriction to X̃ has non-zero differential at b_i. Then τ_i := ℓ_i|_{X̃} is a Nash coordinate at b_i.
- Let γ_i := ν∘τ_i^{−1}: (−δ, δ) → X be the resulting Nash arc, with γ_i(0) = a.
- By properness, X ∩ U = ⋃_i γ_i((−δ, δ)) for a small neighbourhood U of a.

Let 𝒪 denote R{x − a} (convergent) or R⟨x − a⟩ (Nash). Let 𝒪_τ denote R{τ} or R⟨τ⟩ respectively. Let I_a ⊂ 𝒪 be the ideal of germs vanishing on X near a, and let

  ρ_a: 𝒪/I_a → ∏_i 𝒪_τ,  G ↦ (G∘γ_i)_i.

ρ_a is injective by the last display.

**Lemma 1.2 (conductor).** There is c = c_a ≥ 1 with ∏_i τ^c 𝒪_τ ⊂ ρ_a(𝒪/I_a). Let W_a ⊂ ∏_i R[τ]/(τ^c) be the image of the polynomials R[x]. Then ρ_a(𝒪/I_a) = {(g_i) : (g_i mod τ^c) ∈ W_a}. Both c_a and W_a are the same for 𝒪 = R{x − a} and 𝒪 = R⟨x − a⟩.

*Proof.*
1. *Formal statement.* Let R_a be the local ring of C at a over R. It is reduced and excellent. Its normalisation is the semilocal ring of C^ν at the points over a, a finite R_a-module.
   - The conductor 𝔠 ⊂ R_a contains a non-zero-divisor and is an ideal of the normalisation. Hence 𝔠 contains ∏_b 𝔪_b^{c} for some c, the product running over all closed points b over a, real or not.
   - Completion: R̂_a = R[[x − a]]/I(C)R[[x − a]]. The completed normalisation is ∏_b Ô_b, with Ô_b = R[[τ_b]] for real b and Ô_b ≅ C[[τ_b]] for non-real b (excellence: normalisation commutes with completion). The completed conductor 𝔠̂ contains ∏_b 𝔪̂_b^c.
   - Let g_i ∈ τ^c R[[τ]] be given for the real points b_i. Put g_b := 0 at the non-real b. This gives an element of R̂_a, i.e. some G ∈ R[[x − a]] with G∘γ_i = g_i for all i.
2. *Passing to 𝒪.*
   - A := 𝒪/I_a → Ā := ∏ 𝒪_τ is module-finite: each 𝒪_τ is finite over 𝒪 by Weierstrass division with respect to a coordinate x_j − a_j of finite order along γ_i.
   - Completion is faithfully flat over the Noetherian ring A, and Ā/A is finite. So Ann_A(Ā/A) ⊗ Â = Ann_Â(Â̄/Â), and the completion of A is R[[x − a]]/I_a R[[x − a]], the image of R[[x − a]] in ∏ R[[τ]].
   - By step 1, Ann_Â(Â̄/Â) contains ∏ τ^c R[[τ]]. Hence the Ā-ideal Ann_A(Ā/A) is of the form ∏ τ^{c_i} 𝒪_τ with all c_i ≤ c.
3. *Image modulo the conductor.* The image of 𝔪_x^c lies in ∏ τ^c 𝒪_τ. Polynomials surject onto 𝒪/𝔪_x^c. So the image modulo ∏ τ^c is W_a, and an element is in the image iff its class modulo τ^c lies in W_a. ∎

**Lemma 1.3 (descent).** Let f: X₁ → R^m and F := f∘ν: X̃ → R^m. Then f ∈ C^ω_loc(X₁)^m (resp. N_loc) iff:
- F is analytic (resp. Nash) on X̃; and
- for every a ∈ S, ((F∘τ_i^{−1}) mod τ^{c_a})_i ∈ W_a ⊗ R^m.

The second condition implies that F takes one value on ν^{−1}(a), because W_a consists of jets with equal constant terms.

*Proof.*
- (⇒) If f = G near a, then F∘τ_i^{−1} = G∘γ_i. Subtracting the Taylor polynomial of G of degree < c_a gives the jet condition (Lemma 1.2, step 3).
- (⇐), a ∈ S: pick a polynomial T realising the jets. By Lemma 1.2, (F∘τ_i^{−1} − T∘γ_i)_i = ρ_a(G) for a germ G ∈ 𝒪. Then f = T + G on X near a.
- (⇐), a ∉ S: X is a Nash curve near a, and f = F∘(ν|)^{−1} is analytic (Nash) on it. It extends locally through a Nash tubular retraction. ∎

## 2. Analytic sections live on resolved singular strata

Let Ṽ ⊂ X̃ × R^m be defined by P(ν(t), y) = 0. Its scheme over Q^rc is cut out in C^ν × A^m.
- Let 𝒱₀ be its reduced subscheme, and 𝒱_{j+1} := (Sing 𝒱_j)_red. Over a perfect field the singular locus of a reduced scheme is closed and nowhere dense, so dim 𝒱_{j+1} < dim 𝒱_j and the chain ends after finitely many steps.
- For each j let σ_j: 𝒱̃_j → 𝒱_j be a resolution of singularities:
  - 𝒱̃_j is smooth over Q^rc;
  - σ_j is projective, hence proper;
  - σ_j is an isomorphism over 𝒱_j ∖ Sing 𝒱_j.
  For example, resolve each irreducible component and take the disjoint union. A regular point lies on only one component, at which that component is regular.
- The chain and the resolutions are computable: Gröbner bases over a real number field; the Jacobian criterion on an equidimensional decomposition; constructive resolution.
- Put M_j := 𝒱̃_j(R). It is a nonsingular real algebraic set, embedded in some R^{n_j}: real points of a projective-over-affine variety are affine. Put φ_j := pr_t∘σ_j: M_j → X̃, a regular map.
- Put M_j° := {q ∈ M_j : dφ_j(q) ≠ 0}, an open semialgebraic set on which φ_j is a Nash submersion.

**Lemma 2.1 (lifting).** Let K be a connected component of X̃ and F: K → R^m analytic with P(ν(t), F(t)) ≡ 0. Then there are j and an analytic F̃: K → M_j° with φ_j∘F̃ = id_K and pr_y∘σ_j∘F̃ = F.

*Proof.*
1. Γ(t) := (t, F(t)) lies in 𝒱₀(R). Let j be maximal with Γ(K) ⊂ 𝒱_j(R).
2. The set D := Γ^{−1}(Sing 𝒱_j) is the common zero set on K of the analytic functions g∘Γ, g running over generators of the ideal of Sing 𝒱_j. Not all of them vanish identically, by maximality of j. K is a connected analytic curve, so D is discrete.
3. On K ∖ D put F̃ := σ_j^{−1}∘Γ. It is analytic, because σ_j is an isomorphism over the regular locus.
4. At d ∈ D, let τ be an analytic coordinate. Γ gives a morphism Spec R{τ} → 𝒱_j. Its generic point maps into 𝒱_j ∖ Sing 𝒱_j, because some g∘Γ is a unit in R({τ}).
5. σ_j is proper, so the valuative criterion lifts Spec R{τ} to 𝒱̃_j. In an affine chart containing the image of the closed point, the coordinates of the lift lie in R{τ}. So they define an analytic arc through a real point.
6. For τ ≠ 0, this arc maps to Γ(τ) ∈ 𝒱_j ∖ Sing 𝒱_j, where σ_j is injective. So the arc equals F̃(τ), and F̃ extends analytically across d.
7. Finally φ_j∘F̃ = pr_t∘Γ = id_K, so dφ_j(F̃(t)) ≠ 0 and F̃(K) ⊂ M_j°. ∎

**Lemma 2.2 (Nash correction with jets).** Let K be a component of X̃, B_K ⊂ K finite, and c ≥ 1. Let s: K → M_j° be a continuous semialgebraic section of φ_j that is Nash near B_K. Then φ_j has a Nash section s′: K → M_j with s′ − s = O(τ^c) at every b ∈ B_K.

*Proof.*
1. *Interpolation.* By the Chinese remainder theorem in the coordinate ring of the smooth affine curve C^ν, there is a polynomial map Π with Π − s = O(τ^{2c+1}) at each b ∈ B_K.
2. Put h_B := ∏_{b ∈ B_K} |x − b|^{2c}, a polynomial. Then e := (s − Π)/h_B is continuous semialgebraic on K, with e = 0 on B_K.
3. Let ε > 0 be continuous semialgebraic, to be fixed in step 5. Efroymson's approximation theorem on the Nash manifold K gives a Nash k with |k − e| < ε/(1 + h_B).
4. Put h := Π + h_B k. Then |h − s| < ε. Near each b ∈ B_K, h − s is Nash and bounded by C|τ|^{2c}, hence O(τ^{2c}).
5. Apply the construction in the proof of the dichotomy folder's Lemma 3.2:
   - ρ is a Nash tubular retraction onto M_j, and v is the Nash field on M_j° with dφ_j(v) = unit tangent;
   - λ(x, q) is defined by the implicit function theorem;
   - Θ(x, q) := ρ(q + λ(x, q)v(q));
   - choose ε so that Θ(x, h(x)) is defined, and put s′(x) := Θ(x, h(x)).
   Then φ_j∘s′ = id_K and s′ is Nash.
6. Since Θ(x, s(x)) = s(x) wherever s is a section, s′ − s = Θ(x, h) − Θ(x, s) near b. This is Nash and bounded by Lip(Θ)|h − s| = O(|τ|^{2c}), hence O(τ^c). ∎

## 3. Jet sets

Fix a component K, a point b ∈ K, its coordinate τ = ℓ|_K, and j. Let g₁,…,g_r be the defining equations of the smooth scheme 𝒱̃_j in its chart near the relevant points. They are output by the resolution algorithm and have Q^rc coefficients.

Define J_j(b) as the set of pairs (q, η) such that:
- q ∈ M_j°, φ_j(q) = b, and η ∈ (R[τ]/τ^c)^m;
- there is a polynomial curve u(τ) = q + Σ_{1≤i<c} u_i τ^i with g(u(τ)) ≡ 0 and ℓ(φ_j(u(τ))) ≡ τ mod τ^c;
- η ≡ pr_y∘σ_j(u(τ)) mod τ^c, the composite being expanded as a power series. This is legitimate because σ_j is regular, a quotient of polynomials whose denominator is non-zero at q.

J_j(b) is semialgebraic and given by an explicit first-order formula with Q^rc parameters.

**Lemma 3.1.** (q, η) ∈ J_j(b) iff there is a Nash section germ σ of φ_j at b with σ(b) = q and pr_y∘σ_j∘σ ≡ η mod τ^c. The same holds with "analytic" in place of "Nash".

*Proof.*
- (⇐) Take u to be the Taylor polynomial of σ.
- (⇒)
  1. M_j is smooth at q, so near q it is the graph w = ψ(v) of a Nash map in suitable linear coordinates.
  2. The conditions g(u) ≡ 0 mod τ^c determine the w-part of the jet from the v-part, order by order.
  3. So the curve c(τ) := (v(τ), ψ(v(τ))), with v the v-part of u, is a Nash curve in M_j with c ≡ u mod τ^c.
  4. θ(τ) := ℓ(φ_j(c(τ))) = τ + O(τ^c) is a Nash germ with θ′(0) = 1. Hence σ := c∘θ^{−1} is a Nash section germ with σ ≡ c ≡ u mod τ^c. ∎

## 4. Theorem 1

Let B := ν^{−1}(S) ∩ X̃ and B_K := B ∩ K. For a ∈ S write c := max_a c_a.

**Theorem 1.** The following are equivalent:
- (i) V has a section in C^ω_loc(X)^m;
- (ii) V has a section in N_loc(X)^m;
- (iii) every fibre over the finite set X ∖ X₁ is non-empty, and there are:
  - an index j_K for every component K of X̃,
  - a pair (q_b, η_b) ∈ J_{j_K}(b) for every b ∈ B_K,
  
  such that:
  - (α) for every K, φ_{j_K}: M_{j_K}° → K has a continuous section through all q_b, b ∈ B_K;
  - (β) for every a ∈ S, (η_{b_i})_{b_i ∈ ν^{−1}(a)} ∈ W_a ⊗ R^m.

The problem is decidable.

*Proof.*
- **Isolated points.** For a ∈ X ∖ X₁, the germ of X at a is {a}, and any value is the restriction of a constant germ. So isolated points impose exactly the non-emptiness condition. From now on we work over X₁.
- **(i) ⇒ (iii).**
  - By Lemma 1.3, F := f∘ν is analytic on X̃ and satisfies (β) with η_b the jets of F at b.
  - On each component K, Lemma 2.1 gives j_K and an analytic lift F̃: K → M°_{j_K}.
  - Put q_b := F̃(b). Then (q_b, η_b) ∈ J(b) by Lemma 3.1 (analytic case), and F̃ is the continuous section required in (α).
- **(iii) ⇒ (ii).**
  1. Let s_K be a continuous section as in (α). By Lemma 3.1 there are Nash section germs σ_b at q_b with jets η_b.
  2. φ is a submersion at q_b, so a Nash chart near q_b is a product (interval) × (ball) with φ the first coordinate. In this chart, replace s_K by a cut-off convex combination equal to σ_b near b. The result is still a continuous semialgebraic section, and now it is Nash near B_K.
  3. Lemma 2.2 gives a Nash section s′ with the same jets modulo τ^c at B_K.
  4. F := pr_y∘σ_{j_K}∘s′ is a Nash section of Ṽ over K with the jets η_b at B_K.
  5. By (β) and Lemma 1.3, f := F∘ν^{−1} is well defined and lies in N_loc(X₁)^m. Extend f to the isolated points by any fibre elements.
- **(ii) ⇒ (i)** is trivial.
- **Decidability.**
  - The data X̃, ν, S, the b_i, ℓ_i, c_a and W_a depend only on X. They are finitely many real algebraic numbers and polynomials, fixed once for all systems.
  - The chain 𝒱_j and the resolutions M_j, φ_j are computed from the system (§2).
  - For each of the finitely many choices (j_K)_K, condition (iii) is a first-order sentence over Q^rc:
    - J(b) is first-order (§3);
    - (β) is linear;
    - (α) is the dichotomy folder's Theorem 2 (continuous sections over curves, finite constraint problem) applied to the semialgebraic family {(t, q) : q ∈ M_j°, φ_j(q) = t} over K, with the b ∈ B_K added as vertices. That proof shows that the set of admissible vertex values is defined by a first-order formula, a finite disjunction over the component choices, and that every admissible choice of vertex values is realised by a continuous semialgebraic section with exactly those values.
  - Tarski–Seidenberg decides each sentence. ∎

**Corollary 1′.** By the singular-curves folder's Theorem E (on algebraic curves, C^ω_gl = C^ω_nb = C^ω_loc and N_gl = N_nb = N_loc), all six analytic and Nash rings have the solvable systems of Theorem 1, and H10 is decidable for each. This removes the condition "Theorem 6 at sketch level" from that folder's Corollary E′.

## 5. Rigid germ problems; why the general germ problem in R² and C^k at cusps stay open

**Theorem 2.** Fix n ≥ 1 and 0 ≤ k < ∞. There is an algorithm deciding the following for systems P(x, y) = 0 over Z[x₁,…,x_n] whose solution set V ⊂ R^n × R^m has finite fibres over a dense subset of B*_η := B_η ∖ {0}, for some η > 0. (This hypothesis is itself decidable.) The question: is there a C^k germ f at 0 with P(x, f(x)) ≡ 0 near 0?

*Proof.*
1. *Cells.* Take a cylindrical algebraic decomposition of R^{n+m}, with the base coordinates first, adapted to V. Let 𝒞 be the induced decomposition of R^n, refined to be adapted to the semialgebraic set of points with finite fibre.
   - The "rigid" cells are the n-dimensional cells of 𝒞 over which fibres are finite. Near 0 they are dense in B*_η, by hypothesis and because a semialgebraic set with empty interior has dimension < n.
   - Over a rigid cell Q, every cell of V above Q has zero-dimensional fibres. So it is the graph of a continuous semialgebraic map Q → R^m (iterated sections). These finitely many disjoint graphs, the *sheets* of Q, are given by explicit formulas.
2. *Connectedness at small radius.* By the local conic structure theorem compatible with finitely many subsets (BCR 9.3.6), there is ε > 0 such that for all 0 < δ ≤ ε, each cell meets B*_δ in a set homeomorphic, preserving |x|, to (0, δ) × (cell ∩ S_ε).
   - So the connected components Q₁,…,Q_p of the rigid cells inside B*_ε restrict to the connected components of the rigid cells inside B*_δ, with the same sheets.
   - ε can be computed from a Hardt trivialisation of |x| on the cells, which is effective via cylindrical decomposition. The only requirement is to stay below the finitely many exceptional values.
3. *Criterion.* A C^k germ section exists iff there are a sheet g_ℓ on each Q_ℓ and 0 < δ ≤ ε such that the function g on U_δ := ⋃_ℓ (Q_ℓ ∩ B_δ), equal to g_ℓ on Q_ℓ ∩ B_δ, extends to a C^k function on B_δ.
   - Necessity: a continuous section on B_δ, restricted to the connected set Q_ℓ ∩ B_δ, has connected graph inside the disjoint union of the finitely many closed-and-open sheets. So it is one sheet.
   - Sufficiency: U_δ is dense in B_δ, and V is closed, so the continuous extension is a section.
4. *First-order.* For a definable g on a dense open subset of B_δ, the following is expressible by a first-order formula in δ: "g extends continuously to B_δ, and the extension has continuous partial derivatives of all orders ≤ k on B_δ". Partial derivatives of definable functions are definable by explicit ε–η formulas, built inductively up to order k.
   - There are finitely many sheet choices, and ∃δ is one more quantifier. Decide by Tarski–Seidenberg.
5. *Open sets.* For C^k(U) with U open semialgebraic: use the components of the rigid cells in U, with no radius, and the same argument. ∎

*Remarks.*
- (a) For n ≥ 3 the undecidable germ systems of the dichotomy folder (Theorem 8) have positive-dimensional generic fibres, as Theorem 2 requires. Theorem 2 shows more generally that every undecidable family on an open set or germ must have positive-dimensional generic fibres.
- (b) For n = 2 and general systems (G4) the problem remains open. Over a sector cell the section is a map into a positive-dimensional fibre, and matching at the boundary arcs needs control of how a trivialisation over an open 2-cell attaches to its boundary.
  - A trivialisation in the radial variable does not respect the section structure over the circles. Example: the Z-shaped set in [0, 1] × R made of three segments, (0,0)–(1,0), (1,0)–(0,1) and (0,1)–(1,1). It contains a path from (0, 0) to (1, 1) whose projection covers [0, 1], but it has no section over [0, 1] with those endpoints.
  - A uniform boundary-triviality lemma for families of semialgebraic sets over a two-dimensional base, near a point, would suffice. We did not prove one.
- (c) **C^k on curves, 2 ≤ k < ∞, at cusps and tacnodes (open).** Bierstone and Campesato (arXiv:2610.07210, 2026), building on Fefferman and Luli (arXiv:2101.06334, plane case), prove the following for one-dimensional semialgebraic X:
  - linear systems A·F = B for Whitney fields with semialgebraic coefficients have a semialgebraic C^m solution whenever they have a C^m solution;
  - in particular a semialgebraic function on a curve with a C^m extension has a semialgebraic C^m extension.

  The H10 constraint P(x, f(x)) = 0 is a non-convex pointwise constraint on the 0-jet, which neither result covers.

  Even for rigid systems on curves, where the candidate functions are finitely many semialgebraic f, deciding whether f is a C^k restriction quantifies over semialgebraic Whitney fields. Without a complexity bound this is not first-order. What is missing is a uniform version of the Bierstone–Campesato theorem: bounded complexity in definable families.

  At the cusp y² = x³, write f = u ± v on the two half-branches. The Taylor term y³F₃(x)/6 with F₃ ∈ C^{k−3} contributes t³F₃(t) to v/t^{3/2}. So the restriction class carries mixed-order weights and is not a finite-jet or plain C^r condition.

## 6. Inputs

- Hironaka, resolution of singularities in characteristic 0. Constructive versions: Villamayor (1989), Bierstone–Milman (1997).
- Excellence of local rings of finite type and of R{x}, R⟨x⟩; normalisation commutes with completion; conductor of a reduced excellent ring (Matsumura, *Commutative Ring Theory*; EGA IV 7.8).
- Valuative criterion of properness (EGA II 7.3.8).
- Bochnak–Coste–Roy, *Real Algebraic Geometry*:
  - semialgebraic choice;
  - Efroymson approximation (8.8);
  - Nash tubular neighbourhoods (8.9);
  - local conic structure (9.3.6);
  - Hardt triviality (9.3.2);
  - Tarski–Seidenberg;
  - cylindrical decomposition.
- The dichotomy folder: Theorem 2 (continuous sections over curves) and Lemma 3.2 (Nash correction over a curve), both with complete written proofs there.
- The singular-curves folder: Theorem E.
- E. Bierstone, J.-B. Campesato, *C^m solutions of semialgebraic equations on curves*, arXiv:2610.07210. C. Fefferman, G. K. Luli, *C^m semialgebraic sections over the plane*, J. Math. Soc. Japan 74 (2022), arXiv:2101.06334. (Context for §5(c); not used in proofs.)

## 7. Weakest steps

1. The computability claims (chain of singular loci, constructive resolution, conic-structure radius) rest on cited algorithms. Existence of the objects is classical.
2. Lemma 1.2, step 2 uses flat base change of annihilators and Weierstrass finiteness for analytic and Nash algebras. These are standard, but they are cited rather than reproved.
3. Theorem 1 inherits the written-proof status of the dichotomy folder's Theorem 2 and Lemma 3.2.
