# Proofs

Informal, not independently audited. Steps that quote the literature from memory rather than from a checked statement are marked [recalled].

## 0. Conventions and effectivity facts

K is one of: (a) a number field; (b) ℂ(t) with inputs over ℚ̄(t); (c) F_q(t). In all cases K is the function field of a "base" B: Spec O_K, P¹_ℂ, P¹_{F_q}. Inputs are given by polynomial equations with coefficients in a computable presentation (in case (b), ℚ̄(t), so that ℚ̄-arithmetic is exact).

**E1 (Σ⁰₁).** CL_K is Σ⁰₁. Cases (a), (c): search. Case (b): if U has a ℂ(t)-point it has a ℚ̄(t)-point (the coordinates lie in the function field of a ℚ̄-variety V; specialise at a ℚ̄-point of a dense open of V where denominators do not vanish), and "a ℚ̄(t)-point with numerators and denominators of degree ≤ d" is an existential sentence of ACF₀ with parameters in ℚ̄, decidable by quantifier elimination.

**E2 (geometry of the input).** From equations of U one computes: the irreducible and geometrically irreducible components, the singular locus, the normalisation, a smooth projective model C, its genus g, the finite set of K-rational points of U lying in the singular locus or in non-geometrically-integral components (an integral but not geometrically integral curve has only finitely many K-points, contained in the intersection of conjugate geometric components, which is a computable finite set), and the finite set Z ⊂ C of closed points not over the smooth locus of U. All are standard Gröbner-basis computations over K.

So U(K) ≠ ∅ iff either one of the finitely many computable exceptional points is K-rational, or (C ∖ Z)(K) ≠ ∅ for one of the finitely many smooth projective models C with finite removed set Z.

**E3 (local solubility).** For a smooth projective curve C over K, C(K_v) ≠ ∅ is decidable for each place v, and there is a computable finite set S of places outside which it holds automatically (good reduction plus Hensel; residue fields finite in (a), (c) with Weil bounds for g ≥ 1 once the residue field is large, and ℂ, algebraically closed, in (b)). In case (b) the archimedean place does not exist; in case (a) real places are handled by Sturm sequences.

**E4 (heights).** For an elliptic curve E/K with trace zero (case (b), (c)) or any E (case (a)), E(K) is finitely generated (Mordell–Weil; Lang–Néron). The canonical height ĥ is a positive definite quadratic form on E(K)/tors. In cases (b), (c) it takes rational values computable exactly by Shioda's formula ĥ(P) = 2χ + 2(P·O) − Σ_v contr_v(P), and points of height ≤ H are sections of bounded degree, a finite computable set (case (c): finitely many candidates; case (b): a 0-dimensional ℚ̄-variety, computable by elimination; finiteness because E(K) is f.g. and ĥ is positive definite modulo torsion). In case (a), ĥ is a computable real with an explicit bound |ĥ − h| ≤ c(E).

**E5 (saturation).** Given r = rank E(K), generators of E(K) are computable: search until r independent points are found (independence certified by a nonzero regulator, exact in (b), (c), by interval arithmetic in (a)); bound the index of their span by Hermite's inequality using a computable lower bound for ĥ on non-torsion points; saturate at the finitely many primes below the bound (Siksek's method). This is part (a) of the proof of Theorem 1 in `afb184d`; it uses only E4 and works verbatim in all three cases.

**E6 (Selmer groups).** For n ≥ 2 prime to the characteristic, the n-Selmer group Sel⁽ⁿ⁾(E/K) ⊂ H¹(K, E[n]) is finite and computable, and each element is represented by an explicit n-covering C_s → E with C_s a genus-one normal curve of degree n. Case (a): Cassels; Cremona–Fisher–O'Neil–Simon–Stoll. Case (c): the same algebra over a global field. Case (b) (revised 2026-12-10; the first version only sketched this case, citing an étale-cohomology algorithm and "searching explicit models", and is replaced by the following elementary argument). Take n = 2; this is all that §1.1 needs. Write E: y² = f(x) with f ∈ ℚ̄[t][x] monic cubic, separable over K = ℚ̄(t); A = K[x]/(f) = ∏ K_i, where K_i = ℚ̄(B_i) are function fields of smooth projective curves B_i → P¹ (computable: factor f over K, normalise). Let θ be the image of x in A. The classical 2-descent map μ: E(K)/2E(K) → A^*/A^{*2}, P ↦ x(P) − θ (with the usual modification at 2-torsion points) is an injective homomorphism into ker(N: A^*/A^{*2} → K^*/K^{*2}); this is field-independent algebra (Kummer theory for E[2] ≅ ker(Res_{A/K} μ₂ → μ₂), any field of characteristic ≠ 2). For α ∈ A^* with N(α) = c² ∈ K^{*2}, write z = z₀ + z₁θ + z₂θ² and expand α z² = a₀(z) + a₁(z)θ + a₂(z)θ²; the curve

D_α: a₂(z) = 0, a₁(z) = −w² in P³(z₀ : z₁ : z₂ : w), with D_α → E, (z, w) ↦ (x, y) = (a₀(z)/w², c·N(z)/w³),

is a genus-one curve (the degenerate cases at 2-torsion points are treated separately, as usual), and D_α(K) ≠ ∅ iff α ∈ μ(E(K)/2), because a K-point of D_α is exactly a point P with x(P) − θ = α·(z/w)². These formulas are explicit over K.

*The finite group H.* Let S ⊂ P¹(ℚ̄) be the computable finite set of places of bad reduction, places where the model is not integral, and ∞. For v ∉ S, E(K_v) is an extension of the reduction E_v(ℂ) by a formal group, both 2-divisible in characteristic 0, so E(K_v)/2 = 0; hence μ(P) is a square in A ⊗ K_v, and in particular has even valuation at every place of every B_i above v. So μ(E(K)/2) ⊂ H := {α ∈ ker N : v_w(α) even for all places w of B_i not above S}. H is finite and has computable representatives: with U_i = B_i ∖ (preimage of S), there is an exact sequence 0 → O(U_i)^*/O(U_i)^{*2} → H_i → Pic(U_i)[2], where H_i is the group of classes in K_i^*/K_i^{*2} with even valuations on U_i. Here O(U_i)^* = ℚ̄^* × (finitely generated group of functions with divisor supported on the finite set B_i ∖ U_i, computable by Riemann–Roch), and ℚ̄^* is 2-divisible, so the first term is finite and explicit. Pic(U_i)[2] is a quotient of Jac(B_i)[2] plus the classes supported on B_i ∖ U_i; Jac(B_i)[2] is a computable finite group (its points are the degree-0 classes D with 2D principal; they form a 0-dimensional ℚ̄-variety computable by elimination), and for each candidate class D one decides by Riemann–Roch whether 2D = div(h) on U_i and obtains h. So H = ker N ∩ ∏ H_i is a finite group with explicit representatives α, and the coverings D_α are explicit.

Consequently, for case (b) with n = 2: #E(K)/2E(K) = #{α ∈ H : D_α(K) ≠ ∅}, which is what §1.1 uses; one may intersect H with the local conditions at S to get Sel⁽²⁾, but this is not needed. No étale-cohomology algorithm and no unbounded search are used.

In all cases: s ∈ Sel⁽ⁿ⁾ lies in the image of the Kummer map δ: E(K)/nE(K) → Sel⁽ⁿ⁾ iff C_s(K) ≠ ∅.

**E7 (fibre test, added 2026-12-10).** For the direction CL ≤ R in genus one (§1.3), no Selmer group is needed. Let C be a genus-one curve over K with a K-rational divisor D of degree d ≥ 1 (a hyperplane section), E = Jac(C), and π: C → E, Q ↦ [dQ − D] (explicit by Riemann–Roch on C). The fibre π^{−1}(P) over P ∈ E(K) is a torsor under E[d] whose class is ξ − δ(P), where ξ ∈ H¹(K, E[d]) is the class of the d-covering π. Hence, if P₁, …, P_N are representatives of E(K)/dE(K) (computable once generators of E(K) are known, E5), then C(K) ≠ ∅ ⟺ some fibre π^{−1}(P_i) has a K-rational point. Each fibre is an explicit zero-dimensional K-scheme, and its rational points are found by factoring. This works verbatim in cases (a), (b), (c) whenever E(K) is finitely generated.

## 1. Theorem A

### 1.1 R_K ≤_tt CL_K

Fix a prime n prime to the characteristic. Given E, compute Sel⁽ⁿ⁾(E/K) and the coverings C_s (E6), and the torsion E(K)[n] (finite, computable). Ask the oracle all questions "C_s(K) ≠ ∅?" (computed in advance: truth-table). Then #E(K)/nE(K) = #{s : C_s(K) ≠ ∅} and #E(K)/nE(K) = n^{R(E)} · #E(K)[n], so R(E) is read off. ∎

### 1.2 F_K ≤_T CL_K

Given C of genus ≥ 2 with C(K) finite, enumerate C(K) by search, P₁, P₂, …. After the k-th point, ask the oracle whether U_k = C ∖ {P₁, …, P_k} (a quasi-projective curve, given by equations) has a K-point. The first k with answer "no" gives C(K) = {P₁, …, P_k} (k = 0 included: ask first about C itself). This terminates because C(K) is finite. ∎

### 1.3 CL_K ≤_T R_K ⊕ F_K

By E2 it suffices to decide (C ∖ Z)(K) ≠ ∅ for C smooth projective of genus g and Z finite.

- **g = 0.** C is a conic. C(K) ≠ ∅ is decidable: Hasse–Minkowski in (a) and (c) (local solubility at the finitely many places of E3); Tsen in (b) (always yes). If C(K) ≠ ∅ then C ≅ P¹ over K, and P¹(K) ∖ Z is non-empty because K is infinite.
- **g = 1.** First decide C(K) ≠ ∅. If C is not everywhere locally soluble (E3), answer no. Otherwise compute E = Jac(C), a K-rational divisor of degree n ≥ 1 (hyperplane section), and the class s of C as an n-covering of E; s ∈ Sel⁽ⁿ⁾(E). Using R_K, compute generators of E(K) (E5), hence δ(E(K)/n) ⊂ Sel⁽ⁿ⁾ as a finite list, and test s ∈ δ(E(K)/n) [this is part (c) of `afb184d` Theorem 1; concretely, by the fibre test E7, which needs only representatives of E(K)/nE(K) and factorisation over K, in all cases]. Case (b), constant E = E₀ ×_ℂ ℂ(t): here E(K) = E₀(ℂ) is not finitely generated, but Sha(E₀/ℂ(t)) ≅ Br(E₀ × P¹) = Br(E₀) = 0 (Grothendieck; Br of a curve over ℂ vanishes and Br is a birational invariant of smooth projective surfaces), so C(K) ≠ ∅ iff C is everywhere locally soluble, decided by E3.
  If C(K) ≠ ∅, fix O ∈ C(K) so that C ≅ E. If R(E) > 0 (or E is constant in case (b)), C(K) is infinite and (C ∖ Z)(K) ≠ ∅. If R(E) = 0, C(K) ≅ E(K)_tors is finite and computable; compare with Z.
- **g ≥ 2.** If C(K) is finite, F_K(C) lists it; compare with Z. In case (b) C(K) can be infinite only if C is constant (Manin–Grauert), detectable from the equations [constancy of the moduli point is decidable], and then C(K) ⊇ C₀(ℂ) is infinite so the answer is yes.

The reduction asks R_K or F_K about finitely many curves computed from the input. ∎

### 1.4 Uniformity and case (c)

The algorithms in 1.1–1.3 take the number field K as part of the input, so the equivalence is uniform over all number fields. For K = F_q(t) the genus ≥ 2 step is omitted: isotrivial curves over F_q(t) can have infinitely many K-points (compose with powers of the q-Frobenius of the constant model), so F_K is not defined on them. Restricted to genus ≤ 1 the proof above gives CL_K^{≤1} ≡_T R_K. ∎

## 2. Theorem B (K = ℂ(t))

### 2.1 F_{ℂ(t)} is computable

Let C/ℂ(t) be smooth projective of genus g ≥ 2, defined over ℚ̄(t).

*Non-isotrivial.* Let f: X → P¹ be the relatively minimal model, s the number of singular fibres. For P ∈ C(K) with section E_P, Tan's Theorem A (alg-geom/9502011) gives K_{X/P¹}·E_P < (2g − 1)(d(P) + 3s) − K²_{X/P¹} with d(P) = −2 for a K-rational point: an explicit bound. Since K_{X/P¹} is nef and E_P·F = 1, adding a bounded multiple of the fibre class and fibre components gives an ample H with H·E_P bounded explicitly, i.e. P is a section of bounded degree. The bounded-degree sections form a ℚ̄-variety which is finite (C(K) is finite by Manin–Grauert); compute it by elimination. [Isotriviality check: Tan's theorem assumes f non-trivial; isotriviality is decidable from the moduli map.]

*Isotrivial, non-constant.* C becomes constant, C ⊗ L ≅ C₀ ⊗ L, over a computable finite Galois extension L = ℂ(B')/K with group G. K-points of C are G-equivariant (for the twisted action) morphisms B' → C₀. Constant ones correspond to fixed points of a finite group acting on C₀(ℂ): finite, computable. Non-constant ones have degree ≤ (g(B') − 1)/(g₀ − 1) by Riemann–Hurwitz (de Franchis), so bounded height; finite and computable as before.

*Constant.* C(K) = C₀(ℂ) is infinite; this case is excluded from F_K by definition and handled in 1.3.

### 2.2 R_{ℂ(t)} ≡_T ρ

For E/ℂ(t) non-constant with Weierstrass model over ℚ̄[t], the Kodaira–Néron model X_E → P¹ is a Jacobian elliptic surface over ℚ̄ with at least one singular fibre (a non-constant E over P¹ has bad reduction somewhere). Shioda–Tate: ρ(X_E) = 2 + R(E) + Σ_v (m_v − 1), with the m_v computable by Tate's algorithm. So R and ρ are computable from one another. Every Jacobian elliptic surface over P¹_ℚ̄ with a singular fibre arises this way from its generic fibre. Combined with Theorem A and 2.1: CL_{ℂ(t)} ≡_T R ≡_T ρ. ∎

## 3. Theorem C

### 3.1 R_K is left-c.e. in all cases

"R(E) ≥ m" holds iff there exist m points with nonzero regulator: Σ⁰₁ (E4).

### 3.2 ℂ(t): the geometric Sha is infinite

For X = X_E Jacobian over P¹ with a singular fibre, X is simply connected [recalled: Kodaira, for elliptic surfaces over P¹ with a section and a singular fibre], so H³(X,ℤ)_tors = 0 and Grothendieck gives Sha(E/ℂ(t)) ≅ Br(X) ≅ (ℚ/ℤ)^{b₂ − ρ}. With χ = χ(𝒪_X) ≥ 1: b₂ = 12χ − 2, h^{1,1} = 10χ, p_g = χ − 1, and ρ ≤ h^{1,1} gives b₂ − ρ ≥ 2p_g. So Sha is infinite whenever χ ≥ 2.

- χ = 1 (rational elliptic surfaces): p_g = 0, so H² = H^{1,1}, ρ = b₂ = 10 (Lefschetz (1,1)), Sha = Br = 0. Hence every genus-one curve over ℂ(t) whose Jacobian surface is rational satisfies the Hasse principle (locally soluble at the finitely many bad places ⇒ K-point), and R = 8 − Σ_v (m_v − 1) is computable.
- χ = 2 (K3): ρ is computable unconditionally by Poonen–Testa–van Luijk (1210.3720, unconditional computation of NS for K3 surfaces over finitely generated fields of characteristic ≠ 2, resting on Madapusi Pera's proof of the Tate conjecture for K3). Hence R is computable and the genus-one layer is decided on these inputs by 1.3, although Sha ≅ (ℚ/ℤ)^{22 − ρ} with 22 − ρ ≥ 2.

This proves C(1), and with it the refutation of "decidable ⟺ Sha finite". ∎

### 3.3 ℂ(t), general χ

Let X_E be defined over a number field k (the field generated by the coefficients). Poonen–Testa–van Luijk give an algorithm that, on input X over a finitely generated field, outputs ρ(X_{k̄}) and terminates if and only if T¹(X/k, ℓ) holds (their theorem on the rank of NS, via computable étale cohomology in characteristic 0). Running it on X_E and converting by Shioda–Tate gives one uniform procedure computing R(E), hence (by 1.3) deciding the genus-one layer, on every input whose Jacobian surface satisfies T¹. The equivalence of T¹(X/k,ℓ) with finiteness of Br(X_{k̄})^{G_k}(ℓ) for k finitely generated is standard [recalled: Tate; see Colliot-Thélène–Skorobogatov, The Brauer–Grothendieck group, chapter on the Tate conjecture]. ∎

### 3.4 F_q(t)

L(E/F_q(t), s) is a polynomial in q^{−s} of degree deg 𝔫 − 4 (Grothendieck, Raynaud) computable from the reduction types, so u(E) = ord_{s=1} L(E,s) is computable. Tate: R(E) ≤ u(E), with equality iff Sha(E)[ℓ^∞] is finite for one (equivalently every) ℓ, iff Sha(E) is finite, iff T¹ holds for the elliptic surface X_E over F_q (Tate; Milne 1975 for ℓ ≠ p; Kato–Trihan 2003 for the p-part) [recalled]. Algorithm: compute u, search for u independent points; on success R = u. It halts exactly on the T¹ locus. Known instances: rational and K3 elliptic surfaces (Tate conjecture for K3 over finite fields: Nygaard–Ogus, Maulik, Charles, Madapusi Pera, Kim–Madapusi Pera) [recalled], and Ulmer's curves y² + xy = x³ − t^d over F_p(t), d | p^f + 1, for which Ulmer proves BSD (Annals 155, 2002). Combine with 1.3 (genus ≤ 1). ∎

### 3.5 Number fields

This is `afb184d` Theorem 3(i), with the proof unchanged for an arbitrary number field: p^n-descents give computable upper bounds u_n(E) for rank plus the corank of Sha[p^∞]; if Sha(E)[p^∞] is finite these reach R(E), which is left-c.e., so the two searches meet. Sha(E) ≅ Br(𝒳) for the regular proper model 𝒳 → Spec O_K (Grothendieck, up to finite local corrections) [recalled]. ∎

## 4. Consequences

**4.1** If for every E over a number field K some Sha(E)[p^∞] is finite and effective Mordell holds over K, then CL_K is decidable (Theorems A, C(4)). For K = ℚ or totally real K, H10(K) is undecidable (Bhargava–Burungale), so under these two hypotheses every undecidable instance family lives on varieties of dimension ≥ 2. Contrapositive: an undecidable curve layer over a number field refutes one of the two hypotheses.

**4.2** Over F_q(t): if T¹ holds for all elliptic surfaces over F_q, then CL^{≤1}_{F_q(t)} is decidable, while H10(F_q(t)) is undecidable (Pheidas 1991 for odd q, Videla 1994 for characteristic 2).

**4.3** Over ℂ(t): decidability of H10(ℂ(t)) restricted to curves is equivalent to computability of ρ on Jacobian elliptic surfaces over P¹_ℚ̄; it holds for χ ≤ 2 and, uniformly, on the T¹ locus.

## 5. Conjectures and questions

**Conjecture M (surfaces).** For K ∈ 𝒦 the point-existence problem for surfaces over K is Turing-equivalent to a finite list of moving invariants: NS and Brauer data of the surface, ranks and Faltings sets along curve fibrations over K-points of the base, and special cores (Lang–Vojta). Over ℚ it is undecidable (Bhargava–Burungale), so Conjecture M predicts that a family invariant (for example t ↦ R(E_t) over t ∈ P¹(ℚ) for an elliptic surface over ℚ) is non-computable, unlike every single-curve invariant above. Evidence: the special-core law (ours, SpecialCoreLawForDiophantineDecision `46e6077`) has this shape under effective Lang–Vojta.

**Question 1.** Are R_K and F_K Turing-independent for number fields (assuming neither is computable)?

**Question 2.** Is ρ computable on Jacobian elliptic surfaces over P¹_ℚ̄ with χ = 3 without T¹?

**Question 3.** For isotrivial curves of genus ≥ 2 over F_q(t), is point existence decidable? The invariant is a finite union of Frobenius orbits, not a finite set.

## 6. What is new

The ingredients (descent, saturation, Shioda–Tate, Tan, PTvL, Tate–Milne) are classical. New here: the two-invariant Turing decomposition CL_K ≡_T R_K ⊕ F_K uniformly over number fields and over ℂ(t); the identification CL_{ℂ(t)} ≡_T ρ with its unconditional K3 and rational cases; the observation that the hypothesis needed is Brauer finiteness on the arithmetic base below K, with the K3 case over ℂ(t) showing that finiteness of Sha over K itself is not necessary. We found no statement of these equivalences in the literature (searches of the surveys of Poonen and Koenigsmann 1309.0441 and of papers on H10 over ℂ(t), including Garcia-Fritz–Pasten–Pheidas 2210.10556 and Kollár 0708.3451).
