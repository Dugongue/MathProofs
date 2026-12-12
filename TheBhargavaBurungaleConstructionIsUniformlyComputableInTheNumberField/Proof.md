# The Bhargava–Burungale construction is uniformly computable in the number field

Status: written proof, not independently audited. Type: EFFECTIVITY THEOREM plus an EQUIVALENCE. Every step of the construction in arXiv 2612.08971 (§3, §4, §5, Appendix A) is shown to be computable from the number field, with one exception: the Pheidas predicate of [BB26-Th, Thm. A]. That manuscript is not public, so we could not read how its predicate depends on the field. Theorem 2 shows this is the only obstruction: computable definitions of ℤ across number fields exist if and only if computable Pheidas predicates do.

## 0. Conventions and inputs

A number field K is given by the minimal polynomial of a primitive element. All finite objects attached to K below (integral basis, discriminant, class group, unit group, ray class fields, S-units, Selmer groups of elliptic curves, Galois closures) are computable from this presentation by the standard algorithms of computational algebraic number theory. h is the absolute logarithmic Weil height, d = [K:ℚ].

Inputs:

- **[BB]** M. Bhargava and A. Burungale, arXiv 2612.08971: Theorem B, Lemma 3.2, §3.1–§3.4, Propositions 3.1, 3.13, 4.1, 4.2, Lemma 5.1, Corollary 1.4, Lemmas A.1–A.3 and the proof of Lemma 3.10. We read all of these at source.
- **[AL5]** Alpöge et al. (Dec 2026, confirmed), statements 5–6: abc over number fields in Vojta's form, h(x) ≤ (1 + ε)(lrad(x) + log|D_F|/[F:ℚ]) + C(d, n), with ε = 1/(n + 1) and C(d, n) an explicit tower.
- **(★)** ℤ is Diophantine in every number field (Bhargava–Burungale 2612.08971 with [AL5]).

**Definition 0.1 (Pheidas predicate).** Let F be a number field and V a finite set of finite places of F. A *Pheidas predicate over F with exceptional set V* is an existential formula ψ(c) with coefficients in F such that

- (Ph1) ℤ ⊆ ψ(F), and
- (Ph2) no element of ψ(F) has negative odd valuation at a finite place of F outside V.

[BB26-Th, Thm. A], as cited in [BB] Lemma A.3, gives such a predicate with V = ∅ for every number field F. A Diophantine definition of ℤ in F is itself a Pheidas predicate with V = ∅, since integers have no negative valuations.

For K put M_K = K(ζ₃, √ℓ_K), where ℓ_K is the least prime ℓ > 3 unramified in K(ζ₃). This is the auxiliary field of [BB] §3.1. It is computable from K, and [M_K : K] ≤ 4.

## 1. The construction is effective

**Theorem 1 (effective Theorem B).** There is a partial computable function 𝒟 with the following property. Let K be a number field, and let (ψ, V) be a Pheidas predicate over M_K with exceptional set V. Then 𝒟(K, ψ, V) is defined and is an existential formula with integer coefficients and no parameters that defines ℤ in K.

*Proof.* We follow [BB] in the abc case (proof of Corollary 1.4): marks Θ = {0, 1, 2, 3, 4, 5}, H = K, no prescribed poles at first. We check each choice and each "sufficiently large" in turn. Only soundness thresholds need explicit constants. Witness-existence statements (Chebotarev, the constellation theorem, weak approximation, Lemma 3.9) are used only for completeness, so nothing has to be found for them.

**E1. The height hypothesis with a computable constant.** [BB] Lemma 5.1 derives h(T) ≪ 1 + log D_Θ(T) from abc over K. Its proof applies abc to f(T), where f is a Belyi map defined over ℚ sending Θ ∪ {∞} into {0, 1, ∞}. It then uses Elkies' truncated-counting argument and the comparison 2N^{(1)}(T) ≤ m h(T) + d⁻¹ log D_Θ(T) + O(1). Every constant here is effective once the abc constant is:

- f is fixed and explicit, so h(f(T)) = deg(f)·h(T) + O_f(1) holds with an effective O_f(1) (Nullstellensatz height bounds);
- the exceptional set of bad places of f is fixed;
- the abc constant over K is (1 + ε)·log|D_K|/d + C(d, n) by [AL5], computable from K.

Hence there is a computable A(K) with h(T) ≤ A(K)(1 + log D_Θ(T)) for all T ∈ K∖Θ. With κ = 1/(4d) this gives h(T) ≤ C(K)·D_Θ(T)^κ, where C(K) = A(K)·sup_{t ≥ 1}(1 + log t)/t^κ is computable. Since |Θ| = 6 is even and κ ≤ 1/(4d), Lemma 3.2 is not needed.

**E2. The field M and the rank-one module.** ℓ_K is found by search. Lemma 3.3 asserts that some a ∈ O_M has three properties: E_a: y² = x³ + a² has E_a(M)/tors free of rank one over 𝒪 = ℤ[ζ₃], w_*(a) ≡ 1 (mod 3) and w_*(σ(a)) ≡ 0 (mod 3). Here p_* is a prime split completely in the Galois closure of L = HM·(narrow Hilbert class field of K), and w_* | p_*. L, p_* and w_* are computable, since narrow class fields are computable. We find a by search. The valuation conditions are decidable. Free 𝒪-rank one has a finite certificate, the one used in the proof of Lemma 3.3 (§A.1):

- dim_{𝔽₃} Sel_λ(E_a/M) = 2, which is computable from the class group and S-units of M;
- E_a[λ](M) has order 3, which is computable;
- a point Q ∈ E_a(M) whose Kummer class is independent of that of (0, a), found by enumerating points.

Then dim E_a(M)/λE_a(M) = 2, and the torsion contributes one dimension, so the free 𝒪-rank is one. Lemma 3.3 guarantees that the search halts.

**E3. The generator P₀.** The torsion exponent e_tors is computable, and Γ = e_tors·E_a(M) is the image of a fixed multiplication map. Since E_a(M)/tors ≅ 𝒪, the canonical height takes the values N(β)·ĥ(P₁) on non-torsion points [β]P₁ + T. So the non-torsion points of least canonical height are exactly [u]P₁ + T with u ∈ 𝒪^×. They have naive height at most ĥ(Q) + c_E, where c_E is an explicit bound for |h − ĥ| (Silverman's explicit height-difference bounds over number fields). Enumerate the points of naive height at most that bound. Compute ĥ to enough precision to separate N(β) = 1 from N(β) ≥ 3. Take such a minimal point R and put P₀ = [e_tors]R. It generates Γ.

**E4. Exceptional sets and pole conditions.** The finite set S of rational primes in [BB] §3.3 is computable. It contains the primes below S₀, those ramified in M, those dividing N_{M/ℚ}(6aσ(a)), and those below S_c of Lemma 3.10. We enlarge S_c by the places below V. The prescribed poles above S are expressed through the valuation rings of fixed places, which are Diophantine by Rumely's explicit construction [Rum80, §3]. That construction is computable from the place. With H = K, the splitting row f(y) is dropped (f(Y) = Y). Under abc no positivity is needed, since the height bound holds for all T ∈ K∖Θ.

**E5. The odd-valuation test (Lemmas A.3 and 3.10).** Given (ψ, V), Lemma A.3's set D ⊂ M is explicit:

- u = a(y) for an integral basis ω of M;
- all coefficients of the norm polynomial G(y, T) = N_{M/ℚ}(1 + a(y)a(T)) satisfy ψ;
- u lies in the valuation rings at the ramified places and at V.

Its proof goes through verbatim with "outside V". In Lemma 3.10, the class-group representatives J_a and the integer c are computable, and we enlarge S_c by V. The array of Definition 3.11 has |Θ| = 6 row blocks with their Gal(M/K)-conjugates, and both Gal(M/K) and its action on K-coordinates are computable. So the relation C(P₁, P₂; T) of Definition 3.11, and each T_t of Definition 3.12, is an explicit existential formula over K. Soundness of Lemma 3.10 uses only (Ph2) outside the enlarged S_c. Completeness uses (Ph1).

**E6. The squaring threshold k (Proposition 4.1).** Soundness needs 2k²h(P₀) to exceed the constant in "max h(b_i) ≤ A₁|Δ|" plus the error terms in h(ρ([k]P)) = 2k²X²h(P₀) + O_E(1). We can take A₁ = 2C(K) + log 2, from E1 and the proof of Proposition 3.1(2). The basis-expansion constant and the error term are explicit: the latter comes from Silverman's bounds for E_a/M. A positive lower bound for h(P₀) = ĥ(P₀) is computable by approximation. So a valid k is computable. The relation Q = [k]P is written with division polynomials, as a single equation in the coordinates.

**E7. Integer recovery (Proposition 4.2).** Choose a place w | p of M away from 6a, and put W = [#E(k_w)]P₀. Both are computable. Let (0_E, [m]P₀, b) ∈ T. Then Δ = m², and the contact primes of s and s + b lie over divisors of N(Δ) = m⁴. So D_Θ ≤ m^{4d}, and E1 gives h(b) ≤ h(s) + h(s + b) + log 2 ≤ 2A(K)(1 + 4d·log m) + log 2. The product-formula inequality m log Nw ≤ [M:ℚ](h(b) + log(1 + m) + log 2) therefore fails for all m ≥ m₀, with m₀ computable. The relation e = p^m is a fixed DPRM polynomial, with p as an argument. Denef's definition of ℤ in 𝒪 [Den75] is fixed. The four-square conditions are fixed. The valuation ring at w is Rumely's, as in E4.

**E8. Coefficients.** The formula so produced has coefficients in K: the coordinates of a, P₀, W, the basis of M/K, and the Rumely parameters. Write each coefficient as a ℚ-polynomial in the primitive element t of K and add the conjunct μ(t) = 0, where μ is the minimal polynomial. The roots of μ in K are Aut(K)-conjugates of t, and ℤ is Aut(K)-invariant. So the resulting parameter-free formula still defines ℤ (this is the device of PrenexFragmentsOfEveryNumberFieldRealiseTheArithmeticalHierarchy). Clearing denominators gives integer coefficients.

Correctness is [BB] Theorem B, Propositions 3.1, 3.13, 4.1, 4.2 and Corollary 1.4, applied with the data computed above. ∎

## 2. The only obstruction is the predicate

**Theorem 2.** The following are equivalent.

1. There is a computable map K ↦ φ_K such that φ_K defines ℤ in K, for every number field K.
2. There is a computable map F ↦ (ψ_F, V_F) such that ψ_F is a Pheidas predicate over F with exceptional set V_F, for every number field F.

Moreover (2) holds, with V_F computable, if there is one existential formula ψ* with integer coefficients that satisfies (Ph1) over ℚ and (Ph2) outside a computable V_F over every number field F.

*Proof.* (1) ⇒ (2): take ψ_F = φ_F and V_F = ∅. (2) ⇒ (1): K ↦ 𝒟(K, ψ_{M_K}, V_{M_K}) is computable, by Theorem 1. For the last sentence, (Ph1) over F follows from (Ph1) over ℚ, because an existential formula true at c with witnesses in ℚ stays true in F ⊇ ℚ. ∎

**Lemma 2.1 (field-general soundness of the published Pheidas equation).** Let F be any field with a discrete valuation v, and c ∈ F with v(c) negative and odd. Then (1 − c)(s⁴ − c²)(t⁴ − c²) is not a square in F for any s, t ∈ F.

*Proof.* v(1 − c) = v(c) is odd. The valuations 4v(s) ≡ 0 and 2v(c) ≡ 2 (mod 4) differ, so v(s⁴ − c²) = min(4v(s), 2v(c)) is even. The same holds for t. The product has odd valuation. ∎

So the equation of Lemma 2.2 of arXiv 2611.16130 satisfies (Ph2) over every number field with V = ∅. Its published converse covers only c with square denominator, 0 < c < 1, v₂(c) ≥ 3 and sqf(c) ≡ 7 (mod 8), not all of ℤ. The repository package PheidasPredicatesFromTheRestrictedSquareDenominatorCriterion records the same gap (its open question 1). Whether the predicate of [BB26-Th, Thm. A] is a single integer formula of this kind is exactly what we could not check.

## 3. Consequences

Assume (2) of Theorem 2. Unconditionally, each statement below holds relative to any procedure computing Pheidas predicates.

**Corollary 3.1 (uniform reduction).** There is a computable map (K, P) ↦ Q_{K,P} such that P ∈ ℤ[u] has an integer zero iff Q_{K,P} has a zero in K. *Proof.* Replace every variable by a variable satisfying φ_K. ∎

This is the correct form of uniformity. By NoUniformDiophantineDefinitionOfIntegersAcrossCMOrTotallyRealFields (Theorem 2.4), no fixed reduction works on a cofinal family of totally real or CM fields. By UniformDiophantineIntegersAcrossNumberFields (Theorem 2.1), no single formula works along a family cofinal in a large algebraic field. A computable family of definitions is therefore the most that can exist, and Theorem 1 produces one.

**Corollary 3.2 (choice versus recognition).** A definition of ℤ in K can be computed from K, yet the set of definitions of ℤ in K stays Π⁰₂-complete (UniformDiophantineIntegersAcrossNumberFields, Theorem 3.1). So finding a definition is easier than recognising one. This improves the choice bound ∅″ of that package to computable.

**Corollary 3.3 (subrings).** The subring-uniform polynomial F_K of HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField is computable from K. Its construction from a definition of ℤ in K is explicit: coordinate expansion, then the denominator Γ(s) = (s² − p)(s² − q)(s² − pq) with p, q found by search. So one computable reduction serves all pairs (K, R) with R a unital subring of K.

**Corollary 3.4 (Manin compiler).** The rational-target and field-form reductions of ManinConjectureHoldsOverEveryNumberField need the map M ↦ χ_M, a rational-witness definition of ℤ in the residue number field M. That map is computable, because χ_M is the coordinate expansion of φ_M. So those reductions are computable from the bilinear datum and from Y. This is open question 1 ("uniformity in the target") of that package.

**Corollary 3.5 (dependence on disc K).** There is a computable function B(d, X) bounding the size (number of variables, degree, and log of the largest coefficient) of φ_K for all K with [K:ℚ] = d and |D_K| ≤ X. *Proof.* These K form a finite set, computable by Hermite–Minkowski. Take the maximum of |φ_K| over it. ∎

**Remark 3.6.** Theorem 1 is unconditional. The height input [AL5] is explicit, and the elliptic, Selmer and height steps are all certifiable. Before this package, the only stated non-effective inputs of (★) were the abc constant and "the auxiliary data". Both are now effective, and the single remaining question is the uniformity of the predicate of [BB26-Th].

## 4. What is not claimed

- We do not claim computability of K ↦ φ_K outright. That needs Theorem 2(2), and [BB26-Th] is not public.
- No bound on the number of unknowns is claimed here. The companion package UnknownCountsForTheIntegersAcrossNumberFieldsReduceToOneIntegralityPredicate analyses it.
- No one formula for all K of a fixed degree d. Bounded shape fails at least at E6 (deg [k] grows with K) and E4 (the number of exceptional places grows with D_K).

## References

- M. Bhargava, A. Burungale, arXiv 2611.16130 (Lemma 2.2); arXiv 2612.08971 (Theorem B, §3–§5, Appendix A); [BB26-Th] Hilbert's tenth problem, Pheidas predicates and congruent number elliptic curves, manuscript (as cited there).
- L. Alpöge et al. (Dec 2026, confirmed), statements 5–6.
- J. Denef, Hilbert's tenth problem for quadratic rings (1975). R. Rumely, Undecidability and definability for the theory of global fields (1980). J. H. Silverman, The difference between the Weil height and the canonical height on elliptic curves (1990). E. F. Schaefer, M. Stoll (Selmer group computation). N. Elkies, ABC implies Mordell (1991). G. V. Belyi. H. Cohen, Advanced Topics in Computational Number Theory (class fields, S-units).
- Repository: UniformDiophantineIntegersAcrossNumberFields; NoUniformDiophantineDefinitionOfIntegersAcrossCMOrTotallyRealFields; HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField; ManinConjectureHoldsOverEveryNumberField; PrenexFragmentsOfEveryNumberFieldRealiseTheArithmeticalHierarchy; PheidasPredicatesFromTheRestrictedSquareDenominatorCriterion.
