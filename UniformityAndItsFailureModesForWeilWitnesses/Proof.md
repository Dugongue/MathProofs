# Uniformity and its failure modes for Weil witnesses: definitions, statements, proofs

Status line: written proof, not independently audited; partial results. The Weil frontier remains open. Nothing below proves or refutes the Hodge conjecture for non-split Weil sixfolds or for Weil eightfolds. The new content: a cancellation-free form of the witness function, a list of lower-bound methods that provably cannot refute generic HC for Weil classes, a polarization-switch theorem that enlarges the known-algebraic loci in non-split sixfold families, a decidable finite check for each fixed bound, and a quantitative dichotomy (either the uniform bound (U) holds, or the bounded-witness loci have polynomially growing degree).

Labels: PROVED, CONDITIONAL on X, OPEN, KILLED.

Notation as in HodgeSandwichAndUniformWitnessReductions (Setting W, Theorem B, Theorem C) and WeilFrontierObstacleErasure (Theorems 1, 2, 5). Fix (n, K, δ), K = ℚ(√−d), the connected Shimura variety S⁰ of polarized Weil 2n-folds (A_t, η_t, Θ_t) with lattice Λ_t = H_1(A_t,ℤ) and hermitian form H of signature (n,n), discriminant δ, the rank-2 local system W_t = ∧^{2n}_K H¹(A_t,ℚ), the dense set T_E of points K-isogenous to E^{2n}, and D(t) the least witness complexity for a nonzero element of W_t.

---

## 1. The Weil projector: D is a single-subvariety invariant

Choose a ∈ O_K with σ(a)/σ̄(a) not a root of unity (exists for every K, e.g. a generator of a power of a split prime ideal, as in WeilFrontierObstacleErasure Thm 2 step 4).

**Lemma 1.1 (Weil projector). PROVED.** There is P ∈ ℚ[x] of degree ≤ 2n, depending only on (n, K, a), such that P(η(a)^*) acts on H^{2n}(A_t,ℚ) as the projection π_W onto W_t along the sum of the other η(a)^*-eigenspaces, for every t.

*Proof.* Over ℂ, H¹(A,ℚ)⊗ℂ = V_σ ⊕ V_σ̄ (η-eigenspaces, each of dimension 2n), and H^{2n}⊗ℂ = ⊕_{i=0}^{2n} ∧^iV_σ ⊗ ∧^{2n−i}V_σ̄, on which η(a)^* acts by λ_i = σ(a)^i σ̄(a)^{2n−i}. W⊗ℂ = ∧^{2n}V_σ ⊕ ∧^{2n}V_σ̄ is the sum of the λ_{2n} and λ_0 eigenspaces. λ_i = λ_j forces (σ(a)/σ̄(a))^{i−j} = 1, so i = j. Let P be the Lagrange polynomial with P(λ_0) = P(λ_{2n}) = 1 and P(λ_i) = 0 for 0 < i < 2n. Complex conjugation swaps λ_i and λ_{2n−i} and preserves the prescribed values, so P has rational coefficients. ∎

Define δ_W(t) = min{deg_Θ Z : Z ⊂ A_t irreducible of dimension n, π_W[Z] ≠ 0} ∈ ℕ ∪ {∞}.

**Theorem 1.2 (cancellation-free form). PROVED.** With C₀ = m_P Σ_j |p_j| N(a)^{nj} (P = Σ p_j x^j, m_P a common denominator), for every t:
  δ_W(t) ≤ D(t) ≤ C₀ · δ_W(t).

*Proof.* Lower bound: if m v = [Z⁺] − [Z⁻] with 0 ≠ v ∈ W_t, then π_W[Z⁺] ≠ π_W[Z⁻], so some irreducible component of Z⁺ or Z⁻ (degree ≤ D(t)) has nonzero W-projection. Upper bound: for f = η(b) we have f^*Θ ≡ N(b)Θ and deg f = N(b)^{2n}, so for an n-cycle Z, deg_Θ f^*Z = ∫ f^*[Z]·(f^*Θ)^n / N(b)^n = deg f · deg Z / N(b)^n = N(b)^n deg Z. Given Z with π_W[Z] ≠ 0, put Z^± = Σ_{±p_j>0} m_P|p_j| η(a^j)^*Z. Then [Z⁺] − [Z⁻] = m_P π_W[Z], a nonzero element of W_t times m_P, and the complexity is ≤ C₀ deg Z. ∎

**Corollary 1.3. PROVED.** (U) for (n, K, δ) ⟺ there are B and a Zariski-dense T ⊆ S⁰ such that every A_t, t ∈ T, contains one irreducible n-dimensional subvariety of degree ≤ B with nonzero Weil component. No cancellation between cycles is ever needed: the projector is a fixed correspondence on the whole family.

**Proposition 1.4 (abelian-subvariety witnesses). PROVED.** An abelian subvariety B ⊂ A_t of dimension n has π_W[B] ≠ 0 iff U = H_1(B,ℚ) is η-totally real (U ∩ η(√−d)U = 0, i.e. B ∩ η(√−d)B finite). Then deg_Θ B = n!·|Pf(E|_{U∩Λ_t})|.

*Proof.* [B] is the decomposable vector ∧^{2n}Ann(U) up to sign. Its component in ∧^{2n}V_σ is nonzero iff the projection of Ann(U)_ℂ to V_σ along V_σ̄ is injective, iff Ann(U)_ℂ ∩ V_σ̄ = 0. If U is η-stable this intersection is the σ̄-part of Ann(U), nonzero. If U ⊕ ηU = V, a direct computation (write x = u₁ + ηu₂ with u_i ∈ U_ℂ; x ∈ V_σ̄ forces u₁ = −√−d u₂, so x ∈ U_ℂ only if u₂ = 0) gives intersection 0; the same holds for Ann(U), which is η-totally real in V^* when U is. Mixed cases (U ∩ ηU ≠ 0 but ≠ U) contain a nonzero η-stable subspace U ∩ ηU, and then Ann(U)_ℂ ∩ V_σ̄ ⊇ the σ̄-part of Ann(U + ηU) ≠ 0 because U + ηU ≠ V for dimension reasons (dim U = 2n, dim(U ∩ ηU) > 0). The degree formula is Riemann–Roch on B. ∎

**Proposition 1.5 (Serre-tensor forms detect splitness). PROVED.** The hermitian space (V, H) is split ⟺ there is an η-totally-real ℚ-subspace U of dimension 2n with H(U,U) ⊆ √−d·ℚ. On the corresponding special subvariety (points A ≅ B ⊗ O_K up to isogeny, B an arbitrary polarized abelian n-fold, dimension n(n+1)/2), [B × 0] is a Weil witness of constant degree.

*Proof.* If H|_U = √−d·A with A alternating nondegenerate, then H on V = K⊗U has determinant (√−d)^{2n} det A = (−d)^n Pf(A)² ≡ (−1)^n mod N(K^×), i.e. split. Conversely, with a hyperbolic basis e_i, f_i (H(e_i,f_j) = δ_ij, other pairings 0), U = span_ℚ(e_i, √−d f_i) works. On points where U is a sub-Hodge structure, B = U_ℝ/(U∩Λ) is an abelian subvariety, Proposition 1.4 applies, and its degree is locally constant. ∎

Consequence: in non-split families every abelian-subvariety witness has H|_U with nonzero real part. This is one δ-sensitive feature that a refutation could use; it is the subspace form of the Witt-index dichotomy (WeilFrontierObstacleErasure, Thm 1).

---

## 2. What a refutation of generic HC for Weil classes would have to avoid

### 2.1 The refutation cascade

**Theorem 2.1 (generalized ladder). PROVED.** Fix K. If the Weil classes are algebraic at a very general point of Sh(n+1, d) for one discriminant d (split or not), then the Weil classes are algebraic on every Weil 2n-fold over K, of every discriminant.

*Proof.* WeilFrontierObstacleErasure Theorem 2, steps 2–4, never use splitness of the larger family. Step 1 only needs a product point A × S in Sh(n+1, d): given A of discriminant d_A (sign (−1)^n), choose a Weil surface S with hermitian form ⟨1, −c⟩ where c = −d/d_A. Since d has sign (−1)^{n+1} and d_A has sign (−1)^n, c > 0, and det(H_A ⊥ ⟨1,−c⟩) = −c·d_A = d. Then A × S lies in Sh(n+1, d) by Landherr, and steps 2–4 apply verbatim. ∎

**Corollary 2.2. PROVED.** A proof that D is unbounded on every Zariski-dense subset of T_E for one (3, K, δ) would refute generic HC for Weil classes on Sh(m, d) for every m ≥ 4 and every d over the same K. In particular it would show that the eightfold criterion (M4) together with the eightfold Buchweitz–Flenner step can never hold over K. Any proposed lower-bound mechanism on a sixfold family must therefore also be valid on every larger family over K.

### 2.2 Boundedness on known loci

**Lemma 2.3 (Baire on subvarieties). PROVED.** If Z ⊆ S⁰ is an irreducible closed subvariety and D(t) < ∞ on a non-meagre subset of Z, then D is bounded on Z.

*Proof.* Theorem B applied to the restricted family over Z: Z ∩ S_B is closed, and Z is covered (up to a meagre set) by the countable union of the Z ∩ S_B; some Z ∩ S_B is non-meagre, hence equal to Z. ∎

**Theorem 2.4 (polarization switch). PROVED, given Markman 2502.03415.** Let n = 3 and δ arbitrary. Suppose (V, H) has an H-orthogonal decomposition V = V₁ ⊥ V₂ into K-subspaces with dim_K V₁ odd, which is a decomposition of Hodge structures at t (t lies on the special subvariety of type U(V₁) × U(V₂)). Then the Weil classes of A_t are algebraic. The maximal such loci in Sh(3, δ) are the 6-dimensional subvarieties of type U(1,0) × U(2,3) and U(0,1) × U(3,2) (points isogenous to E′ × B with E′ a CM elliptic curve and B a 5-fold with K-action of signature (2,3)); the (1,2)/(2,1) splittings give 4-dimensional loci. On each such locus D is bounded (Lemma 2.3).

*Proof.* W_t = ∧^6_K H¹(A_t,ℚ) depends only on (A_t, η_t), not on the polarization. Put H′ = λ·H|_{V₁} ⊥ H|_{V₂} with λ = |δ| (δ < 0 since n = 3). The decomposition is J_t-stable, so H′ is J_t-invariant, and H′ has the same positivity as H on the J_t-eigenspaces, hence defines a K-compatible rational polarization Θ′ on A_t, with η_t of signature (3,3). Its discriminant is λ^{dim V₁} δ ≡ λδ = −δ² ≡ −1 mod N(K^×), since dim V₁ is odd and squares are norms. So (A_t, η_t, Θ′) is a split Weil sixfold, and Markman's theorem gives algebraicity of W_t. Dimensions: the symmetric domain of U(p,q) has dimension pq. ∎

These loci are not among the product loci of WeilFrontierObstacleErasure Theorem 5 (which have signature (k,k) factors and maximal dimension 5 in Sh(3, δ)). The observation that the Weil space ignores the polarization is elementary and may be implicit in the literature; we claim only the explicit statement.

**Proposition 2.5 (the switch is confined). PROVED, modulo Borel–Harish-Chandra finiteness of integral orbits.** Every K-compatible polarization on (A_t, η_t) has the form H(φ·,·) with φ ∈ End⁰_K(A_t) Rosati-symmetric and totally positive; its discriminant is det_K(φ)·δ. If det_K φ ∉ N(K^×) then φ is non-scalar and t lies on the proper special subvariety Z_φ = {t : φ ∈ End(A_t)}. The switch cost (comparison constant between Θ and Θ′, and the degree of Θ′) is controlled by the spectral radius of φ, which is independent of t. For a bound C on the cost, the admissible integral φ have finitely many characteristic polynomials and fall into finitely many Γ-conjugacy classes, so the set of t admitting a switch of cost ≤ C is contained in finitely many proper special subvarieties. Hence the polarization switch cannot yield (U) on a Zariski-dense set (Theorem C, item 5). KILLED as a route to (U); it yields only Theorem 2.4.

*Proof sketch of the confinement count.* φ self-adjoint for H and commuting with J_t is self-adjoint for the Riemann form, so its Hodge operator norm is its spectral radius. Integral matrices with bounded spectral radius and integral characteristic polynomial have finitely many characteristic polynomials; for each, the set of such φ is a finite union of Γ-orbits (Borel–Harish-Chandra, closed orbits of semisimple elements). A φ with det_K φ ∉ N(K^×) has an eigen-decomposition V = ⊕ V_f with some V_f odd-dimensional over F_f K, so it is non-scalar. ∎

### 2.3 Lower-bound mechanisms that are killed

**Theorem 2.6 (Northcott barrier). PROVED.** Let h : T_E → ℝ be any function with finite sublevel sets {h ≤ c} (e.g. the least degree of a K-isogeny from A_{x₀}; the Faltings height; the size of the Galois orbit; the conductor of End(A_t) ∩ η(K)). Then for every (n, K, δ) and every function F with F(x) → ∞, the inequality D(t) ≥ F(h(t)) fails on infinitely many t ∈ T_E.

*Proof.* Let P ⊂ S⁰ be a product locus Sh(1,a₁) × ⋯ × Sh(1,a_n) (exists by Landherr; signs and discriminants as in Theorem 2.1). On P the Weil classes lie in ⊗W_{S_i}, spanned by products of divisor classes; so HC_W holds on P and D ≤ B₀ on P (Lemma 2.3). P contains a point isogenous to E^{2n}, and by real approximation for its group the K-isogeny class is dense in P, so T_E ∩ P is infinite. A function with finite sublevel sets is unbounded there, whereas D ≤ B₀. (For the listed examples the finiteness of sublevel sets is standard: finitely many subgroups of bounded order; Faltings height of products of CM elliptic curves grows with the conductors, and finitely many K-compatible polarizations of fixed type up to automorphisms.) ∎

So arithmetic size invariants (heights of the point, isogeny degree, Galois orbits, conductors) cannot force D → ∞. Theorem 2.4 shows the same for points on the 6-dimensional switch loci.

**Theorem 2.7 (mass barrier). PROVED.** For effective n-cycles Z^± on A_t with [Z⁺] − [Z⁻] = u, Wirtinger gives deg Z⁺ + deg Z⁻ ≥ n!·M_t(u), where M_t is the stable mass norm for the flat metric of Θ_t; this is the sharpest bound that uses only the homology class and the calibration inequality. For u ∈ W_t ∩ H^{2n}(A_t,ℤ), M_t(u) ≤ c_n |u·u|^{1/2}, a constant independent of t.

*Proof.* Mass and comass are dual; on a flat torus both are comparable to the L² norm of the invariant representative with constants depending only on the dimension. W is primitive and of type (n,n) on every fibre, so by the Hodge–Riemann relations its L² norm is ±u·u, which is topological and constant along the flat lattice W ∩ H^{2n}(ℤ). ∎

Hence no lower bound built from intersection numbers with flat classes (Θ, W) or from calibration can grow; all such bounds are also obeyed in the known cases n = 2 and (3, −1), as they must be.

### 2.4 Summary of the failure-mode analysis

A refutation for (3, K, δ ≠ −1) must: (i) hold on every larger family over K (Cor 2.2); (ii) give a bounded value on the product loci, the 6-dimensional switch loci, and on every proper special subvariety where HC_W is known (Lemma 2.3, Theorem 2.4); (iii) not be a function of arithmetic size (Theorem 2.6); (iv) use more than the homology class of witnesses (Theorem 2.7). At points of T_E the pair (A_t, η_t) does not determine δ (every such pair carries K-compatible polarizations of every discriminant, by Theorem 2.4's construction applied to the CM splitting), so δ enters only through the polarization class and through the non-existence of Serre-tensor forms (Proposition 1.5). We found no mechanism meeting (i)–(iv). Refutation: OPEN, and the above is a barrier to the standard methods.

---

## 3. Effective Theorem B and a finite check at fixed B

Let S'_B = {t ∈ S⁰ : δ_W(t) ≤ B}. By Theorem 1.2, S_B ⊆ S'_B ⊆ S_{C₀B}.

**Theorem 3.1 (closedness, field of definition). PROVED.** S'_B is Zariski closed and defined over the field of definition k of the family (not only over ℚ̄).

*Proof.* S'_B is the image of the union of those components of the relative Chow variety of effective n-cycles of degree ≤ B on which π_W of the class is nonzero; this is constant on components (HodgeSandwichAndUniformWitnessReductions Lemma 2.2(b)), and the projection is proper. Gal(ℚ̄/k) permutes components, and π_W is a correspondence defined over k, so nonvanishing is Galois-invariant (compare in ℓ-adic cohomology). ∎

**Theorem 3.2 (degree and height bounds). PROVED modulo the cited explicit bounds; numerical form not computed.** Fix a projective compactification S* ⊂ ℙ^M and a projective model of the family in S* × ℙ^N, given by equations of bounded bidegree and height over k. Then the closure of S'_B in S* has total degree ≤ Δ(B) and Chow-form height ≤ H(B), where Δ and H are explicit primitive recursive functions of B and the input data.

*Proof outline.* (1) The Chow variety of n-cycles of degree b in ℙ^N is cut out in the space of Chow forms by equations of explicitly bounded degree (Catanese 1992; explicit complexity bounds: Guerra 1999). (2) The incidence condition "the cycle lies in the fibre over t" adds bihomogeneous equations of degree bounded in b and the bidegrees of the family. (3) By refined Bézout (Fulton, Intersection Theory, 12.3) the sum of the degrees of the components of the resulting relative Chow variety is bounded by the product of the equation degrees. (4) For X ⊂ ℙ^M × ℙ^L, deg pr₁(X) ≤ deg_{𝒪(1,1)} X (all mixed intersection numbers are non-negative). A union of components has degree ≤ the total. (5) Heights: arithmetic Bézout (Bost–Gillet–Soulé; Philippon; Krick–Pardo–Sombra) along the same steps. ∎

**Lemma 3.3 (classical).** A closed subset of ℙ^M of total degree ≤ Δ is a set-theoretic intersection of hypersurfaces of degree ≤ Δ.

**Theorem 3.4 (finite check at fixed B). PROVED.** For each B the statement "S'_B = S⁰" is decidable, and it is equivalent to: δ_W(t) ≤ B for every t in a finite set F_B ⊂ T_E that lies on no hypersurface of degree ≤ Δ(B) not containing S*. Such an F_B is found by enumerating T_E ∩ S(ℚ̄) and computing the rank of the evaluation matrix of degree-Δ(B) forms modulo the ideal of S*; the search stops because T_E is Zariski dense. The check δ_W(t) ≤ B at a ℚ̄-point is decidable (finitely many Chow components with ℚ̄-points, exact classes, then π_W).

*Proof.* If S'_B is proper, its closure is contained in a hypersurface of degree ≤ Δ(B) not containing S* (Theorem 3.2, Lemma 3.3), which contains F_B; contradiction. The converse is trivial. ∎

Consequence: (U) ⟺ ∃B (finite check at level B passes). This makes the Σ⁰₁ form of HodgeSandwichAndUniformWitnessReductions B7 level-wise decidable, and answers the open point of HodgeObstacleMapAndSynthesis Remark B.3 (explicit degree bound) modulo the cited effective bounds.

---

## 4. Hecke propagation and a quantitative dichotomy

**Lemma 4.1 (Hecke transport). PROVED.** For g ∈ SU(H)(ℚ) let ι(g) = [Λ : Λ ∩ gΛ]. Then D(gx) ≤ ι(g)·D(x) (and symmetrically).

*Proof.* With Λ′ = Λ ∩ gΛ, the isogenies p : A′ → A_x, q : A′ → A_{gx} both pull the polarization back to the same form E on Λ′, and have degree ι(g) (equal covolumes since det g = 1). Transport Z ↦ q_*p^*Z multiplies degrees by deg p = ι(g) (projection formula) and acts on W = ∧^{2n}_K V^* by multiplication by deg q ≠ 0. ∎

So from one point a bound B propagates only to the finite Hecke ball {gx : ι(g) ≤ B/D(x)}. A single prime p gives a Zariski-dense orbit (strong approximation; SU(H)(ℚ_p) is non-compact for every p since a 2n ≥ 4 dimensional local hermitian form is isotropic), but the transported bound grows linearly in ι. This is WeilFrontierObstacleErasure Corollary 5.2 made quantitative.

**Theorem 4.2 (sub-critical degree criterion). PROVED, given effective equidistribution of Hecke points with a power rate (Clozel–Oh–Ullmo 2001) and tube-volume bounds for real algebraic sets (Wongkew 1993).** There is γ* > 0, depending on (n, K, δ, Γ), such that:
(a) if deg of the closure of S'_B is O(B^γ) for some γ < γ* along a sequence B → ∞ (counting S'_B = S⁰ as degree deg S*), then (U) holds;
(b) equivalently: either (U) holds, or deg(closure of S'_B) ≥ c·B^{γ*} for every B with S'_B ≠ S⁰.

*Proof.* Take Hecke operators T_{a_k} along a split torus direction, with deg T_{a_k} ≍ ι(a_k)^c. By Lemma 4.1 all points of T_{a_k}x₀ lie in S'_B when ι(a_k) ≤ B/D(x₀). Suppose S'_B is proper; by Lemma 3.3 it lies in a hypersurface Y of degree ≤ Δ := deg S'_B. On a fixed compact Ω ⊂ S⁰ inside the étale locus of a Noether projection S* → ℙ^{dim S}, Wongkew's bound gives vol(N_ε(Y) ∩ Ω) ≤ C Δ ε for Δε ≤ 1. A smooth cutoff χ_ε vanishing on N_ε(Y) and equal to 1 on Ω′ ∖ N_{2ε}(Y) has Sobolev norm ≤ Cε^{−s}. Equidistribution with rate gives 0 = T_{a_k}χ_ε(x₀) ≥ vol(Ω′) − CΔε − Cε^{−s} deg(T_{a_k})^{−θ}. Choosing ε ≍ 1/Δ this is impossible once ι(a_k) ≥ C′Δ^{s/(cθ)}. With γ* = cθ/s: if Δ ≤ C B^γ with γ < γ*, then for large B there is k with C′Δ^{1/γ*} ≤ ι(a_k) ≤ B/D(x₀), a contradiction; so S'_B = S⁰ and (U) holds. (b) is the contrapositive. ∎

Reading: if generic HC for Weil classes fails on a frontier family, the loci {D ≤ B} must have degree growing at least like a fixed power of B. The a priori bounds Δ(B) of Theorem 3.2 grow much faster, so combining Theorem 3.2 with Hecke propagation does not prove (U): the gap is exactly between the true degree of S'_B and its a priori bound. Status of (U): OPEN.

Sanity check: for n = 2 and (n = 3, δ = −1), (U) holds (Markman plus Theorem C), so S'_B = S⁰ for large B and all statements above are consistent. None of the barriers in §2 is contradicted by these cases.

---

## 5. Open questions

1. Is there a polynomial bound deg S'_B = O(B^γ) with γ < γ* on Sh(3, δ)? By Theorem 4.2 this is equivalent to (U).
2. Compute γ* explicitly (requires explicit spectral-gap constants for SU(3,3) and SU(4,4)).
3. Does the switch locus of Theorem 2.4 plus its Hecke translates support a construction with degree control in the transverse directions?
4. Can the absence of Serre-tensor forms in non-split families (Proposition 1.5) be turned into a lower bound on δ_W along sequences leaving all special subvarieties?
5. Is the minimal Pfaffian of η-totally-real sub-Hodge lattices (Proposition 1.4) bounded on a Zariski-dense subset of T_E? This is (U) restricted to abelian-subvariety witnesses, and an arithmetic question about hermitian lattices.

## Credits

Markman, arXiv 2502.03415, 2509.23079, 2509.23403. Schoen, Compositio Math. 114 (1998). Weil (1977). van Geemen (1994). Landherr (1936). Clozel–Oh–Ullmo, Invent. Math. 144 (2001). Eskin–Oh. Borel–Harish-Chandra (1962). Catanese (1992), Guerra (1999) on Chow varieties. Fulton, Intersection Theory. Bost–Gillet–Soulé; Philippon; Krick–Pardo–Sombra (arithmetic Bézout). Wongkew (1993). Federer (mass and comass). Platonov–Rapinchuk. Companion packages: HodgeSandwichAndUniformWitnessReductions, WeilFrontierObstacleErasure, HodgeObstacleMapAndSynthesis, HodgeNoGoBarrierCalculus.
