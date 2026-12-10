# EightfoldBuchweitzFlennerStepAndSynthesis: definitions, statements, proofs

Written proofs only, no computation. Status labels: PROVED, CONDITIONAL on X, OPEN, KILLED. **No new case of the Hodge conjecture is proved here.** Notation follows the companion packages WeilFrontierObstacleErasure (WFOE) and HodgeSandwichAndUniformWitnessReductions (HSUWR).

---

## 0. Conventions and corrections

- K = ℚ(√−D) imaginary quadratic. A Weil 2n-fold is (A, η, ω). V = H¹(A, ℚ) is a K-space with hermitian form H of signature (n,n). W_A = ∧^{2n}_K V ⊂ H^{2n}(A, ℚ) is the Weil K-line. Inv = Inv(V,H) = ℚ[ω] ⊕ W is the ring of SU(H)-invariant classes (Weil; WFOE (F2)). Sh(n,d) is the connected Shimura variety of Weil 2n-folds of discriminant d, with universal family 𝒜 → Sh(n,d).
- For E ∈ D^b(M) on a smooth projective M of dimension m, write at_E ∈ Ext¹(E, E ⊗ Ω¹) for the Atiyah class. The semiregularity map is σ_E: Ext²(E,E) → HΩ₋₂(M) := ⊕_{q=0}^{m−2} H^{q+2}(M, Ω^q), with σ_E(e) = Σ_q tr(at_E^q/q! ∘ e). The obstruction map (bulk–boundary map) is ob_E: HT²(M) = H²(𝒪) ⊕ H¹(T) ⊕ H⁰(∧²T) → Ext²(E,E), the degree-2 part of the algebra map ζ ↦ ζ ⌟ exp(at_E) (Huang, J. Pure Appl. Algebra 225 (2021), Thm. A). For rank r ≠ 0, κ(E) = ch(E)·exp(−c₁(E)/r).
- **(BF)** Buchweitz–Flenner, *A semi-regularity map for modules and applications to deformations*, Compositio Math. 137 (2003) 135–210, Thm. 5.1. Let 𝓜 → (S,0) be a smooth projective family over a smooth germ and E a coherent sheaf on M₀ with σ_E injective. If every ch_p(E) extends to a flat section of R^{2p}π_*ℚ lying in F^p over all of S, then E extends to a coherent sheaf on 𝓜|_U, flat over U, for some neighbourhood U of 0. *Correction:* WFOE (F7) cites this as "Duke 2003". The paper is in Compositio Math. 137 (2003).
- **(BF-HH)** The diagram ⌟ch(E) = σ_E ∘ ob_E: HT²(M) → HΩ₋₂(M) commutes. Buchweitz–Flenner, Adv. Math. 217 (2008), Prop. 6.2.1 and Cor. 6.3.2. Its restriction to H¹(T) is BF Cor. 4.3, which says that ξ ⌟ ch(E) = σ_E(at_E(ξ)) for Kodaira–Spencer classes ξ.
- **(Pr)** Pridham, *Semiregularity as a consequence of Goodwillie's theorem*, arXiv 1208.3111 v4, to appear in Forum Math. Sigma. As stated in its abstract, the semiregularity map annihilates all obstructions to deforming *perfect complexes*. Over a deformation of the variety, the failure of ch to stay Hodge is measured through σ. We use (Pr) only where it is explicitly flagged, and we have not re-checked it.

---

## Part A. The twisted Buchweitz–Flenner step in any dimension

Markman (arXiv 2502.03415) proves HC_W for split Weil sixfolds in four steps:
- (M-i) a G-equivariant object E = Φ(F₁ ⊠ F₂)^∨[−1] on X × X̂, with X a genus-3 Jacobian;
- (M-ii) descent to a μ_r-twisted sheaf B on Y = (X × X̂)/Ḡ;
- (M-iii) semiregularity of B;
- (M-iv) the twisted BF theorem for families of abelian varieties.

WFOE §10 left the eightfold analogue CONDITIONAL on (M-ii)–(M-iv) holding in dimension 8. We separate what is dimension-free from what is object-specific.

### A.1 Theorem A1 (twisted BF for abelian families, every dimension) — PROVED, given (BF)

Let π: 𝓜 → (S,0) be a smooth projective family of abelian varieties of any dimension m over a smooth germ. Let 𝔅 be a coherent sheaf of rank r > 0 on M₀, twisted by a Čech 2-cocycle with coefficients in μ_r. Suppose σ_𝔅 is injective and ch(𝔅) stays of Hodge type over S. Then 𝔅 extends to a twisted coherent sheaf on 𝓜|_U for some neighbourhood U of 0. If only κ(𝔅) stays Hodge, the same holds after replacing 𝔅 by its trivial-determinant normalization 𝔅′ (Markman, Construction "twisted sheaf with trivial determinant"), which has κ(𝔅′) = ch(𝔅′) = κ(𝔅).

*Proof (Markman's argument, re-checked line by line for dimension dependence).* Assume first that det 𝔅 is trivial and that the cocycle θ takes values in μ_ρ, where ρ is the order of [θ] (Markman, Remark "twisting cocycle").

1. *A projective bundle over the family.* By Mukai (*Semi-homogeneous vector bundles on an abelian variety*, J. Math. Kyoto Univ. 18 (1978), Thm. 7.11), there is a simple semi-homogeneous bundle Q on an abelian variety of any dimension with δ(ℙ(Q)) any prescribed class in H²(X, ℚ/ℤ) that lifts to (1/r)·(integral (1,1)-class). End(Q) ≅ ⊕_{L∈Σ(Q)} L, with Σ(Q) ⊂ X̂ finite (Mukai Prop. 7.1). Σ(Q) moves in a local system Σ over S, so ⊕_{L∈Σ} L extends over 𝓜|_U as the pushforward of a relative Poincaré bundle restricted to 𝓜 ×_U Σ. The Azumaya multiplication is given by structure constants satisfying universal equations that depend only on the abstract group Σ(Q). These equations form a locally trivial fibration over U, which is trivial on a simply connected U, so the multiplication extends. A class not liftable to such a (1/r)-class is handled by moving to a fibre where it is liftable (Markman, Lemma "deforming semi-homogeneous", Step 2). No step uses m. Result: a projective bundle p: ℙ → 𝓜|_U with c̄₁(ℙ|_{M₀}) = [θ].
2. *Untwisting.* Choose a lift Q₀ of ℙ₀ with trivial determinant, twisted by θ. Then Ẽ₀ = p₀^*𝔅 ⊗ 𝒪_{ℙ(Q₀)}(1) is an untwisted coherent sheaf on ℙ₀, with p₀_*Ẽ₀ ≅ 𝔅 ⊗ Q₀^*.
3. *Hodge type.* c₁(Ẽ₀) is a multiple of c₁(𝒪(ρ)), and c₁(𝒪(ρ)) is the restriction of a class of det of the tautological bundle on ℙ. So c₁(Ẽ₀) stays Hodge over U. Then ch(Ẽ₀) = p^*κ(𝔅)·exp(c₁(Ẽ₀)/r) stays Hodge.
4. *Semiregularity.* Rp₀_*𝒪 = 𝒪 gives p₀^*: Ext²(𝔅,𝔅) ≅ Ext²(p₀^*𝔅, p₀^*𝔅) ≅ Ext²(Ẽ₀, Ẽ₀). Atiyah classes are functorial: at_{p₀^*𝔅} is the image of p₀^*at_𝔅. They are additive under tensor product: at_{Ẽ₀} = at_{p₀^*𝔅} + μ·id with μ = c₁(𝒪(1)) = c₁(Ẽ₀)/r. Hence σ_{Ẽ₀}∘p₀^* = (exp(μ) ∪ ·)∘p₀^*∘σ_𝔅. Here p₀^* on Hodge cohomology is injective (Leray–Hirsch), and exp(μ)∪ is invertible on HΩ₋₂(ℙ₀) because μ ∈ H¹(Ω¹) preserves q − p and exp(−μ) is its inverse. So σ_{Ẽ₀} is injective. This step works in every dimension because HΩ₋₂ is taken over all q ≤ dim − 2.
5. *Deformation and descent.* By (BF), applied to the smooth projective family ℙ → U, Ẽ₀ extends to Ẽ. After shrinking U, the cocycle θ extends to θ′ (𝓜|_U is topologically a product), Q₀ extends to a θ′-twisted Q′ with ℙ(Q′) ≅ ℙ, and R^i p_*(Ẽ ⊗ 𝒪(−1)) = 0 for i > 0 by semicontinuity. Then p_*(Ẽ ⊗ 𝒪(−1)) is a θ′-twisted coherent sheaf, flat over U, extending 𝔅.
6. *Non-trivial determinant.* Write 𝔅 = 𝔉 ⊗ L with det 𝔉 trivial. L^r = det 𝔅 extends because c₁ stays Hodge. An r-th root of the extension, corrected by a μ_r 1-cochain, extends L.

Every input (Mukai's theorem, the universal Azumaya equations, Leray–Hirsch, (BF) on a smooth projective total space, semicontinuity) holds in every dimension. ∎

*Remark (perfect complexes).* If 𝔅 is a twisted perfect complex, steps 1–6 go through verbatim, with p_* derived and semicontinuity applied to the cohomology sheaves of p_*. The only change is that step 5 needs the perfect-complex version of (BF). So Theorem A1 for twisted perfect complexes is CONDITIONAL on (Pr).

### A.2 Theorem A2 (equivariant descent, every dimension) — PROVED

Let A be an abelian variety (for example A = X × X̂ with dim X arbitrary). Let G be a finite group of autoequivalences of D^b(A) of the form g = L_g ⊗ τ_{x_g,*} with L_g ∈ Pic⁰(A), such that the projection G → Ḡ = {x_g} ⊂ A is injective. Let (E, λ) be a G-equivariant coherent sheaf of rank r ≠ 0. Put Y = A/Ḡ and q: A → Y. Then:

(a) There is a coherent sheaf 𝔅 on Y, twisted by a μ_r-valued 2-cocycle, with trivial determinant, such that q^*𝔅 ≅ E ⊗ ℒ for a twisted line bundle ℒ. Then RHom(q^*𝔅, q^*𝔅) ≅ RHom(E, E), and q^*κ(𝔅) = κ(E).

(b) Ext^i_Y(𝔅, 𝔅) ≅ Ext^i_A(E, E)^G, and σ_𝔅 is injective ⟺ σ_E is injective on Ext²(E,E)^G.

(c) If gcd(r, exp G) = 1, then E ⊗ (det E)^a, for a with ar ≡ −1 mod exp G, admits a Ḡ-linearization, so 𝔅 may be taken untwisted. This also holds for G-equivariant perfect complexes, using the Knudsen–Mumford determinant, with descent along the free action via Elagin's equivalence D^b(Coh^Ḡ A) ≅ D^b(Coh Y).

*Proof.* (a) This is Markman's construction (2502.03415, Lemma "E descends to a reflexive twisted sheaf B over Y", Steps 1–3). Take a cover of Y by polydiscs that are evenly covered by q. Set 𝔅′_i = q_{i,*}(E|_{U_i}) and glue with ρ_{ij} = q_*(λ̄_{ij}), using the linearization λ and local trivializations of the L_g. The cocycle identity for λ makes ρ_{ij}ρ_{jk}ρ_{ki} a scalar function. Rescaling by r-th roots of det ρ_{ij} makes the scalars μ_r-valued and the determinant trivial. Markman applies this to a reflexive sheaf. Reflexivity enters only through his formula for det 𝔅′_i. For an arbitrary coherent sheaf of rank r ≠ 0, the Knudsen–Mumford determinant of a local locally free resolution gives the same line bundles and the same computation, so neither reflexivity nor local freeness is needed. Twisting by a line bundle does not change RHom. q^*at_𝔅 = at_E − (c₁(E)/r)·id (Markman eq. "at of twisted B versus E"), so q^*κ(𝔅) = κ(E).

(b) q is a Galois étale cover with group Ḡ ≅ G, and q_*𝒪_A = ⊕_χ P_χ is the sum over the characters of Ḡ. So RΓ(A, q^*𝒢) = ⊕_χ RΓ(Y, 𝒢 ⊗ P_χ), and the Ḡ-invariant part is RΓ(Y, 𝒢). Take 𝒢 = RHom(𝔅, 𝔅). The induced Ḡ-action on RHom(E,E) is the one induced by λ, because the L_g cancel in RHom. Translations act trivially on H^*(A, ℂ), so q^*: HΩ₋₂(Y) ≅ HΩ₋₂(A), and q^*σ_𝔅 = σ_E|_{Ext²(E,E)^G} up to the invertible factor exp(c₁(E)/r) (Markman, Lemma "huge diagram", rightmost square). Injectivity transfers.

(c) This is Markman, Lemma "if d is even, E descends": λ_g ⊗ (∧^r λ_g)^a is a linearization twisted by L_g^{ar+1}, and L_g^{ar+1} is canonically trivial because ar + 1 ≡ 0 mod exp G and g^{exp G} = id. For complexes, replace ∧^r by det. ∎

*Generalization of Markman's freeness lemma (any dim X, any polarization Θ) — PROVED.* Let G₁, G₂ ⊂ X be finite. Conjugating (τ_{x₁}, τ_{x₂}) by Φ̃ = Φ ∘ (Θ ⊠ Θ ⊗ ·) gives the autoequivalence (π₁^*L_{x₁} ⊗ π₂^*𝒫_{−x₂}) ⊗ (τ_{x₁−x₂}, τ_{L_{x₁+x₂}})_*, where L_x = φ_Θ(x). Markman's computation (eq. "elements of G") uses only the theorem of the square and Φ_𝒫. So G → Ḡ is injective ⟺ no x ≠ 0 in G₁ ∩ G₂ has 2x ∈ K(Θ). For principal Θ this is Markman's condition (no element of order 2 in G₁ ∩ G₂). Ḡ always acts freely, by translations.

### A.3 Theorem A3 (semiregularity criterion, every dimension) — PROVED

Let M be an abelian variety, G as in A.2, and E a G-equivariant object. Suppose:
- (i) ob_E(HT²(M)) = Ext²(E,E)^G;
- (ii) ker ob_E = Ann(ch E) := {ζ ∈ HT²(M) : ζ ⌟ ch(E) = 0}.

Then σ_E is injective on Ext²(E,E)^G. Both hypotheses are invariant under Fourier–Mukai equivalences of abelian varieties (Markman, Lemma "invariance under derived equivalence", using Calaque–Rossi–Van den Bergh and Huang Thm. A; td^{1/2} = 1). For an exterior product F₁ ⊠ F₂ with G = G₁ × G₂ and simple F_i, (i) and (ii) follow from:
- (i_k) ob_{F_i}: HT^k(X) → Ext^k(F_i, F_i)^{G_i} is surjective for k = 1, 2;
- (ii′) ker ob_{F_i}|_{HT²} = Ann(ch F_i);
- (iii′) ⌟ch(F_i): HT¹(X) → H^*(X) is injective.

*Proof.* By (BF-HH), σ_E ∘ ob_E = ⌟ch(E). By (ii), ⌟ch(E) factors through an injective map on HT²/ker ob_E ≅ ob_E(HT²) = Ext²(E,E)^G (by (i)), and this map is σ_E. For the box product, use Künneth for Ext and HT² (Markman eq. "decomposition of HT²") and at_{F₁⊠F₂} = at_{F₁} ⊠ 1 + 1 ⊠ at_{F₂}. The image of ob is ob₁(HT²) ⊗ 1 + 1 ⊗ ob₂(HT²) + ob₁(HT¹) ⊗ ob₂(HT¹). This equals Ext²(F₁⊠F₂, F₁⊠F₂)^{G₁×G₂} by (i_1), (i_2) and simplicity, since invariants of a product group on a tensor product are the tensor product of invariants.

For (ii): the kernel of ⌟ch(F₁⊠F₂) on the summand HT¹ ⊗ HT¹ is zero by (iii′) and the Künneth bigrading. The images of the three summands lie in Künneth components with distinct (q−p) bidegrees (2,0), (0,2), (1,1). So the annihilator lies in HT² ⊗ 1 ⊕ 1 ⊗ HT² and equals Ann(ch F₁) ⊗ 1 ⊕ 1 ⊗ Ann(ch F₂). By (ii′) this is ker ob. Huang Thm. B gives ker ob ⊂ Ann always. This is Markman, Lemma "kernel of ob_E is annihilator of ch_E". Its proof uses dim X = 3 only through the facts (i_k), (ii′), (iii′) for his ideal sheaves. ∎

*Relation to the (M4) formulation of WFOE §10 — PROVED.* On a fourfold, ob_F|_{HT²} is the map κ_F of WFOE Theorem 10. By Theorem 10(a), κ_F^G surjective ⟺ σ_F^G injective. Given σ_F^G injective, (BF-HH) gives ker ob_F = Ann(ch F) automatically, so (ii′) is not an extra condition. In degree 1, (i_1) + (iii′) imply τ¹ injective on Ext¹(F,F)^G: τ¹∘ob¹ = ⌟ch on HT¹, by the degree-1 case of the boundary–bulk compatibility. The converse fails in general. So the WFOE (M4) conditions (κ^G surjective, τ¹ injective on Ext¹^G) are the weaker and correct ones. The conditions of Theorem A3 are a sufficient special case, and they are the ones Markman verified for n = 3.

### A.4 Theorem A4 (the eightfold step, assembled) — PROVED for sheaves; CONDITIONAL on (Pr) for complexes

Let X be an abelian variety of dimension n ≥ 2, η the split Weil structure on M = X × X̂ attached to a K-secant (Markman 2502.03415 §2; 2509.23079 for general n), G a finite group as in A.2, and F₁, F₂ G_i-equivariant objects. Put E = Φ(F₁^∨ ⊠ F₂) (or Φ(F₁ ⊠ F₂^∨), following 2509.23079). Assume:

- **(H1) Secant / non-degeneracy.** ch(F_i) lie in the rational K-secant B, rank E ≠ 0, and ch(F₁) ⊗ ch(F₂) satisfies the criterion of 2509.23079, Prop. "kappa class of image of secant class yields a HW class" (needs d = 2n > 2). By 2509.23079, Thm. "main CM-field" / Cor. "VHC", the flat transport of κ(E) stays Hodge on every Weil deformation of (M, η), and κ_n(E) has a non-zero W-component. *Cited, not re-derived.*
- **(H2) Freeness.** G → Ḡ is injective.
- **(H3) Equivariant semiregularity.** σ_E is injective on Ext²(E,E)^G. By WFOE Thm. 9 (equivariant), this is ⟺ σ_{F_i}^{G_i} injective, τ¹_{F_i} injective on Ext¹(F_i,F_i)^{G_i}, and F_i simple. For n = 4, by WFOE Thm. 10(a), the first condition is ⟺ κ^{G_i}_{F_i} surjective.
- **(H4) Sheaf property (NEW, missing from WFOE (M4)).** Some shift of E or of its derived dual E^∨ is a coherent sheaf. Alternatively: gcd(rank E, exp G) = 1 together with (Pr).

Then the Weil classes are algebraic on every member of the connected Weil family Sh(n, split) containing (M, η).

*Proof.* Derived duality gives Ext^•(E^∨, E^∨) ≅ Ext^•(E,E), at_{E^∨} = −(at_E)^∨, and ch_k(E^∨) = (−1)^k ch_k(E). So σ_{E^∨} agrees with σ_E up to a sign on each graded piece, and κ is preserved up to the same signs. So we may assume by (H4) that E is a sheaf of rank r ≠ 0. By A.2(a, b) and (H2), (H3), E descends to a semiregular μ_r-twisted sheaf 𝔅 on Y = M/Ḡ, with q^*κ(𝔅) = κ(E). Y is isogenous to M, so η and the polarization descend up to isogeny, and the Weil family of Y is the Weil family of M at another level. By (H1), κ(𝔅) stays Hodge on that family. By A.1, 𝔅 extends over a neighbourhood U of the base point.

For each s ∈ U, ch(𝔅_s) is algebraic: 𝔅_s^{⊗ρ} is untwisted, and ch(𝔅_s) = r·(ch(𝔅_s^{⊗ρ})/r^ρ)^{1/ρ} is a polynomial with rational coefficients in the algebraic classes ch_k(𝔅_s^{⊗ρ}). Hence κ_n(𝔅_s) is algebraic, with non-zero W-component by (H1). The K-translates of a non-zero element of the K-line W span W, and η(K) acts by algebraic correspondences, so HC_W holds on U. U is Zariski-dense, so HC_W holds on all of Sh(n, split), by WFOE Thm. 4(b) (closedness of bounded-witness loci) or Voisin's countability argument.

Under the alternative in (H4), A.2(c) gives an untwisted descended perfect complex, and the argument runs with (Pr) in place of (BF). ∎

**Verdict on the "8-fold BF step" (WFOE §10).** The step is **dimension-independent and PROVED** (Theorems A1, A2, A4) for objects satisfying (H4). Dimension enters only through the object-specific hypotheses (H1)–(H4). Markman settled these for n = 3 by geometry of genus-3 Jacobians: his Proposition "local freeness" is exactly (H4), with E = 𝒢^∨[−1] reflexive of rank 8d. The CONDITIONAL label in WFOE §10 and §12(3) should be replaced as follows: (S₈) ⟸ (M4) + (H4), PROVED. **(H4) is a genuinely new requirement.** BF Thm. 5.1 is a theorem about modules. Without (H4) the step needs the perfect-complex semiregularity theorem (Pr), which we cite but have not checked.

### A.5 What exactly must hold for an object on an eightfold (general form) — PROVED

The same proof, without the X × X̂ structure, gives the general single-point principle (WFOE Thm. 8) as a theorem for every Weil family Sh(n,d), every n and every d (split or not). Let A be a Weil 2n-fold. Let 𝔅 be a coherent sheaf on A of rank r ≠ 0, possibly twisted by a μ_r-cocycle, or a G-equivariant sheaf for a free translation-type group as in A.2. Suppose κ(𝔅) ∈ Inv, its W-component is non-zero, and σ (on G-invariants) is injective. Then HC_W holds on all of Sh(n,d). For perfect complexes this is CONDITIONAL on (Pr). The only possibly dimension-sensitive inputs are Mukai's theorem, (BF) and (BF-HH), and all three are stated and proved by their authors in arbitrary dimension.

---

## Part B. Alternatives to (M4) for (S₆) / (S₈)

### B.1 Lemma B1 (first-order Hodge loci in Weil families) — PROVED

Let t ∈ Sh(n,d), T_t its tangent space, and α ∈ H^{2p}(𝒜_t, ℚ) a Hodge class. Put Z_α = {ξ ∈ T_t : ξ ⌟ α = 0}, the Zariski tangent space at t of the Hodge locus of α. Then Z_α = T_t ⟺ α ∈ Inv. So for α ∉ Inv, Z_α is a proper linear subspace.

*Proof.* The period domain of Sh(n,d) is the SU(H)(ℝ) = SU(n,n)-orbit of the Hodge structure at t. Let 𝔤 = 𝔰𝔲(H)_ℂ = 𝔤^{−1,1} ⊕ 𝔤^{0,0} ⊕ 𝔤^{1,−1} be its Hodge decomposition, with 𝔨_ℂ = 𝔤^{0,0} and 𝔭_ℂ = 𝔤^{−1,1} ⊕ 𝔤^{1,−1}, and T_t ≅ 𝔤^{−1,1}. Along exp(sξ)·t the filtration is exp(sξ)F^•. A flat α stays in F^p to first order ⟺ ξ·α ∈ F^p. Since α ∈ H^{p,p} and ξ lowers p by one, ξ·α ∈ H^{p−1,p+1}, so the condition is ξ·α = 0. This action of ξ is the contraction ξ ⌟ α (Griffiths). If ξ·α = 0 for all ξ ∈ 𝔤^{−1,1}, then conjugating (α is real) gives ξ̄·α = 0, so 𝔭_ℂ annihilates α. 𝔤 is simple, and 𝔭 + [𝔭,𝔭] is a non-zero ideal, so 𝔭 generates 𝔤. Hence 𝔤 annihilates α, α is fixed by the connected group SU(n,n), and so by the ℚ-group SU(H), which is connected with ℚ-points Zariski-dense in its real points. So α ∈ Inv by (F2). The converse is clear. ∎

### B.2 Theorem B2 (Direct-Sum No-Go) — PROVED

Let t ∈ Sh(n,d) be any point and F, F′ ∈ D^b(𝒜_t) such that F ⊕ F′ is semiregular. Then:

(a) Ext²(F, F′) and Ext²(F′, F) lie in ker σ_{F⊕F′}. So semiregularity forces Ext²(F,F′) = Ext²(F′,F) = 0, σ_F and σ_{F′} injective, and im σ_F ∩ im σ_{F′} = 0.

(b) Z_{ch(F⊕F′)} = Z_{ch F} ∩ Z_{ch F′}.

(c) If ch(F) + ch(F′) ∈ Inv, then ch(F) ∈ Inv and ch(F′) ∈ Inv.

(d) The same holds for any finite direct sum ⊕F_j, and for κ in place of ch when ranks are non-zero and proportional slopes are subtracted.

**Corollary B2′.** At a product point X = B × S′ of a Weil family (WFOE Thm. 5), no semiregular finite direct sum of exterior products ⊕_j (P_j ⊠ Q_j), twisted or not, has a characteristic class with non-zero W_X-component that stays Hodge on the Weil family. In particular, the naive tensor-rank-2 object (Markman's sixfold object) ⊠ G₁ ⊕ (its K-translate) ⊠ G₂ is KILLED.

*Proof.* (a) at_{F⊕F′} = at_F ⊕ at_{F′} is block-diagonal. For an off-diagonal e ∈ Ext²(F, F′), at^q ∘ e is off-diagonal, and the trace on F ⊕ F′ is the sum of the traces of the diagonal blocks. So σ(e) = 0. On the diagonal, σ(e, e′) = σ_F(e) + σ_{F′}(e′), which is injective only if both maps are injective with independent images.

(b) For ξ ∈ T_t, (BF) Cor. 4.3 gives ξ ⌟ ch(F) = σ_F(at_F ξ) ∈ im σ_F, and similarly for F′. If ξ ⌟ (ch F + ch F′) = 0, independence of the images forces both terms to vanish.

(c) By Lemma B1, Z_{ch F + ch F′} = T_t. By (b), Z_{ch F} = Z_{ch F′} = T_t. By Lemma B1 again, both classes lie in Inv.

(d) Induction, with the same block-diagonal argument.

Corollary: by (c), each summand's class lies in Inv. By the Box-Product No-Go (WFOE Thm. 7), a pure Künneth tensor in Inv has zero W_X-component. Sum over j. ∎

*Consistency checks.* (1) Markman's semiregular objects are not direct sums, so nothing known is contradicted. (2) For n = 2 and for (n = 3, d = −1) the Weil classes are algebraic. Theorem B2 constrains objects, not classes, and does not say that W is non-algebraic.

*What survives.* Non-split extensions 0 → F → E → F′ → 0 of box products. Their at_E is block upper-triangular, so the off-diagonal Ext² terms are no longer killed by the trace, and the argument of (a) breaks. Cones of morphisms P₁ ⊠ Q₁ → P₂ ⊠ Q₂ behave the same way. Factor-mixing Fourier–Mukai images exist when Hom(B, S′^∨) ≠ 0 up to isogeny, which holds at CM-type product points. Twisted sheaves with B-field in H¹(B) ⊗ H¹(S′) are a further case. OPEN.

### B.3 Lemma B3 (no rational pure tensor in a K-tensor product of K-lines) — PROVED

Let L₁, L₂ be one-dimensional K-vector spaces (so 2-dimensional over ℚ). Inside L₁ ⊗_ℚ L₂, the subspace L₁ ⊗_K L₂ (the kernel of a⊗1 − 1⊗a for a ∈ K) contains no non-zero pure tensor u ⊗ v with u ∈ L₁, v ∈ L₂.

*Proof.* Let a = √−D. Suppose u ⊗ v ≠ 0 lies in the kernel, so u, v ≠ 0. Then {u, au} is a ℚ-basis of L₁, so every element of L₁ ⊗_ℚ L₂ is uniquely u ⊗ x + au ⊗ y. The relation au ⊗ v = u ⊗ av reads u ⊗ 0 + au ⊗ v = u ⊗ av + au ⊗ 0. So v = 0, a contradiction. ∎

This gives a field-theoretic proof of the Claim inside WFOE Theorem 7, without complex conjugation: take L₁ = W_B, L₂ = W_{S′}.

### B.4 Theorem B4 (the k = 1 boundary route) — reduction PROVED; the route is OPEN

Let 𝒜 → Δ* be a degeneration in Sh(4, split) whose limit has isotropic K-rank k = 1, with unipotent monodromy and the K-action extending to the Néron model. By WFOE Thm. 3, the abelian part B is a split Weil sixfold, and the limit Weil space is Gr^W W_lim = W_B ⊗_K T, where T = det_K I ⊗_K det_K(V/I^⊥) is a K-line of Tate type.

(a) *(Graded pure-tensor no-go.)* Consider a class on the central fibre, or on its normalization, whose Gr^W-component in Gr^W_B ⊗_ℚ T is a pure tensor u ⊗ τ. Its component in Gr^W W_lim is zero (Lemma B3 with L₁ = W_B, L₂ = T). In particular, Markman's semiregular sixfold object pulled back to the boundary components and tensored with any toric-fibre class, or any direct sum of such (B2(a, b) apply verbatim on the boundary components), cannot be the boundary value of a family of objects whose ch_4 carries the eightfold Weil class. KILLED.

(b) *(What the route needs.)* A log-smooth model of the degeneration (Mumford / Faltings–Chai toroidal model, with central fibre a union of toric-surface bundles over B glued by the extension class in Hom(I, B^∨) ⊗ 𝒪_K), together with:
- (b1) a log-semiregularity theorem (an analogue of (BF) for objects on log-smooth degenerations, with σ valued in log Hodge cohomology);
- (b2) an object on the central fibre with log-injective σ whose graded class has K-tensor rank 2 in Gr^W_B ⊗ T.

As far as we could find, (b1) is not in the literature for sheaves on normal-crossing central fibres in this generality. (b2) is a boundary version of the open tensor-rank-2 problem of B.2. So the boundary route is not cheaper than Theorem A4 at an interior point. This confirms the remark after WFOE Thm. 3: it now holds at the level of objects, not only classes. OPEN.

*Proof of (a).* Weight graded pieces are functorial, and on the central fibre Gr^W H^* contains H^*(B) ⊗ (Tate part) Künneth-wise. The limit Weil space is the specialization of the flat sub-local system W, so it equals W_B ⊗_K T (WFOE Thm. 3(b)). A pure Q-tensor u ⊗ τ with u ∈ W_B, τ ∈ T lies in W_B ⊗_K T only if it is zero (B3). The general case reduces to this by projecting onto the W_B ⊗_ℚ T isotypic part, which commutes with the Künneth product of an Inv-part and a T-part. ∎

---

## Part C. Synthesis (not written)

The planned synthesis with results on the uniform witness bound (U) and on (M4) is not part of this release. Status after this package:
- The eightfold Buchweitz–Flenner step is PROVED for sheaves (Theorem A4) and CONDITIONAL on Pridham's perfect-complex theorem for complexes.
- (M4) + (H4) is OPEN.
- (U) is OPEN for n = 3 with d ≢ −1 and for n = 4.

---

## Credits

Markman, arXiv 2502.03415, 2509.23079, 2509.23403. Buchweitz–Flenner, Compositio Math. 137 (2003); Adv. Math. 217 (2008). Pridham, arXiv 1208.3111. Huang, J. Pure Appl. Algebra 225 (2021). Calaque–Rossi–Van den Bergh. Mukai, J. Math. Kyoto Univ. 18 (1978). Elagin (equivariant triangulated categories). Knudsen–Mumford. Weil (1977). Griffiths. Schoen, Compositio Math. 114 (1998). Floyd, arXiv 2603.20268 (status of non-split sixfolds).
