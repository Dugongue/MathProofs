# Proofs

Status: informal written proofs, not independently audited.

## 0. Conventions

For a closed subscheme Y ⊂ P^N_T over a base T, F(Y/T) ⊂ Gr(2, N+1)_T is the relative scheme of lines. Its T′-points are rank-2 subbundles V ⊂ O_{T′}^{N+1} with locally free quotient such that P(V) ⊂ Y_{T′}. Formation of F commutes with base change, so F(Y/T)_t = F(Y_t). U(Y/T) → F(Y/T) is the universal line, with evaluation ev: U(Y/T) → Y.

For a morphism p: B → Y we write

  Λ_p(Y) := U(Y) ×_{ev, Y, p} B,

the *scheme of lines through p*. A T-point of Λ_p(Y) is a pair (b, ℓ) with b ∈ B(T), ℓ a family of lines in Y_T, and p(b) ∈ ℓ. The marked point on ℓ is then unique, because ℓ → P^N_T is a closed immersion.

[G] denotes Hexagon 2612.00619 (D. Ganz). We use two facts from it.

- [G, §2.1 and §2.3]. Let W be projective over a field, embedded by a very ample L, and S = W × P¹ embedded by L^a ⊠ O(1) with a ≥ 2. Then F(S) = W, with universal line W × P¹. The argument is functorial in test schemes and works verbatim relative to any base.
- [G, §2.2]. This step is stated for every projective S, as [G, §2.3] notes explicitly. Let S ⊂ P^M be projective over an infinite field. Linearly include P^M ⊂ P^N with r > dim S new coordinates and N ≥ 5. Then for all d ≫ 0 a general h ∈ H⁰(I_S(d)) defines a smooth hypersurface H with F(H) = F(S) as subschemes of Gr(2, N+1). Consequently U(H) = U(S).

## 1. Theorem 1: isotriviality over proper bases

**Theorem 1.** Let k be a field and B a connected proper k-scheme. Let P → B be a Brauer–Severi scheme of relative dimension N ≥ 1 and X ⊂ P a closed subscheme, flat over B. Assume every geometric fibre X_b ⊂ P_b ≅ P^N is a smooth hypersurface of degree d.

(a) Any two geometric fibres X_b, X_{b′} over a common algebraically closed field are projectively equivalent. Hence F(X_b) ≅ F(X_{b′}).

(b) Suppose k is algebraically closed of characteristic 0, B is reduced and d ≥ 3. Fix a geometric fibre X₀ ⊂ P^N. Then I := Isom_B(X ⊂ P, X₀ × B ⊂ P^N × B), the scheme of linear isomorphisms of embedded families, is finite étale and surjective over B. Over I there are isomorphisms X_I ≅ X₀ × I and F(X/B)_I ≅ F(X₀) × I.

*Proof.* If d ≤ 2, any two smooth hypersurfaces of degree d over an algebraically closed field are projectively equivalent (hyperplanes; quadrics of full rank). So assume d ≥ 3.

Let A = P(H⁰(P^N, O(d))) ≅ P^M and Δ ⊂ A the discriminant hypersurface. The open A° = A ∖ Δ parametrises smooth hypersurfaces and is affine, being the complement of a hypersurface in projective space. Every point of A° is GIT-stable for PGL_{N+1} [Mumford, GIT, Ch. 4 §2], so the categorical quotient M := A° // PGL_{N+1} = Spec O(A°)^{PGL} is a geometric quotient. M is affine of finite type, its geometric points correspond bijectively to PGL-orbits, and all orbits in A° are closed. The same holds over Z [Javanpeykar–Loughran, arXiv:1511.09291, §2], but we only need it over k.

Classifying map. Choose an étale cover {U_α → B} trivialising P, with P_{U_α} ≅ P^N_{U_α}. Then O(1) exists over U_α and X_{U_α} is cut out by a section of O(d) that is nonzero on fibres (flatness and the degree). After shrinking, this gives g_α: U_α → A°. On overlaps two trivialisations differ by a section of PGL_{N+1}, so the composites U_α → A° → M agree on U_α ×_B U_β. Since M is a scheme, these glue by étale descent of morphisms to μ: B → M.

(a) B_red is proper and connected and M is affine. Every regular function on B_red is locally constant, hence constant (B is connected and proper over k). So μ(B) is a single closed point of M. Two geometric fibres therefore map to the same geometric point of M, i.e. lie in the same PGL-orbit: they are projectively equivalent. Since F is defined by the embedding, F(X_b) ≅ F(X_{b′}).

(b) Let f₀ ∈ A°(k) correspond to X₀ and O = PGL · f₀ ⊂ A°. By (a) and stability, O is closed in A°. With its reduced structure it is smooth, homogeneous, and O ≅ PGL/G, where G = Stab(f₀) is the group of linear automorphisms of X₀. G is finite (Matsumura–Monsky; d ≥ 3), and étale since char k = 0. The orbit map π: PGL → O is a G-torsor.

Over U_α the map g_α lands set-theoretically in O by (a). U_α is reduced, being étale over the reduced B, so g_α factors through O. The fibre product U_α ×_O PGL → U_α is then a G-torsor, hence finite étale and surjective, and its T-points are exactly the linear isomorphisms X_T ≅ X₀ × T. These are the T-points of I over U_α. Being defined by a functor, the local pieces glue to I, which is finite étale and surjective over B by descent. On I the tautological isomorphism gives X_I ≅ X₀ × I, and F(X/B)_I = F(X_I/I) ≅ F(X₀) × I by base change. ∎

**Corollary 1.1.** Let k be algebraically closed of characteristic 0, B connected, proper and reduced. If W → B is isomorphic over B to F(X/B) for a family X as in Theorem 1 with d ≥ 3, then there is a finite étale surjection B′ → B with W ×_B B′ ≅ W₀ × B′. In particular W is flat over B and all its geometric fibres are isomorphic. For d ≤ 2 we only claim the fibrewise statement of Theorem 1(a): all geometric fibres of W are isomorphic.

Conversely every trivial family W₀ × B is realised: take X = X₀ × B with F(X₀) ≅ W₀ by [G, Thm 2.1].

*Examples that cannot be realised.*
- Any non-flat W → B, for example the blow-up of P² at a point, viewed over P².
- The universal conic of a pencil of plane conics containing a singular member, over P¹. Its fibres are not all isomorphic.
- A Kodaira fibration W → B: a smooth non-isotrivial family of curves over a smooth projective curve. It is flat with smooth fibres, but its fibres are not isomorphic.

By contrast, a single smooth hypersurface H realises all of these families as schemes of lines through a moving point (Theorem 3).

*Remark.* Theorem 1 uses only that the classifying space is affine. The same proof applies to any smooth family whose moduli stack has an affine coarse space. For smooth complete intersections, quasi-projectivity of the coarse space is known in many cases (Benoist), but we do not know of an affineness theorem in general (Q3).

## 2. Theorem 2: realisation after stratification

**Theorem 2.** Let K be infinite, B of finite type over K, and W ⊂ B × P^m closed. There is a finite partition B = ⊔ B_i into reduced locally closed subschemes, integers N_i, d_i and closed subschemes X_i ⊂ P^{N_i} × B_i with the following properties. Each X_i is smooth over B_i, every fibre is a smooth hypersurface of degree d_i, and F(X_i/B_i) ≅ W ×_B B_i as closed subschemes of the relative Grassmannian, with universal line (W ×_B B_i) × P¹.

*Proof.* Noetherian induction. It suffices to find, for B integral, a dense open U ⊂ B with the property. Let η be the generic point; κ = K(η) ⊇ K is infinite.

Let S = W × P¹ ⊂ B × P^M be the relative Segre–Veronese embedding with a = 2 on the P^m factor. Then S is a closed subscheme of P^M_B, and F(S/B) = W, with universal line W × P¹ [G, §2.1]. The functorial argument there uses only that a relative line has degree-zero projection to W, and this holds over any base. Include P^M ⊂ P^N with r > dim S_η new coordinates. By [G, §2.2] over κ there is h_η ∈ H⁰(P^N_κ, I_{S_η}(d)) with H_η = V(h_η) smooth and F(H_η) = F(S_η) = W_η.

Spread out. After shrinking B to an affine open, h_η is the restriction of some h ∈ H⁰(P^N_B, I_S(d)) (clear denominators; I_S is coherent and restriction to η is localisation). Let H = V(h) ⊂ P^N_B.
- The locus of b ∈ B where h_b = 0 is closed and misses η. Remove it; then H is flat over B, as a relative effective Cartier divisor.
- The relative singular locus Sing(H/B) is closed in H. Its image in B is closed (properness) and misses η. Remove it.
- F(H/B) ⊇ F(S/B) = W, since S ⊂ H. Let J ⊂ J′ be the ideal sheaves of F(H/B) ⊇ W in the relative Grassmannian. Then J′/J is coherent with zero stalk at the generic fibre, so its support is a closed subset not meeting the generic fibre. Its image in B is closed (the Grassmannian is proper), and we remove it.

On the remaining dense open U, X := H_U has the required properties. Induct on B ∖ U with its reduced structure. Every residue field occurring is a finitely generated extension of K, hence infinite. ∎

Theorem 1 shows that when B is proper and W is not isotrivial, more than one stratum is genuinely needed.

## 3. Theorem 3: lines through a moving point

**Theorem 3.** Let K be an infinite field, B a projective K-scheme and f: W → B a projective morphism. There are N, and for every sufficiently large d a smooth hypersurface H ⊂ P^N_K of degree d, together with a closed immersion p: B → H, such that

  Λ_p(H) = U(H) ×_{H,p} B ≅ W  over B.

Equivalently, for every K-scheme T and b ∈ B(T), the families of lines in H_T through p(b) are exactly the T-points of W lying over b. One may take N ≥ 5 independent of d, and H with ample canonical bundle once d ≥ N + 2.

*Proof.* Step 0: embeddings. Choose a closed immersion B ⊂ P^b. Since W is projective over K, choose a closed immersion W ⊂ P^m. The graph of the pair (f, inclusion) is a closed immersion W ⊂ B × P^m ⊂ P^b × P^m. We regard W as a closed subscheme of P^b × P^m. Choose multihomogeneous generators F_i(a, Z) of its ideal sheaf, each of positive Z-degree e_i [G, §4: twist by a sufficiently positive bidegree, or multiply base-only generators by all Z_j].

Step 1: the relative cone. Let A = P^b × P^{m+1} with coordinates (a; [X : Z₀ : … : Z_m]), and let

  S := V(F_i(a, Z) : all i) ⊂ A.

Here X does not occur in the equations. For each a, S_a is the cone over W_a ⊂ P^m with vertex [1 : 0]. Let σ: P^b → S, a ↦ (a, [1 : 0]), be the vertex section; it lies in S because every F_i has positive Z-degree. Embed A in P^M by the very ample O(2, 1) (Segre–Veronese). This makes σ a closed immersion into P^M.

Step 2: Λ_σ(S) = W. Let T be a test scheme, a ∈ P^b(T), and ℓ ⊂ A_T a family of lines (degree one for O(2,1)) containing σ(a).

(i) Constant base. On a geometric fibre, a line ℓ ⊂ A has O(2,1)-degree 2e₁ + e₂ = 1 with e₁, e₂ ≥ 0 the degrees of the two projections. So e₁ = 0 and the projection to P^b is constant on every geometric fibre of ℓ → T. Since ℓ → T is a P¹-bundle with a section (the marked point σ(a)), [G, Lemma 11.1] shows that the projection to P^b equals the composite ℓ → T → P^b given by a. So ℓ ⊂ {a} × P^{m+1}_T, a family of lines in P^{m+1}_T.

(ii) Direction. Write ℓ = P(V) with V ⊂ O_T^{m+2} of rank 2 and locally free quotient. The section σ(a) = [1 : 0] corresponds to the line subbundle O_T·e_X ⊂ V, with locally free quotient V/O_T e_X. Then V/O_T e_X ⊂ O_T^{m+2}/O_T e_X = O_T^{m+1} is a line subbundle. Its cokernel O^{m+2}/V is locally free, so it defines z: T → P^m. Conversely a point z determines V = O e_X ⊕ L_z.

(iii) Containment. Locally write z with a generating section and parametrise ℓ by [s : t] ↦ [s : t z]. Then F_i(a, t z) = t^{e_i} F_i(a, z). So ℓ ⊂ S_T if and only if F_i(a, z) = 0 in O_T for all i, i.e. (a, z) ∈ W(T). Both constructions are compatible with base change and mutually inverse. Hence

  Λ_σ(S) = U(S) ×_{S,σ} P^b ≅ W  over P^b.

(Other lines of S, those not through the vertex, are irrelevant here.)

Step 3: the hypersurface. Include P^M ⊂ P^N with r > dim S new coordinates, N ≥ 5. By [G, §2.2] there are, for every d ≫ 0, smooth hypersurfaces H ⊃ S of degree d with F(H) = F(S), hence U(H) = U(S) as closed subschemes of Gr × P^N. Let p be the composite B ⊂ P^b → S ⊂ H. Then

  Λ_p(H) = U(H) ×_H B = U(S) ×_H B = U(S) ×_S B = Λ_σ(S) ×_{P^b} B ≅ W ×_{P^b} B = W.

The third equality holds because S → H is a closed immersion, hence a monomorphism: if ev(u) = p(b) in H with both in S, then they are equal in S. The last equality holds because W ⊂ B × P^m. The canonical bundle statement is adjunction, K_H = O(d − N − 1). ∎

*Remarks.*
1. Minimality. Degree-zero maps with one mark only recover the point. Lines with two marks give at most a reduced point [G, Prop 12.3]. So degree one with one mark is the least possible data for a positive-dimensional prescribed family, and two marks force degree two, as in [G, Thms 1.2, 8.1].
2. Nothing is assumed about W → B: it may be non-flat, with empty, nonreduced or jumping fibres. The identification is scheme-theoretic over arbitrary test schemes, so every infinitesimal deformation of a line through p(b) with p(b) held fixed is recorded by W_b. Moving b as well is recorded by W over B.
3. The construction requires no characteristic hypothesis beyond K infinite, because [G, §2.2] is characteristic-free and no stable-map stacks are used.

**Corollary 3.1.** (a) Fix m and a Hilbert polynomial P_H. There is one smooth hypersurface H and a closed immersion p: Hilb^{P_H}(P^m) → H such that for every T-point [Z ⊂ P^m_T], Λ_{p([Z])}(H) = Z. Apply Theorem 3 to the universal family over the projective Hilbert scheme.
(b) Fix m and degrees e₁, …, e_s. There is one smooth hypersurface H and a closed immersion p of the product of coefficient projective spaces into H such that the lines through p(c) form the common zero scheme in P^m of the forms with coefficients c, including when the forms are 0. Apply Theorem 3 to the universal zero scheme in ∏ P^{N_i} × P^m, as in [G, Thm 13.1]. Each coefficient vector is placed in its own projective space [c_{i,0} : c_{i,α}] with an extra coordinate, so that zero forms are allowed.

## 4. Murphy's law and motivic corollaries

**Proposition 4.1.** Let K be infinite, V of finite type over K and v ∈ V. There is a smooth hypersurface X over K and a point x ∈ F(X) with Ô_{F(X),x} ≅ Ô_{V,v}. On the other hand, for fixed d, every point of F(X) of a smooth degree-d hypersurface needs at most d − 3 equations in its complete local ring. For fixed N, the embedding dimension of F(X) is at most 2N − 6. So no fixed degree and no fixed N realises all singularity types, even up to smooth equivalence.

*Proof.* Replace V by an affine neighbourhood and take its projective closure W. Then Ô_{W,v} = Ô_{V,v}, and [G, Thm 2.1] gives X with F(X) ≅ W. The bounds are SchemeOfLinesSharpBounds Thm A. The minimal number of equations of a complete local ring, and the embedding dimension of its minimal representative, are unchanged by adjoining power-series variables, so they are invariants of smooth equivalence. The union of the e coordinate axes in A^e, with ideal (x_i x_j : i < j), needs exactly e(e − 1)/2 equations and has embedding dimension e. It cannot split off a smooth factor, since it is reduced of dimension one and not regular. So it is excluded once e(e − 1)/2 > d − 3 or e > 2N − 6. ∎

So in Vakil's sense the Fano scheme of lines of smooth hypersurfaces "satisfies Murphy's law", but only if (N, d) are unbounded. The first half is immediate from [G]; we record it because the short form of the statement is often quoted without the necessary unboundedness.

**Proposition 4.2 (motives).** Let K be infinite.
(a) For every projective K-scheme W there is a smooth hypersurface X with F(X) ≅ W. Hence the compactly supported Voevodsky motive M^c(F(X)), the class [F(X)] ∈ K₀(Var_K) and, for K ⊂ C, the mixed Hodge structures on H^*(F(X)) are those of W.
(b) In particular every Chow motive h(Y) and every Hodge structure H^k(Y) of a smooth projective Y occurs for a smooth F(X). A Chow motive that is not the motive of a variety, for example the Lefschetz motive 𝕃, cannot be h(F(X)), because h(F(X)) contains the unit motive as a summand whenever F(X) ≠ ∅.
(c) Over Q let R and X′ be the abelian fourfolds of GrothendieckRingNotReduced, with x = [X′] − [R] ≠ 0 and x² = 0 in K₀(Var_Q). Embed both in a common P^m by very ample bundles. Then [G, Thm 2.1] with a common a gives a common N and, for every large d, smooth hypersurfaces X₁, X₂ ⊂ P^N_Q of the same degree with F(X₁) ≅ X′ and F(X₂) ≅ R. So ([F(X₁)] − [F(X₂)])² = 0 with [F(X₁)] ≠ [F(X₂)].

*Proof.* (a) is [G, Thm 2.1]. In (b), the projector onto h⁰ splits off 𝟙 for any nonempty smooth projective variety. In (c), N in [G, Thm 2.1] depends only on the embedding and on a, through the Segre–Veronese ambient and the number of added coordinates, which may be padded. The degree threshold is the maximum of the two thresholds. ∎

These are bookkeeping consequences. We found no motivic constraint on F(X) beyond those coming from F(X) being a projective scheme, which is what universality predicts.
