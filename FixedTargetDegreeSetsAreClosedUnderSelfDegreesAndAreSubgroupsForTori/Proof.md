# Proofs

Status: informal, not independently audited.

All manifolds are closed, connected and oriented, of the same dimension n. D(M, N) = {deg f : f: M → N}. ‖·‖ is Gromov's simplicial volume.

## 1. The closure law

**Theorem 1.** D(N, N) · D(M, N) · D(M, M) ⊆ D(M, N).

*Proof.* Degrees multiply under composition: deg(g ∘ f ∘ h) = deg g · deg f · deg h for h: M → M, f: M → N, g: N → N. ∎

**Corollary 1.** (a) Suppose N is fixed and M_e is a family with D(M_e, N) = {0} ∪ ±W_e for every e. Then D(N, N) ⊆ {−1, 0, 1} and ‖N‖ = 0. (b) Suppose M is fixed and N_e is a family with D(M, N_e) = {0} ∪ ±W_e for every e. Then D(M, M) ⊆ {−1, 0, 1}.

*Proof.* (a) Choose e with W_e = {1}. Then 1 ∈ D(M_e, N), so D(N, N) ⊆ D(M_e, N) = {−1, 0, 1} by Theorem 1. Choose e with W_e = ℕ. By Gromov's inequality, |deg f| · ‖N‖ ≤ ‖M_e‖ < ∞ (Gromov, Publ. IHÉS 56 (1982), §0.5), so ‖N‖ > 0 would make D(M_e, N) finite. (b) Choose e with W_e = {1}; Theorem 1 with the factor D(M, M) gives D(M, M) ⊆ {−1, 0, 1}. ∎

## 2. Multilinear value sets

For a multilinear map T: ℤ^{b_1} × … × ℤ^{b_r} → ℤ let c(T) be the gcd of its coefficients T(e_{i_1}, …, e_{i_r}) (c(T) = 0 if T = 0), and V(T) = {T(x_1, …, x_r)} its value set.

**Lemma.** V(T) = c(T)ℤ.

*Proof.* V(T) ⊆ c(T)ℤ because every value is an integer combination of coefficients. For the converse we show c(T) ∈ V(T); then V(T) ⊇ c(T)ℤ because V(T) is closed under multiplication by integers (scale x_1). Induct on r. For r = 1, T is a linear form and Bézout gives x with T(x) = c(T). For r ≥ 2, consider the linear map L: ℤ^{b_1} → Mult(ℤ^{b_2}, …, ℤ^{b_r}; ℤ) ≅ ℤ^m, a ↦ T(a, ·, …, ·). As an integer matrix, L has entries the coefficients of T, so the gcd of its entries is c(T). By Smith normal form, L = P · diag(d_1, d_2, …) · Q with P, Q unimodular and d_1 = gcd of the entries of L = c(T). Put a = Q^{−1} e_1. Then L(a) = d_1 · P e_1, and P e_1 is primitive (P is unimodular), so c(L(a)) = d_1 = c(T). By induction c(T(a, ·, …, ·)) ∈ V(T(a, ·, …, ·)) ⊆ V(T). ∎

## 3. Tori

**Theorem 2.** (a) D(M, Tⁿ) = c_M ℤ with c_M = c(ω_M), where ω_M(a_1, …, a_n) = ⟨a_1 ∪ … ∪ a_n, [M]⟩ on H¹(M; ℤ). It is computable from a triangulation of M.
(b) For n ≥ 3 every cℤ, c ≥ 0, is D(M, Tⁿ) for some M. For n = 2 the degree sets are {0} (the sphere) and ℤ (genus ≥ 1). For n = 1, D(S¹, S¹) = ℤ.

*Proof.* (a) Tⁿ = K(ℤⁿ, 1), so [M, Tⁿ] = H¹(M; ℤ)ⁿ, with f ↦ (f*θ_1, …, f*θ_n) for the standard basis θ_i of H¹(Tⁿ). Every tuple occurs. The fundamental class of Tⁿ is dual to θ_1 ∪ … ∪ θ_n, so deg f = ⟨f*θ_1 ∪ … ∪ f*θ_n, [M]⟩ = ω_M(f*θ). So D(M, Tⁿ) = V(ω_M), and ω_M factors through H¹(M; ℤ) ≅ ℤ^{b_1}, which is free. Apply the Lemma. Cohomology and cup products are computable from a triangulation, hence so is c_M.

(b) c = 0: M = Sⁿ. For n ≥ 3 and c ≥ 1, by Sullivan (Topology 14 (1975)) there is a closed oriented 3-manifold Y with H¹(Y; ℤ) ≅ ℤ³ and triple cup form μ = c · θ_1 ∧ θ_2 ∧ θ_3. Put M = Y × T^{n−3}. By Künneth, H¹(M) = H¹(Y) ⊕ H¹(T^{n−3}). Expanding a product of n degree-one classes multilinearly, a term with i factors from Y and n − i from T^{n−3} vanishes unless i ≤ 3 and n − i ≤ n − 3, so unless i = 3. So ω_M = ±μ ⊗ det_{n−3} (shuffle signs only), whose coefficients are ±c and 0. So c_M = c. For n = 2, ω is the intersection form of the surface, which is zero for S² and unimodular, with content 1, for genus ≥ 1. ∎

So 2ℤ ∪ 3ℤ, which is symmetric, contains 0, is c.e. and is closed under D(Tⁿ, Tⁿ) = ℤ, is not a degree set into Tⁿ.

## 4. CP²

**Theorem 3.** For a closed oriented 4-manifold M, D(M, CP²) = {Q_M(x, x) : x ∈ H²(M; ℤ)/torsion}. Membership of d is decidable, uniformly in (M, d).

*Proof.* CP^∞ = K(ℤ, 2) is obtained from CP² by attaching cells of dimension ≥ 6. By cellular approximation every map from a 4-dimensional CW complex to CP^∞ is homotopic to a map into CP², so the maps M → CP² realise every class x = f*h ∈ H²(M; ℤ) (h the generator). The fundamental class of CP² is dual to h², so deg f = ⟨x², [M]⟩ = Q_M(x, x), and torsion classes pair trivially. Conversely each map gives such a value. The form Q_M (a unimodular integral form) is computable from a triangulation. Whether an integral quadratic polynomial equation has an integral solution is decidable, uniformly in the equation (Siegel, *Zur Theorie der quadratischen Formen*, Nachr. Akad. Wiss. Göttingen 1972; Grunewald–Segal, J. reine angew. Math. 569 (2004)); both cited, not opened. Apply it to Q_M(x, x) = d. ∎

D(CP², CP²) is the set of squares, and D(M, CP²) is indeed closed under multiplication by squares (x ↦ kx), as Theorem 1 requires.

## 5. Positive simplicial volume

**Theorem 4.** Let ‖N‖ > 0 and fix a rational C ≥ 1/‖N‖. For every M with a triangulation having t(M) top simplices, D(M, N) ⊆ [−C t(M), C t(M)]. D(M, N) is c.e. uniformly in M (Löh–Uschold; or directly: enumerate simplicial maps from subdivisions of M to a fixed triangulation of N and compute their degrees, which by simplicial approximation reach every homotopy class). Hence D(M, N) is a c.e. subset of a computable finite interval, so as a finite set it is computable in the limit.

*Proof.* The sum of the oriented top simplices is a fundamental cycle with ℓ¹-norm t(M), so ‖M‖ ≤ t(M). Gromov's inequality gives |deg f| ≤ ‖M‖/‖N‖ ≤ C t(M). Limit computability: at stage s output the set of degrees enumerated so far; it changes at most 2Ct(M) + 1 times. ∎

## 6. CP³ and cubic forms

**Theorem 5.** (a) For a closed oriented 6-manifold M, D(M, CP³) = {F_M(x) : x ∈ H²(M; ℤ)/torsion}, F_M(x) = ⟨x³, [M]⟩ = μ_M(x, x, x), with μ_M the symmetric trilinear cup form.
(b) For every symmetric integral trilinear form μ on ℤ^b there is a simply connected closed spin 6-manifold M with H²(M; ℤ) ≅ ℤ^b and μ_M = 2μ.
(c) Let R = {(F, d) : ∃ x ∈ ℤ^b, F(x) = d}, F ranging over cubic forms F(x) = μ(x, x, x) with μ symmetric integral trilinear (the classically integral cubic forms). Then the uniform degree problem P = {(M, d) : d ∈ D(M, CP³)} and R are Turing-equivalent (indeed many-one equivalent).

*Proof.* (a) As for Theorem 3: CP^∞ = CP³ ∪ cells of dimension ≥ 8, so every class x ∈ H²(M; ℤ) is f*h for some f: M → CP³, and deg f = ⟨x³, [M]⟩.

(b) Wall (*Classification problems in differential topology V: on certain 6-manifolds*, Invent. Math. 1 (1966); cited, not opened) realises every system (H free of rank b, μ′ symmetric trilinear on H, p ∈ Hom(H, ℤ)) satisfying μ′(x, x, y) ≡ μ′(x, y, y) (mod 2) and p(x) ≡ 4μ′(x, x, x) (mod 24) by a simply connected spin 6-manifold with H² = H, cup form μ′ and first Pontryagin class p. Take μ′ = 2μ: the parity condition holds since both sides are even. We need a linear p with p(x) ≡ 8μ(x, x, x) (mod 24), i.e. p = 8ℓ with ℓ linear and ℓ(x) ≡ μ(x, x, x) (mod 3). The function g(x) = μ(x, x, x) mod 3 is additive, because g(x + y) − g(x) − g(y) = 3μ(x, x, y) + 3μ(x, y, y) ≡ 0, and g(kx) = k³ g(x) ≡ k g(x) (mod 3) by Fermat. So ℓ(x) = Σ x_i μ(e_i, e_i, e_i) works.

(c) P ≤ R: by (a), (M, d) ∈ P iff (F_M, d) ∈ R, and F_M is computable from M and classically integral. R ≤ P: by (b), (F, d) ∈ R iff (M_F, 2d) ∈ P where M_F realises 2μ, since 2F(x) = 2d iff F(x) = d. M_F is computable from μ: Wall's realisation is by an explicit handle construction, and in any case a manifold with given (H, μ′, p) can be found by a terminating search. Enumerate finite simplicial complexes together with certificates that every vertex link is a PL 5-sphere, given as a sequence of bistellar moves to the boundary of the 6-simplex (Pachner), and compute their invariants. Smooth manifolds are PL-triangulable (Whitehead), so the manifold of (b) appears in the enumeration. ∎

## 7. Remarks

- Corollary 3 of the README collects: Sⁿ (D(Sⁿ, Sⁿ) = ℤ), Tⁿ, CPⁿ (self-degrees kⁿ) and every target with a self-map of degree ≥ 2 fail Q2 by Corollary 1(a); targets with ‖N‖ > 0 fail by finiteness; CP² and Tⁿ moreover have uniformly decidable degree sets.
- Where universality can live. The degree into Tⁿ is one multilinear readout with no constraints on the unknowns, which the Lemma shows is arithmetically empty. Into CP² it is one quadratic readout without constraints, which Siegel's theorem decides. Into CP³ it is one cubic readout without constraints. The base package's universality for Tⁿ (one fixed table of many determinants) needs many simultaneous prescriptions, which a single degree cannot express. So a fixed target for Q2 must make the *maps* constrained: the existence of a map M → N must itself carry equations. This happens for targets with nontrivial rational homotopy above the generators (Manin's obstruction theory) and for aspherical targets with non-abelian fundamental group, which are the two candidate classes named in the README.
