# Self-map degrees of Sullivan models as determinant images of tensor stabilisers

Status: informal, for review. A dictionary between minimal Sullivan algebras built from alternating-matrix tuples and tensor isomorphism, with a check of two literature claims (Chen–Grochow–Qiao–Tang–Zhang arXiv 2306.03135; Bläser–Li–Qiao–Rogovskyy arXiv 2503.07299).

## Headline

**Best new theorem (N1 + N6).** Every tuple δ of alternating n×n matrices over Q defines a 2-connected, elliptic, Poincaré-duality minimal Sullivan algebra R_δ. Its automorphism group is the stabiliser of δ under GL(V)×GL(W). Its set of self-map degrees is exactly {0} ∪ {det α · det β : (α,β) ∈ Stab(δ)}. Two such algebras are isomorphic exactly when the tuples are. Consequences: rational homotopy equivalence of such models is complete for tensor isomorphism over Q and GI-hard (N2); degree-one equivalence is the rational counterpart of special-linear tensor isomorphism (N3); and for Zariski-generic δ with n ≥ 400 and 3 ≤ m ≤ n(n−1)/4, the nonzero degrees form finitely many cosets of the group of (n+2m)-th powers (N6).

**Assessment.** Item 34 is misattributed and misstated. The paper is by Bläser, Li, Qiao and Rogovskyy (arXiv 2503.07299). It treats bilinear maps V×V→W, with one GL(V) acting on two modes, not general 3-tensors. It bounds the average automorphism order by q−1+q^(−Ω(n²)), and only when m is linear in n. Item 33 is accurate apart from field restrictions. Its source also poses Open Question 1.9 (is TI_SL ⊆ TI?). The authors there suspect GI ≤ TI_SL, which follows at once from the zero-padding inclusion (N8).

## Assessment

| Item | Verdict | Source | Reason |
|---|---|---|---|
| 33 | VALID-WITH-CORRECTION | Literature: Chen–Grochow–Qiao–Tang–Zhang, "On the complexity of isomorphism problems for tensors, groups, and polynomials III: actions by classical groups", arXiv 2306.03135 (ITCS 2024) | All four claims are in the abstract and in Theorems 1.3, 1.4, 1.6 and 1.7. The field and group restrictions are missing (see below). |
| 34 | VALID-WITH-CORRECTION | Literature: Bläser–Li–Qiao–Rogovskyy, "On average orders of automorphism groups of bilinear maps over finite fields", arXiv 2503.07299 | Four authors, not "Yinan Li". The objects are bilinear maps V×V→W (general, symmetric or alternating) under GL(V)×GL(W), not 3-tensors under three general linear groups. The result holds only for m = Cn+R. "Constant" means bounded by q−1+q^(−Ω(n²)), which tends to q−1, the size of the trivial automorphism group. Our package RandomAlternatingSpacesAreRigidFromDimensionThree extends the "almost all are rigid" consequence to the full range 3 ≤ m ≤ N−3, but not the average-order bound itself. |

### Corrections in full

**Item 33 (corrected).** Chen–Grochow–Qiao–Tang–Zhang prove the following.
- **Theorem 1.4.** Let G be any family of groups preserving a polynomial-time-constructible family of bilinear forms; this includes orthogonal and symplectic groups. For each of the five natural actions on 3-way arrays, G-isomorphism reduces to GL-isomorphism. The proof encodes the form constraints as a tensor system and applies the Futorny–Grochow–Sergeichuk theorem.
- **Theorem 1.6.** For the real orthogonal and complex unitary group families only, the five isomorphism problems on 3-way arrays are polynomial-time equivalent.
- **Theorem 1.7.** For the same two families, d-tensor isomorphism reduces to 3-tensor isomorphism for every fixed d.
- **Theorem 1.3.** Graph isomorphism reduces to bilinear-form G-pseudo-isometry for every family with S_n ≤ G_n ≤ GL_n. In particular GI reduces to TI over orthogonal and unitary groups.

Item 33's wording omits "over R" and "over C" in the second and third claims. It also omits that the first claim concerns 3-way arrays. The paper's Open Question 1.9 ("Is TI_SL contained in TI? Are they equal?") is the source of the special-linear question.

**Item 34 (corrected).** Bläser, Li, Qiao and Rogovskyy (Theorem 1.1) consider V = F_q^n, W = F_q^m with m = Cn+R for rational constants C > 0 and R. For all large n, the average order of Aut(φ) = {(P,Q) ∈ GL(V)×GL(W) : (P,Q)·φ = φ}, taken over all bilinear maps φ : V×V→W, is at most q−1+q^(−Ω(n²)). The same bound holds over all symmetric maps and over all alternating maps. Every φ has the q−1 automorphisms (λ·id_V, λ²·id_W).

Their applications (Theorem 1.3) determine the quadratic term in the exponent of the number of p-groups of Frattini class 2 and of the number of p-groups of class 2 and exponent p. This answers part of Question 22.8 and Question 22.11 in Blackburn–Neumann–Venkataraman, "Enumeration of finite groups". They also prove Theorem 1.5 and Corollary 1.6: all but a q^(−Ω(n²)) fraction of m-dimensional alternating matrix spaces have small automorphism groups. Again m must be Θ(n).

## Summaries of valid items

**Item 33.** Isomorphism of 3-way arrays under orthogonal, symplectic or any other form-preserving group reduces to isomorphism under general linear groups. The proof adds the defining forms as extra tensors in a tensor system and flattens the system to one tensor. For real orthogonal and complex unitary groups, the five natural actions on 3-way arrays are mutually reducible, and d-tensor isomorphism reduces to 3-tensor isomorphism. The proofs use a unitary Krull–Schmidt theorem in place of the general-linear one, and a new path-algebra construction. Graph isomorphism reduces to every one of these problems because each such group family contains the permutation matrices. (Chen–Grochow–Qiao–Tang–Zhang, arXiv 2306.03135.)

**Item 34.** For bilinear maps V×V→W over F_q with m linear in n, the average automorphism-group order is q−1+q^(−Ω(n²)). Equivalently, by Burnside's lemma, the number of isomorphism classes is (q−1+q^(−Ω(n²)))·q^(n²m)/(|GL_n(q)|·|GL_m(q)|). The proof sums fixed points over pairs of conjugacy classes. Pairs that are far from scalar have fixed spaces of codimension well above n²+m². Pairs that are almost scalar are handled by a separate eigenspace estimate. The applications are almost-tight counts of p-groups of Frattini class 2 and answers to two questions of Blackburn–Neumann–Venkataraman. (Bläser–Li–Qiao–Rogovskyy, arXiv 2503.07299.)

## New results from crossing

| # | Statement | Status |
|---|---|---|
| N1 | Sullivan–Baer dictionary. R_δ is a 2-connected elliptic PD minimal Sullivan algebra of formal dimension 3n+5m. Aut(R_δ) ≅ Stab(δ), deg(α,β) = det α · det β, the self-degree set is {0} ∪ det-image of Stab(δ), and R_δ ≅ R_δ' ⇔ δ ~ δ' | PROVED |
| N2 | Rational homotopy equivalence of 2-connected elliptic minimal Sullivan algebras (input: generators, degrees, rational differential coefficients) is TI_Q-hard and GI-hard; restricted to the family {R_δ} it is TI_Q-complete | PROVED (topological realisation by manifolds: CONDITIONAL on Sullivan's realisation theorem, stated below) |
| N3 | Padding law. On the family {R_δ}, plain equivalence reduces to degree-one equivalence via R ↦ R⊗Λ(z), \|z\| = 3 (rationally, M ↦ M×S³); for padded models the two notions coincide | PROVED; the converse reduction is OPEN, the rational counterpart of Open Question 1.9 |
| N4 | Weight-torus obstruction. Every minimal Sullivan algebra whose differential is homogeneous for a positive weight grading has self-degrees ⊇ {λ^(w₀) : λ ∈ Q}, w₀ ≥ 1, so it is flexible. Hence no PD model built multilinearly from a tensor is inflexible. This is the exact counterpart of the scalar triples (a,b,c), abc = 1, in tensor stabilisers | PROVED |
| N5 | Character-image dichotomy. For a PD minimal Sullivan algebra with finitely many generators, the nonzero self-degrees either lie in {±1} or contain (Q^×)^N for some N ≥ 1 | PROVED |
| N6 | Generic minimal flexibility. For n ≥ 400 and 3 ≤ m ≤ n(n−1)/4 there is a nonempty Zariski-open set of δ over Q with Aut(R_δ)° equal to the weight torus. For such δ, the nonzero self-degrees are a finite union of cosets of (Q^×)^(n+2m) | PROVED (uses Theorem T1 of RandomAlternatingSpacesAreRigidFromDimensionThree) |
| N7 | Orbit splitting for random alternating tuples over F_q. With probability ≥ 1−3q^(−n/40) (n ≥ 400, 3 ≤ m ≤ N/2), the GL(V)×GL(W)-orbit splits into exactly (q−1)·gcd(q−1,n,2m) orbits of SL(V)×SL(W), and into gcd(q−1,n+2m) orbits of the degree kernel. On average (from item 34) #SL-orbits = (q−1)·gcd(q−1,n,2m)·#GL-orbits·(1+O(q^(−Ω(n²)))) | PROVED |
| N8 | GI ≤ TI ≤ TI_SL over every field; TI_O ≤ TI_SO over R and TI_U ≤ TI_SU over C. This settles the special-linear half of the suspicion stated before Open Question 1.9 of arXiv 2306.03135 | PROVED |

### Common setting

Throughout, for a group G acting on a set, a normal subgroup K = ker(ψ) with ψ : G → Γ surjective onto an abelian group, and a point x:

**Lemma 0 (orbit splitting).** G·x is the union of exactly [Γ : ψ(Stab_G x)] K-orbits. If x' = g·x, then the set D(x,x') = {ψ(h) : h·x = x'} equals ψ(g)·ψ(Stab x), a coset. Moreover x' ∈ K·x ⇔ 1 ∈ D(x,x').

*Proof.* The K-orbits inside G·x correspond to the double cosets K\G/Stab(x). Since K is normal and G/K ≅ Γ, the map KgStab ↦ ψ(g)ψ(Stab) is a bijection onto Γ/ψ(Stab). The transporter from x to x' is g·Stab(x), so its ψ-image is ψ(g)ψ(Stab x). ∎

On the tensor side, G = GL(U)×GL(V)×GL(W), ψ = (det,det,det), and ψ(Stab) = Δ(T). On the Sullivan side, G = Aut(R), ψ = deg, and deg(Aut R) is the group of nonzero self-degrees, by Lemma 1 below. The rest of this section makes that correspondence literal.

**Lemma 1.** Let R = (ΛU,d) be a simply connected minimal Sullivan algebra with H(R) satisfying Poincaré duality of formal dimension n, with fundamental class [ν]. Every endomorphism φ has φ[ν] = deg(φ)·[ν]. If deg(φ) ≠ 0 then φ is an automorphism. The augmentation φ(U) = 0 is an endomorphism of degree 0.

*Proof.* H^n(R) = Q·[ν], which defines deg. Suppose deg φ ≠ 0 and H(φ)(a) = 0 with a ≠ 0 homogeneous. Duality gives b with ab = [ν]. Then deg(φ)[ν] = H(φ)(a)H(φ)(b) = 0, a contradiction. So H(φ) is injective, hence bijective because H(R) is finite-dimensional. A quasi-isomorphism between minimal Sullivan algebras is an isomorphism (Félix–Halperin–Thomas, *Rational Homotopy Theory*, Theorem 14.11). The augmentation is a cdga map because d(U) ⊆ Λ^(≥2)U is sent to 0. ∎

### N1. The Sullivan–Baer dictionary

**Definitions.** Let V = Q^n with basis x_1,…,x_n placed in degree 3, and W = Q^m with basis y_1,…,y_m placed in degree 5. A linear map δ : W → Λ²V is the same thing as a tuple of alternating matrices (A_1,…,A_m), via δ(y_k) = Σ_{i<j}(A_k)_{ij} x_i x_j. Put

R_δ = (Λ(V ⊕ W), d), with dx_i = 0 and dy_k = δ(y_k).

G = GL(V)×GL(W) acts on Hom(W,Λ²V) by (α,β)·δ = Λ²α ∘ δ ∘ β^(−1). Write Stab(δ) for the stabiliser and δ ~ δ' for lying in one orbit. Under the identification Hom(W,Λ²V) ≅ Λ²V ⊗ W*, this is the action of (α, β^(−T)) on Λ²V⊗W*. Hence Stab(δ) is isomorphic to the pseudo-automorphism group of an alternating bilinear map. When δ is injective it is isomorphic to the congruence automorphism group {α : Λ²α(δW) = δW} of the alternating matrix space δ(W).

**Theorem N1.** For every δ:
1. R_δ is a minimal Sullivan algebra. It is 2-connected, elliptic, and has finite-dimensional cohomology satisfying Poincaré duality of formal dimension 3n+5m, with fundamental class represented by ν = x_1⋯x_n y_1⋯y_m.
2. The cdga endomorphisms of R_δ are exactly the maps φ_(α,β) with φ|_V = α ∈ End V, φ|_W = β ∈ End W and δβ = Λ²α δ. In particular Aut(R_δ) = Stab(δ).
3. deg φ_(α,β) = det α · det β. Hence the self-degree set of R_δ is {0} ∪ {det α · det β : (α,β) ∈ Stab(δ)}.
4. R_δ ≅ R_δ' (equivalently, the two are quasi-isomorphic, i.e. the rational homotopy types agree) ⇔ δ ~ δ'.

*Proof.* (1) Every generator has odd degree, so ΛU is the exterior algebra on n+m generators, of dimension 2^(n+m). d is a derivation. It satisfies d² = 0 because d(dy_k) is a sum of products of cocycles x_i. Since dV = 0 and dW ⊆ Λ²V, the algebra is a Sullivan algebra (filtered by V, then W) and it is minimal. It has no generators in degrees ≤ 2, so it is 2-connected. It is finite-dimensional, so it is elliptic. Elliptic Sullivan algebras satisfy Poincaré duality (Halperin, "Finiteness in the minimal models of Sullivan", Trans. AMS 230 (1977)). The formal dimension is Σ(odd degrees) = 3n+5m.

Directly: ν is the top exterior monomial, so ν is a cocycle and H^(3n+5m) is spanned by [ν]. Also ν is not exact. The space of degree-(3n+5m−1) elements is spanned by products omitting one generator. Applying d to such a product gives a sum of terms that each replace one y_l by a sum of monomials x_i x_j with i ≠ j. Every factor x_i x_j meets a product already containing all x's except at most one, so it contains a repeated x and vanishes. Hence d(ΛU)^(top−1) = 0.

(2) In degree 3, ΛU equals V, because products have degree at least 6. In degree 5 it equals W, because there are no products of degree 5. So a graded algebra map φ satisfies φ(V) ⊆ V and φ(W) ⊆ W, and is determined by α = φ|_V and β = φ|_W. On generators, φd = dφ reads 0 = 0 on V and Λ²α(δy) = δ(βy) on W. Conversely, any such pair extends uniquely to a cdga map. φ is bijective iff α and β are.

(3) φ(ν) = α(x_1)⋯α(x_n)β(y_1)⋯β(y_m) = det α · det β · ν in the exterior algebra.

(4) An isomorphism R_δ → R_δ' is a pair (α,β) as in (2) with δ'β = Λ²α δ, i.e. δ' = (α,β)·δ. Quasi-isomorphic minimal algebras are isomorphic (Lemma 1). ∎

**Remark (two conventions).** In the tensor convention (R,T)·(ω⊗w) = Λ²Rω⊗Tw on Λ²V⊗W, a Sullivan pair (α,β) corresponds to (R,T) = (α, β^(−T)), and the degree becomes det R / det T. The weight torus (λ, λ²) of R_δ corresponds to the scalar subgroup Z = {(aI, bI) : a²b = 1} of RandomAlternatingSpacesAreRigidFromDimensionThree.

### N2. Rational homotopy equivalence is TI-hard

**Input model.** A minimal Sullivan algebra is given by a list of generators with their degrees, and the differential of each generator as a polynomial in earlier generators with rational coefficients, listed monomial by monomial.

**Theorem N2.** (a) Alternating Matrix Space Isometry over Q reduces in polynomial time to deciding whether two 2-connected elliptic minimal Sullivan algebras are isomorphic (equivalently, whether they are quasi-isomorphic). Hence that problem is TI_Q-hard and GI-hard. (b) Restricted to the family {R_δ} it is TI_Q-complete.

*Proof.* (a) Let a basis A_1,…,A_m of an alternating matrix space 𝒜 ⊆ Λ(n,Q) be given, and let δ_𝒜 be the corresponding injective map. The output R_(δ_𝒜) has n+m generators and at most m·n(n−1)/2 coefficients. By N1(4), R_(δ_𝒜) ≅ R_(δ_ℬ) iff there are (α,β) with δ_ℬβ = Λ²α δ_𝒜. Since both maps are injective, this holds iff Λ²α maps δ_𝒜(W) onto δ_ℬ(W): given such α, take β = δ_ℬ^(−1)Λ²α δ_𝒜. In matrix terms, Λ²α sends an alternating matrix a to αaα^T, so the condition says that P = α^T is an isometry 𝒜 → ℬ (P^T𝒜P = ℬ).

Grochow–Qiao ("Isomorphism problems for tensors, groups, and cubic forms: completeness and reductions", arXiv 1907.00309) prove two reductions over any field. Theorem A with Proposition 7.3 and Corollary 7.4 reduces 3-Tensor Isomorphism to Alternating Matrix Space Isometry. Proposition 7.1 reduces Graph Isomorphism to it.

(b) Hardness is (a). For membership, let δ be any map and K = ker δ. Every isomorphism (α,β) maps ker δ onto ker δ'. By the support argument of N3 below, applied to W instead of V, δ ~ δ' iff dim K = dim K' and the induced injective maps W/K → Λ²V are equivalent, i.e. iff an Alternating Matrix Space Isometry instance is a yes-instance. Alternating Matrix Space Isometry lies in TI (Grochow–Qiao, Theorem A and §7). ∎

**Topological form (CONDITIONAL).** Assume Sullivan's realisation theorem in the form: every simply connected Poincaré-duality minimal Sullivan algebra of odd formal dimension ≥ 5 is the minimal model of a closed smooth simply connected manifold (Sullivan, "Infinitesimal computations in topology", §13; Barge). Then N2 holds for "are the closed manifolds M_δ, M_δ' rationally homotopy equivalent?" when 3n+5m is odd, i.e. n+m is odd. Padding by one free generator x_(n+1) changes the parity of n and does not change the answer, by the support lemma in N3.

### N3. Padding law: plain versus degree-one equivalence

Fix the orientation classes [ν_δ] = [x_1⋯x_n y_1⋯y_m]. A *degree-one equivalence* R_δ → R_δ' is an isomorphism φ with φ[ν_δ] = [ν_δ']. By N1(3) it exists iff some (α,β) with (α,β)·δ = δ' has det α · det β = 1, i.e. iff 1 lies in the degree coset D(δ,δ') of Lemma 0.

**Support lemma.** For δ : W → Λ²V let E(δ) be the smallest subspace E ⊆ V with δ(W) ⊆ Λ²E. It exists because Λ²E ∩ Λ²E' = Λ²(E ∩ E'). Then δ ~ δ' (with dim V = dim V', dim W = dim W') iff the corestrictions δ : W → Λ²E(δ) and δ' : W → Λ²E(δ') are equivalent under GL(E)×GL(W) together with an isomorphism E(δ) → E(δ').

*Proof.* If (α,β)·δ = δ', then α(E(δ)) = E(δ'), so restricting α gives the corestricted equivalence. Conversely, extend an isomorphism γ : E(δ) → E(δ') to α : V → V' by any isomorphism between complements. The complements have equal dimension, and Λ²α δ = Λ²γ δ. ∎

**Theorem N3.** Let δ⁺ : W → Λ²(V ⊕ Qz) be δ followed by the inclusion, with |z| = 3, so that R_(δ⁺) = R_δ ⊗ Λ(z). Then

R_δ ≅ R_δ' ⇔ R_(δ⁺) and R_(δ'⁺) are degree-one equivalent ⇔ R_(δ⁺) ≅ R_(δ'⁺).

Every nonzero rational number is the degree of an automorphism of R_(δ⁺).

*Proof.* (α,β) = (I_V ⊕ λ, I_W) is an automorphism of R_(δ⁺): Λ²(I ⊕ λ) is the identity on Λ²V ⊇ δ(W). Its degree is λ. So the degree group of R_(δ⁺) is Q^×, every degree coset contains 1, and plain and degree-one equivalence coincide for padded models.

If R_δ ≅ R_δ', extend α by any scalar on z. Conversely, E(δ⁺) = E(δ) and dim(V ⊕ Qz) = dim V + 1, so by the support lemma δ⁺ ~ δ'⁺ implies δ ~ δ'. ∎

Topologically, rationally M ↦ M × S³. This is the exact counterpart of the zero-padding inclusion TI ⊆ TI_SL (item 7). With one character instead of three, one padded coordinate on one mode suffices.

**OPEN (counterpart of Open Question 1.9).** Does degree-one equivalence on {R_δ} reduce to plain equivalence? Over Q the degree group always contains (Q^×)^(n+2m) (N4), which has infinite index in Q^×. So, unlike the finite-field case, the coset of Lemma 0 ranges over an infinite quotient.

### N4. The weight-torus obstruction

**Theorem N4.** Let R = (ΛU,d) be a simply connected minimal Sullivan algebra with PD cohomology of formal dimension n ≥ 1. Suppose U = ⊕_(w≥1) U_w is a grading by positive weights for which d is weight-homogeneous (it preserves total weight). Then H^n(R) is concentrated in one weight w₀ ≥ 1, and φ_λ(u) = λ^w u for u ∈ U_w is an automorphism of degree λ^(w₀) for every λ ∈ Q^×. In particular R is not inflexible. For R_δ (weight 1 on V, 2 on W), w₀ = n+2m.

*Proof.* φ_λ is an algebra automorphism that commutes with d because d preserves weight. Weight decomposes the complex, so it decomposes H^n = Q[ν], which is therefore pure of a single weight w₀. Every nonzero element of positive degree is a combination of monomials in generators of weight ≥ 1, so w₀ ≥ 1. ∎

**Consequence.** Take any model whose generators are layered and whose differentials are multilinear in a tensor T (each generator's differential a product of one generator from each lower layer, with coefficients from T). Such a model is weight-homogeneous for the layer weights, so it is flexible. Inflexible models therefore cannot be "built from tensors with small Δ" by a multilinear encoding. Breaking the weight torus needs inhomogeneous differentials, as in the Arkowitz–Lupton and Costoya–Muñoz–Viruel constructions.

On the tensor side, the scalar triples (a,b,c) with abc = 1 lie in every stabiliser, with determinant triple (a^(n1), b^(n2), c^(n3)). N1 identifies the weight torus of R_δ with exactly this scalar subgroup (see the remark in N1).

### N5. Character-image dichotomy over Q

**Theorem N5.** Let R = (ΛU,d) be a simply connected minimal Sullivan algebra with U finite-dimensional and H(R) satisfying Poincaré duality. Let 𝒟 = {deg φ : φ ∈ End R} \ {0}. Then exactly one of the following holds:
- (i) 𝒟 ⊆ {±1}; this happens iff every degree-zero derivation θ has H(θ)[ν] = 0;
- (ii) there is N ≥ 1 with (Q^×)^N ⊆ 𝒟.

*Proof.* By Lemma 1, 𝒟 = deg(G(Q)) with G = Aut(R). The graded algebra automorphisms of ΛU form a linear algebraic group over Q: an automorphism is determined by the images of a basis of U, these range over a finite-dimensional space, and invertibility is invertibility of the linear part. G is the Zariski-closed subgroup commuting with d. The action on H^n(R) = Q[ν] gives a Q-character χ : G → G_m, χ(φ) = deg φ. Its differential at the identity is dχ(θ) = (coefficient of [ν] in H(θ)[ν]) on Lie G = Der_0(R), the degree-zero derivations commuting with d.

If dχ = 0, then χ is trivial on G°, because in characteristic 0 a homomorphism of connected groups with zero differential is trivial. So χ factors through the finite group π_0(G), and χ(G(Q)) is a finite subgroup of Q^×, i.e. contained in {±1}.

If dχ ≠ 0, χ is nontrivial on G°. Take a Levi decomposition G° = R_u ⋊ L over Q (Mostow). χ is trivial on the unipotent R_u and on the semisimple [L,L], so it is nontrivial on the central torus S = Z(L)°, a Q-torus. Write S = S_s·S_a with S_s the maximal Q-split subtorus and S_a the maximal anisotropic subtorus. Every Q-rational character is trivial on S_a (Borel, *Linear Algebraic Groups*, 8.15). Hence χ|_(S_s) ≠ 1. With S_s ≅ G_m^r over Q, χ(t) = Π t_i^(e_i) and some e_j ≠ 0. The cocharacter λ ↦ (1,…,λ,…,1) lies in S_s(Q) ⊆ G(Q) and has degree λ^(e_j). So (Q^×)^(|e_j|) ⊆ 𝒟. ∎

N5 recovers the rational equivalence "every degree-zero derivation kills [ν] ⇔ all self-degrees lie in {−1,0,1}" (items 1–2). It sharpens the flexible side from "infinitely many degrees" to "all N-th powers". It is the rational counterpart of the tensor dichotomy: over F_q the determinant image is a subgroup of a finite group, while over Q it is either contained in {±1} or contains all N-th powers. The cocharacter produced by the proof gives a Z-weight grading detecting [ν]. Our argument does not show that the weights can be chosen positive.

### N6. Generic minimal flexibility

**Theorem N6.** Let n ≥ 400 and 3 ≤ m ≤ n(n−1)/4. There is a nonempty Zariski-open subset 𝒰 of Hom(W,Λ²V) over Q such that for every δ ∈ 𝒰(Q):
- Der_0(R_δ) = Q·θ_wt, where θ_wt is the weight derivation (1 on V, 2 on W);
- Aut(R_δ)° is the weight torus {(λI, λ²I)};
- the nonzero self-degrees of R_δ form a finite union of cosets c_1(Q^×)^(n+2m) ∪ … ∪ c_r(Q^×)^(n+2m), and this is a subgroup of Q^× containing (Q^×)^(n+2m) with finite index.

**Input.** Theorem T1 of RandomAlternatingSpacesAreRigidFromDimensionThree: for every prime power q, n ≥ 400 and 3 ≤ m ≤ N/2 with N = n(n−1)/2, a uniformly random A ∈ Λ²F_q^n ⊗ F_q^m has PsAut(A) = Z with probability ≥ 1−3q^(−n/40), where |Z(F_q)| = q−1.

*Proof.* Work in the tensor convention, which is legitimate by the remark in N1: stabiliser dimensions agree. Let Ω = Λ²V⊗W ≅ A^(Nm) over Z, and let 𝒮 ⊆ (GL_n×GL_m)×Ω be the stabiliser group scheme over Ω. By Chevalley's semicontinuity theorem (EGA IV_3, 13.1.3) composed with the identity section, x ↦ dim 𝒮_x is upper semicontinuous on Ω. For a group scheme over a field, the local dimension at the identity is its dimension. So F = {x : dim 𝒮_x ≥ 2} is closed in Ω.

Suppose F contains the generic point of the irreducible scheme Ω. Then F = Ω. Take a prime power q ≥ 3 and A ∈ Ω(F_q) with PsAut(A)(F_q) = Z(F_q); T1 supplies one, since 1−3q^(−n/40) > 0. Let H = ((𝒮_A)_red)°, a smooth connected F_q-group (F_q is perfect) of dimension ≥ 2. We show |H(F_q)| > q−1, contradicting H(F_q) ⊆ Z(F_q).

Let U_H be the unipotent radical and L = H/U_H, reductive of rank r with N_L positive roots. By Lang's theorem H(F_q) → L(F_q) is onto. Since U_H is split over the perfect field F_q, |H(F_q)| = q^(dim U_H)·|L(F_q)|. L has an F_q-Borel B = T⋉U_B (Lang), so |L(F_q)| ≥ |T(F_q)|·q^(N_L). Also |T(F_q)| = Π|q−ζ_i| ≥ (q−1)^r, with ζ_i the Frobenius eigenvalues on X(T), which are roots of unity. The case analysis on dim H = dim U_H + r + 2N_L ≥ 2:
- dim U_H ≥ 2 gives ≥ q²;
- dim U_H = 1 forces L ≠ 1, hence r ≥ 1, giving ≥ q(q−1);
- dim U_H = 0 with r ≥ 2 gives ≥ (q−1)²;
- dim U_H = 0 with r = 1 forces N_L ≥ 1, giving ≥ q(q−1).

Each bound exceeds q−1 for q ≥ 3. This contradiction shows that the generic point lies outside F. So {dim 𝒮_x ≤ 1} is a nonempty open set, and its trace on Ω_Q is a nonempty open 𝒰.

The weight torus lies in every stabiliser, so dim = 1 on 𝒰. In characteristic 0 stabilisers are smooth, so Der_0(R_δ) = Lie Stab(δ) is 1-dimensional, spanned by θ_wt. Then Aut(R_δ)° is a 1-dimensional connected group containing the weight torus, so it equals it. Aut(R_δ)(Q) is a finite union of cosets g_i·Aut°(Q) because π_0 is finite. Applying deg and N4 gives the coset description. The image is a subgroup containing (Q^×)^(n+2m), and the union is finite, so the index is finite. ∎

The enumeration data below indicate that the same conclusion holds already for n ≥ 7, m ≥ 3 and for n ∈ {5,6}, m ≥ 4. They also show that it fails for m ≤ 2 and for (n,m) ∈ {(5,3),(6,3)}.

### N7. Orbit splitting for random alternating tuples (items 34, 35 × our stock)

**Theorem N7.**
- (a) Let n ≥ 400, 3 ≤ m ≤ N/2, and let A be uniform in Λ²F_q^n⊗F_q^m. With probability ≥ 1−3q^(−n/40):
  - the GL(V)×GL(W)-orbit of A is the union of exactly (q−1)·gcd(q−1, n, 2m) orbits of SL(V)×SL(W);
  - it is the union of exactly gcd(q−1, n+2m) orbits of the "degree" kernel K = ker(det R / det T);
  - in particular it is never (q−1)², and the determinant coset is never a single point unless gcd(q−1,n,2m) = 1.
- (b) (From item 34.) For bilinear, symmetric or alternating maps V×V→W with m = Cn+R and n large, under the Bläser–Li–Qiao–Rogovskyy action, #(SL(V)×SL(W)-orbits) = (q−1)·gcd(q−1,n,2m)·#(GL(V)×GL(W)-orbits)·(1+O(q^(−Ω(n²)))).

*Proof.* (a) By T1, Stab(A) = Z = {(aI, a^(−2)I)} with the stated probability. By Lemma 0 with ψ = (det,det), the orbit splits into [(F_q^×)² : ψ(Z)] pieces. ψ(Z) is generated by (g^n, g^(−2m)) for a generator g of F_q^×, so it has order (q−1)/gcd(q−1,n,2m). This gives (q−1)·gcd(q−1,n,2m). With ψ = det R / det T, ψ(aI, a^(−2)I) = a^(n+2m), whose image has index gcd(q−1, n+2m).

(b) Let G = GL(V)×GL(W) and S = SL(V)×SL(W). The trivial subgroup Z' = {(λI, λ²I)} lies in every Aut(φ), and |Z' ∩ S| = #{λ : λ^n = λ^(2m) = 1} = g := gcd(q−1,n,2m). Burnside's lemma gives #orb_S = (|Ω|/|S|)·E_φ|Aut(φ) ∩ S|. Since (Aut∩S)∖(Z'∩S) ⊆ Aut∖Z', we have g ≤ E|Aut∩S| ≤ g + (E|Aut| − (q−1)) ≤ g + q^(−Ω(n²)) by their Theorem 1.1. Likewise #orb_G = (|Ω|/|G|)·E|Aut| ∈ (|Ω|/|G|)·[q−1, q−1+q^(−Ω(n²))]. Divide, using |G|/|S| = (q−1)². ∎

This gives the correct form of the random-tensor splitting claim for the alternating and bilinear models. The splitting number is governed by gcd(q−1, n, 2m), because the scalar subgroup always survives in the stabiliser.

### N8. GI ≤ TI_SL, and the orthogonal and unitary analogues

**Theorem N8.** Over every field F, 3-Tensor Isomorphism (and hence GI) reduces to 3-tensor isomorphism under SL×SL×SL. Over R, orthogonal 3-tensor isomorphism reduces to SO×SO×SO isomorphism; over C, unitary reduces to SU×SU×SU.

*Proof.* For T ∈ U⊗V⊗W, let U_T, V_T, W_T be the smallest subspaces with T ∈ U_T⊗V⊗W, and so on. Then T ∈ U_T⊗V_T⊗W_T, and any isomorphism maps supports onto supports. Pad: T̃ = T ∈ (U⊕Fe)⊗(V⊕Fe)⊗(W⊕Fe).

If g·T = T', then (g_i ⊕ det(g_i)^(−1))_i lies in SL³ and maps T̃ to T̃'. In the orthogonal case use g_i ⊕ det g_i, which is orthogonal with determinant 1. In the unitary case use g_i ⊕ det(g_i)^(−1), which has modulus 1.

Conversely, any isomorphism h of T̃ and T̃' restricts to isomorphisms of the supports, which lie inside U, V, W and carry T to T'. Extend each restriction to an isomorphism of U (resp. V, W) by matching complements, which have equal dimension. In the orthogonal and unitary cases, match orthonormal bases of the orthogonal complements inside U. GI ≤ 3TI is Grochow–Qiao Corollary 3.7 / Proposition 7.1. ∎

Before their Open Question 1.9, Chen–Grochow–Qiao–Tang–Zhang write that they suspect GI ≤ TI_Sp and GI ≤ TI_SL. N8 settles the SL part. The Sp part remains open.

## What is new relative to the sources

- N1: the dictionary itself, identifying the self-degree set with the determinant image of an alternating-tuple stabiliser. The construction is the degree-shifted Chevalley–Eilenberg algebra of a class-two nilpotent Lie algebra; the degree-and-stabiliser identification is new here.
- N2: the first TI-hardness and GI-hardness statement for rational homotopy equivalence of minimal models.
- N3: the Sullivan form of zero-padding (×S³), and the formulation of the rational counterpart of Open Question 1.9.
- N4: identification of the weight torus with the scalar-triple subgroup, and the resulting no-go for multilinear tensor-built inflexible models.
- N5: the "{±1} or all N-th powers" dichotomy, sharper than the infinite-degree form of items 1–2.
- N6: generic Aut° = weight torus for alternating-tuple models, transferred from our finite-field rigidity theorem by a semicontinuity and point-count argument.
- N7: exact SL-orbit and degree-kernel splitting counts for random alternating tuples, and the average form from item 34.
- N8: GI ≤ TI_SL, TI_O ≤ TI_SO, TI_U ≤ TI_SU, which answer the SL part of the remark preceding Open Question 1.9 of arXiv 2306.03135.

## Enumeration-only data

dim Der_0(R_δ) is the nullity of the linear system δb = a·δ in (a,b) ∈ gl_n×gl_m. It was computed modulo the prime 10^9+7 for random integer tuples with entries in [−10,10], three trials each. All three trials agreed in every case. The rank modulo a prime is at most the rank over Q, so the computed nullity is at least the true nullity over Q.

| n \ m | 1 | 2 | 3 | 4 | 5 |
|---|---|---|---|---|---|
| 3 | 7 | 7 | 9 | – | – |
| 4 | 11 | 8 | 7 | 8 | 11 |
| 5 | 16 | 9 | 4 | 1 | 1 |
| 6 | 22 | 10 | 2 | 1 | 1 |
| 7 | 29 | 11 | 1 | 1 | 1 |
| 8 | 37 | 13 | 1 | 1 | 1 |
| 9 | 46 | 13 | 1 | 1 | 1 |

A value of 1 means only the weight derivation, i.e. the conclusion of N6. Wherever this happens for one integer tuple, it certifies (as data, not as a proof here) that the open set 𝒰 of N6 is nonempty for that (n,m).

## Open questions

1. (Rational counterpart of Open Question 1.9.) Does degree-one equivalence of the models R_δ reduce to plain equivalence? Is degree-one equivalence even decidable uniformly? It asks whether a given rational number lies in χ(Aut(Q)), a question about rational points on a torsor under ker χ.
2. Lower the range of N6 to its apparent truth (n ≥ 7, m ≥ 3; n = 5,6, m ≥ 4) by a hand-proved witness. Determine the component group Aut(R_δ)/Aut° for generic δ: is it trivial, which would make the degree group exactly (Q^×)^(n+2m)?
3. Is there an inhomogeneous perturbation R_δ + ε, killing the weight torus, whose automorphism group stays controlled by Stab(δ)? That would give inflexible PD models whose degree group is read off from a determinant image, which N4 rules out for homogeneous encodings.
4. GI ≤ TI_Sp (the remaining half of the suspicion before Open Question 1.9 of arXiv 2306.03135). Zero-padding fails because Sp(2n) ⊕ 1 is not symplectic.
5. An average-order theorem (item 34 form) for 3-tensors under three independent general linear groups, with trivial subgroup {(a,b,c) : abc = 1} of order (q−1)². With it, N7(b) would extend to U⊗V⊗W, with splitting number (q−1)²·gcd(q−1, n_1, n_2, n_3)-type corrections.
