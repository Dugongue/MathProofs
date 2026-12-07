# Proofs: homotopy domination and degree-one maps

Status: informal written proofs, self-checked and checked once by an independent pass. Not refereed.

Conventions. Spaces are simply connected finite simplicial complexes unless said otherwise. [E] denotes [hexagon:2612.00484](https://hexagonmath.org/abs/2612.00484), *Manin's bilinear conjecture and the decidability of map extension*. For a simply connected finite complex Y, d₀(Y) is the least degree in which the differential of the minimal Sullivan model is nonzero; d₀(Y) + 1 is the degree of the first relation of H*(Y; Q) on indecomposable generators, and d₀(Y) = ∞ exactly when Y is a rational H-space.

Used from [E]:

- **(E1)** If d₀ = d₀(Y) < ∞, there are a finite wedge of spheres A_Y, a map f_Y: A_Y → Y, and a computable family of simply connected complexes X(I) ⊇ A_Y with dim X(I) = d₀ + 1, indexed by instances I of a Σ⁰₁-complete problem, such that f_Y extends over X(I) exactly when I is solvable.
- **(E2)** Extension into Y is decidable on pairs of cohomological dimension at most d₀.
- **(E3)** If d₀ < ∞, there are a fixed simply connected pair (X, A) and computable maps f_{e,t}: A → Y such that f_{e,t} extends over X exactly when t ∈ W_e, while A → Y → Y[1/ℓ] extends over X for ℓ = 2, 3 and every (e, t).
- **(E4)** For every nonzero bilinear B: Z^m × Z^n → Z^p, solvability over Z of systems Σ a_{ij} B(u_i, v_j) = c is Σ⁰₁-complete. We use B(β, γ) = 2βγ.

## 1. Equivalence versus retraction

**Lemma 1.1 (extension is retraction).** Let f: A → Y and X ⊇ A. Put X′ = X ∪_A M, with M the mapping cylinder of f, so that Y ⊆ X′. Then f extends over X if and only if Y is a retract of X′. Moreover H*(X′, Y) ≅ H*(X, A), and X′ is simply connected when X and Y are and A is connected.

Proof.
- If F extends f, put r = F on X, r = f ∘ proj on the cylinder and r = id on Y.
- If r is a retraction, the cylinder gives a homotopy from r|A to f, and the homotopy extension property for (X, A) gives an extension of f.
- M deformation retracts to Y, so H*(X′, Y) ≅ H*(X′, M) ≅ H*(X, A) by excision. Simple connectivity is van Kampen. ∎

So retraction onto a fixed Y has the cutoff of [E]: decidable when the relative cohomological dimension is at most d₀(Y), by (E2), and Σ⁰₁-complete at d₀(Y) + 1, by (E1). This is the classical equivalence of extension and retraction and is recorded only for use below.

**Why this does not reach homotopy equivalence.** When an extension exists, X′ retracts onto Y. It need not be equivalent to any complex computable from the instance: S² is a retract of S² × S², which is not S² ∨ S² ∨ S⁴. Structurally, the equivalences X → X′ form a torsor under the group of self-equivalences of X, which is commensurable with an arithmetic group (Sullivan, Wilkerson). Deciding whether the torsor is empty is an orbit problem, and orbit problems for explicitly given arithmetic groups on rational representations are decidable (Grunewald–Segal). An extension problem fixes boundary values and asks for a map that need not be invertible; its solution sets are general Diophantine sets. Nabutovsky and Weinberger (1999) use exactly this to argue decidability of homotopy equivalence, stage by stage along the Postnikov tower. See the caveat in the README on how much of that argument is written out.

## 2. Domination

**Lemma 2.1 (rigidity).** Let Y be a simply connected finite Poincaré duality complex of formal dimension N, and X ⊇ Y a finite complex with H_N(X, Y; Z) = 0. Let i: Y → X and r: X → Y be maps such that r ∘ i is an isomorphism on H_N(Y). Then Y is a retract of X through the given inclusion i₀.

Proof.
- H_N(Y) = Z·[Y], and H_N(Y) → H_N(X) is onto because H_N(X, Y) = 0. So i_*[Y] = m·i₀_*[Y] for an integer m.
- ±[Y] = r_* i_*[Y] = m·deg(r ∘ i₀)·[Y]. Hence deg(r ∘ i₀) = ±1.
- A self-map g of degree ±1 of a Poincaré complex is onto in integral homology, because g_*(g^*a ∩ [Y]) = ±(a ∩ [Y]). An onto endomorphism of a finitely generated abelian group is an isomorphism. As Y is simply connected, g = r ∘ i₀ is a homotopy equivalence.
- g⁻¹ ∘ r is a left homotopy inverse of i₀, and i₀ is a cofibration, so it can be made a strict retraction. ∎

**Theorem 2.2.** Let Y be a simply connected finite Poincaré duality complex of formal dimension N with d₀(Y) < ∞ and d₀(Y) + 2 ≤ N. Then the set of simply connected finite complexes X that dominate Y is Σ⁰₁-complete.

Proof.
- Computably enumerable: search for simplicial maps i and r on subdivisions and test whether r ∘ i is an isomorphism on H_*(Y; Z). If so, r ∘ i is a self-equivalence g, and (g⁻¹ r) ∘ i ≃ id.
- Hard: for X = X(I) from (E1), form X′ as in Lemma 1.1 with f = f_Y. Then H_N(X′, Y) ≅ H_N(X, A_Y) = 0 since dim X = d₀ + 1 < N. If Y is dominated by X′, Lemma 2.1 makes Y a retract of X′, so f_Y extends and I is solvable. The converse is Lemma 1.1. ∎

**Example.** Y = S² × S³ has minimal model x₂, y₃, z₃ with ∂y = x², so d₀ = 3 and N = 5. The instances are (S² × S³) ∨ ⋁S² with 4-cells attached, of dimension 5.

**Scope.** The hypothesis holds for S² × S⁵, S² × S² × S², CP² × S³, and for Y₀ × S^M when Y₀ is a Poincaré complex of dimension N₀ with d₀(Y₀) < ∞ and M is odd with M ≥ max(3, d₀(Y₀) − N₀ + 2). It fails for S², S^{2k}, CP^n and S² × S², and it fails for S⁴ × S³ (d₀ = 7 = N).

**Proposition 2.3 (localization).** Let Y be as in Theorem 2.2 and take (X, A), f_{e,t} from (E3). Let X′_{e,t} be the complex of Lemma 1.1 for f_{e,t}. Then Y is dominated by X′_{e,t} exactly when t ∈ W_e, while for ℓ = 2, 3 the localization Y[1/ℓ] is always a homotopy retract of X′_{e,t}[1/ℓ].

Proof. The first statement is Theorem 2.2's argument. For the second, (E3) and the cylinder give ρ: X′ → Y[1/ℓ] restricting to the localization map on Y. The source is simply connected and the target is local, so ρ factors through X′[1/ℓ], and the universal property makes Y[1/ℓ] → X′[1/ℓ] → Y[1/ℓ] homotopic to the identity. ∎

**A negative example.** For Y = S² the instances of (E1) are X′ = (S²_y ∨ ⋁S²_{e_i} ∨ ⋁S²_{f_j}) ∪ ⋃ e⁴_k with e⁴_k attached along c_k·η_y − Σ a_{ij}[e_i, f_j]. A map X′ → S² is a vector (t, u, v) of degrees with c_k t² − 2Σ a_{ij} u_i v_j = 0. Retraction demands t = 1. Unspecified domination demands only a primitive vector, and (0, 0, (1, 0, …, 0)) always works. So S² is dominated by every such X′, and some rigidity hypothesis is needed.

## 3. Degree-one maps between closed manifolds

Fix p ≥ 5 and q ≥ p + 3. Put L = S² × S^p, Y = S² × S^p × S^q and N = p + q + 2.

**Theorem 3.1.** There is a computable map I ↦ M_I from systems

  2 Σ_{i,j ≤ r} a^{(k)}_{ij} u_i v_j = c_k  (1 ≤ k ≤ s)

with integer coefficients to closed simply connected PL N-manifolds such that M_I admits a map of degree ±1 to Y if and only if I is solvable over Z. Hence existence of a degree-one map between simply connected closed manifolds is Σ⁰₁-complete, already for the fixed target Y.

The systems are Σ⁰₁-complete by (E4). For membership, enumerate simplicial maps on subdivisions and compute the degree; the admissible inputs are themselves computably enumerable (vertex links are PL spheres, found by enumerating bistellar moves, and simple connectivity is semidecidable).

**Construction.**
- K = K_I is the 4-complex (S²_y ∨ ⋁S²_{e_i} ∨ ⋁S²_{f_j}) ∪ ⋃ e⁴_k, with e⁴_k attached along α_k = c_k·η_y − Σ a^{(k)}_{ij}[e_i, f_j], where η_y is the Hopf map into S²_y.
- L′ = L ∪_{S²} K, gluing S²_y to S² × pt.
- Embed L′ linearly in R^{N+1}. This is possible since N + 1 ≥ 2(p + 2) + 2. Take nested regular neighbourhoods N(L) ⊂ int N(L′) and put M_I = ∂N(L′), W = N(L′) ∖ int N(L). Then ∂W = M_I ⊔ −∂N(L).
- (H) ∂N(L) ≅ Y: in this range embeddings of L are unknotted, and the standard one has trivial normal bundle.
- Put X′ = Y ∪_{S²} K, gluing S²_y to S² × pt × pt.

**Facts.**
- (F0) (H) W ≃ X′ relative to Y. Sketch: N(L′) collapses to N(L) ∪ K, so W is equivalent to Y with K minus an open neighbourhood of S²_y glued on along the frontier Fr of that neighbourhood. Fr has dimension at most 3 and q ≥ 5, so the gluing map Fr → Y = L × S^q is homotopic to the retraction Fr → S²_y followed by the section S² × pt × pt.
- (F1) W is Y × I with one handle for each simplex of L′ outside L, of index at most 4. Dually it is M_I × I with handles of index at least N − 3. So (W, M_I) is (N − 4)-connected: M_I is simply connected, H^k(W) → H^k(M_I) is an isomorphism for k ≤ N − 5, and every map of a complex of dimension at most N − 4 into W deforms into M_I.
- (F2) The pair (X′, Y) has cells only in dimensions 2 and 4. So H^k(X′) → H^k(Y) is an isomorphism for k ≥ 5 and H²(X′) → H²(Y) is onto. The cohomology of Y sits in degrees 0, 2, p, p + 2, q, q + 2, p + q, N, which are distinct. Hence H^p(X′) = Z·z_p, H^q(X′) = Z·z_q and H^N(X′) ≅ H^N(Y).
- (F3) i_*[M_I] = i_*[Y] in H_N(W). So ⟨c|_M, [M_I]⟩ = ⟨c|_Y, [Y]⟩ for c ∈ H^N(W).
- (F4) For h: S²_y ∨ ⋁S² → S² with degrees (t; u; v), h_*(α_k) = (c_k t² − 2Σ a^{(k)}_{ij} u_i v_j)·η, up to one universal sign on the second term, absorbed into the sign of c_k.

**Proof of Theorem 3.1.**

Solvable ⇒ degree one.
- By (F4) a solution gives h: K → S² of degree 1 on S²_y. Make it the identity there.
- r = id_Y ∪ (h, pt, pt): X′ → Y is a retraction.
- Transport r to W by (F0) and restrict to M_I. By (F3), r_*[M_I] = r_*[Y] = [Y].

Degree one ⇒ solvable. Let g: M_I → Y have degree ±1, and let x, z_p, z_q generate the cohomology ring of Y.
- p, q and 2 are at most N − 5. By (F0)–(F2), g*x = a|_M for some a ∈ H²(W), g*z_p = λ·z_p|_M and g*z_q = μ·z_q|_M with integers λ, μ.
- Write a|_Y = t·x. By (F3), ±1 = ⟨g*(x z_p z_q), [M_I]⟩ = λμ·⟨a z_p z_q, [Y]⟩ = λμt. Hence t = ±1.
- dim K = 4 ≤ N − 4, so by (F1) the inclusion K ⊂ W deforms to a map j: K → M_I.
- h = pr_{S²} ∘ g ∘ j: K → S² pulls the generator back to a|_K. Its degree on S²_y is t = ±1. Let u_i, v_j be its degrees on the other spheres.
- h is defined on the 4-cells, so h_*(α_k) = 0. By (F4) with t² = 1, (u, v) solves I. ∎

**Remarks.**
- Lemma 2.1 cannot replace this argument: H_N(M, ·) never vanishes in the required way for a closed manifold of the same dimension.
- The target S² × S^m is not rigid under the construction. A 2-handle creates an S² × S^{N−2} summand, and when the 4-handles leave it alone, collapsing onto it is a degree-one map for every instance.
- A map of nonzero degree D gives t ≠ 0 and only a rational solution of the system.

## References

- E. H. Brown, *Finite computability of Postnikov complexes*, Ann. of Math. 65 (1957).
- M. Čadek, M. Krčál, J. Matoušek, L. Vokřínek, U. Wagner, *Extendability of continuous maps is undecidable*, Discrete Comput. Geom. 51 (2014).
- F. Grunewald, D. Segal, *Some general algorithms I: Arithmetic groups*, Ann. of Math. 112 (1980).
- F. Manin, *Rational homotopy type and computability*, Found. Comput. Math. (2023).
- A. Nabutovsky, S. Weinberger, *Algorithmic aspects of homeomorphism problems*, Contemp. Math. 231 (1999).
- D. Sullivan, *Infinitesimal computations in topology*, Publ. Math. IHÉS 47 (1977).
- C. Wilkerson, *Applications of minimal simplicial groups*, Topology 15 (1976).
- [E] [hexagon:2612.00484](https://hexagonmath.org/abs/2612.00484).
