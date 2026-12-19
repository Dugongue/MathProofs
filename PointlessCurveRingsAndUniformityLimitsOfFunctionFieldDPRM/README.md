# Pointless curve rings, parameter-free dichotomies, and the limits of uniformity for function-field DPRM

**Status: Informal, for review.** Written proofs, not independently audited, no formal verification. This is a crossover with D. Goel, *Hilbert's Tenth Problem is Undecidable for Every Function Field of Positive Characteristic* (hexagon:2612.04094v1, Zenodo doi:10.5281/zenodo.25387919), on the side of logic and computability. Goel's Theorems A, A′, C, D and Corollary B are used as cited results and are credited to him throughout.

## Summary

Goel proves that for each prime p and genus bound g there is one parameter-free existential formula φ_{p,g}(x,u) that defines F_p[u] in every function field of a curve of genus ≤ g over any field of characteristic p. He deduces that every infinite finitely generated field has an undecidable parameter-free existential theory (Corollary B), and that every global function field has the DPRM property, where parameter-free existential definability means c.e. plus stability under all field endomorphisms (Theorem C). We push these results into rings, into the arithmetical and analytical hierarchies, and into questions of uniformity. (1) **Rings.** Let A be a one-dimensional finitely generated domain of characteristic p that contains the constant field F_q of its fraction field. Then parameter-free H10 over A is *decidable if A has a maximal ideal with residue field F_q, and Σ⁰₁-complete otherwise*. The new ingredient is a parameter-free positive-existential definition of A ∖ {0} on pointless curves. It is built from Hensel lifting, the Chinese remainder theorem, the Weil bound and a de Franchis-type genus argument. This settles the case left open for coordinate rings of pointless affine curves. In particular parameter-free H10 over F_p[x, 1/(x^p − x)] is undecidable, and so is H10 over its perfect closure with the constant x. (2) **Fields.** In characteristic p, parameter-free existential undecidability happens *exactly* when the algebraic part k₀ of the field is finite, for all fields that are finitely generated over k₀. If k₀ is infinite, Th∃(L) = Th∃(k₀), which is decidable relative to the Steinitz number of k₀. (3) **Uniformity has two sharp limits.** No computable reduction from an undecidable set to parameter-free existential sentences works uniformly across all constant fields F_{p^n}, because the limit field F̄_p(t) is existentially equivalent to F̄_p. So the q in Goel's "u^q ≠ u" cannot be removed, and nonconstancy is not uniformly existentially definable. No single existential formula defines F_p[t] in all finite separable extensions of F_p(t), by stability of separably closed fields. So the dependence of φ_{p,g} on g cannot be removed, and the size of any definition tends to infinity along every tower exhausting F_p(t)^sep. (4) **Hierarchies.** For a global function field K, the Σ_n-definable sets with parameters are exactly the Σ⁰_n sets for every n. Without parameters they are the Aut(K)-invariant Σ⁰_n sets for n ≥ 2, against Goel's End(K)-stable c.e. sets at n = 1. The parameter-free Σ_n-theory is Σ⁰_n-complete, Th(K) ≡_T 0^(ω), and existence of infinite chains for an existential relation is Σ¹₁-complete. (5) **Interpretations.** Every global function field existentially interprets (ℕ, +, ×) without parameters. No field of characteristic p contains a parameter-free existentially definable copy of (ℕ, +, ×), because Frobenius forces infinite equivalence classes. Every number field does contain one, by Bhargava–Burungale.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | One-dimensional finitely generated domain A of char p, containing the constant field F_q of Frac A: H10 with coefficients in F_p over A is decidable if some maximal ideal has residue field F_q, and Σ⁰₁-complete (≡₁ Th∃(Frac A)) otherwise | PROVED MODULO Goel Cor. B |
| 1a | Lemma: for such A with no F_q-rational maximal ideal, A ∖ {0} is positive-existentially definable with coefficients in F_p | PROVED |
| 1b | Parameter-free H10 over R_p = F_p[x, 1/(x^p − x)] is undecidable. Hence so are the bilinear problem LIT(R_p, xy) and H10(R_p^perf; x) | PROVED MODULO Goel Cor. B and the cited equivalences |
| 1c | For a fixed pointless affine curve U over F_q, "does the affine F_p-variety V receive a nonconstant morphism from U?" is undecidable | PROVED MODULO Goel Cor. B |
| 2 | Any field L of char p with relative algebraic closure k₀ of F_p: if k₀ is infinite then Th∃(L) = Th∃(k₀) ≡_T Div(N(k₀)), which is decidable iff the Steinitz number N(k₀) is computable (always for F̄_p). If k₀ is finite and L is finitely generated of trdeg ≥ 1, Th∃(L) is Σ⁰₁-complete | PROVED MODULO Goel Cor. B, Fried–Jarden, Lang–Weil |
| 2a | Every subfield of the perfect closure of a finitely generated field L of char p, containing L, has the same parameter-free existential theory as L, so it is undecidable | PROVED MODULO Goel Cor. B |
| 2b | Every infinite finitely generated field has H10 that is 1-complete. This settles the field half of the conjecture "H10 of every infinite finitely generated ring or field is decidable or 1-complete", and Theorem 1 settles the ring half in dimension one, char p | PROVED MODULO Goel Cor. B, Jaswal–Ryan, Demeyer |
| 3 | No uniform reduction: if e ↦ σ_e is computable and F_{p^n}(C_n) ⊨ σ_e ⟺ e ∈ W holds for all n in a divisibility-cofinal set, then W is decidable | PROVED |
| 3a | No parameter-free existential formula defines the nonconstant elements in every F_{p^n}(t); the dependence on q of Goel's reduction is unavoidable | PROVED MODULO Goel Thm A |
| 4 | No existential formula φ(x,t), even with coefficients in Z[t], defines F_p[t] in every finite separable extension of F_p(t). The least size σ_t(L) of a definition is bounded on bounded genus (Goel) and → ∞ along every tower exhausting F_p(t)^sep | PROVED MODULO Wood (stability of separably closed fields) |
| 5 | Uniform universal formula: for each (p,g) one parameter-free existential Ψ_{p,g}(x,y,u) with L ⊨ Ψ(u^e,u^n,u) ⟺ n ∈ W_e for every curve function field L of genus ≤ g over every field of char p and every nonconstant u. Index-set complexities follow for one fixed field | PROVED MODULO Goel Thm A, Demeyer |
| 6 | Every global function field is programmable through a parameter-free existentially definable port and existentially interprets (ℕ,+,×) without parameters. But in no field of char p is there a parameter-free existentially definable X ⊆ F^m with definable ⊕, ⊗ making (X,⊕,⊗) ≅ (ℕ,+,×): every such interpretation has Frobenius-closed, infinite classes | PROVED (first part MODULO Goel Thm C) |
| 7 | Global function field K: Σ_n-definable with parameters = Σ⁰_n (all n ≥ 1). Parameter-free: End-stable c.e. (n = 1, Goel) and Aut(K)-invariant Σ⁰_n (n ≥ 2). The parameter-free Σ_n-theory is Σ⁰_n-complete, Th(K) ≡_T 0^(ω), and existence of infinite chains for an existential relation is Σ¹₁-complete | PROVED MODULO Goel Thm C |
| 8 | Every ring R with F_p(w) ⊆ R ⊆ L (w transcendental, L of genus ≤ g): φ_{p,g}(x,w) defines F_p[w] in R, and parameter-free Th∃(R) is undecidable. Parameter-free H10 of R = F_p[w] is decidable, so the hypothesis F_p(w) ⊆ R cannot simply be dropped | PROVED MODULO Goel Thm A |
| 9 | Height-bounded H10 over any function field of char p with a named u is NP-complete. Goel's reduction is linear-time on formulas, but the witnesses built in the proof have height at least exponential in deg P | PROVED / observation |

## Proofs

Notation. Existential formulas are in L_ring = {+, −, ·, 0, 1}, without parameters unless stated. In a field, x ≠ 0 is equivalent to ∃y (xy = 1), so existential and positive-primitive definability coincide. Th∃(F) is the set of parameter-free existential sentences true in F. For a field of characteristic p, coefficients in Z are the same as coefficients in F_p. C_{p,g} is the class of function fields of smooth projective geometrically integral curves of genus ≤ g over arbitrary fields of characteristic p.

Cited from Goel (hexagon:2612.04094):
- **(A)** For x, u ∈ L ∈ C_{p,g} with u transcendental over the constants, L ⊨ φ_{p,g}(x,u) ⟺ x ∈ F_p[u]. Witnesses for x ∈ F_p[u] lie in F_p(u).
- **(B)** Th∃(K) is undecidable for every infinite finitely generated field K. The reduction is from Th∃(F_p[T]; T) (Denef), which is Σ⁰₁-complete by Demeyer's theorem. So Th∃(K) is Σ⁰₁-complete.
- **(C)** For a global function field K: existentially definable with parameters ⟺ c.e.; parameter-free ⟺ c.e. and τ(X) ⊆ X for every field endomorphism τ.

### Theorem 1 (parameter-free H10 over curve rings)

Let A be a finitely generated domain of characteristic p and Krull dimension 1, let F_q be the algebraic closure of F_p in K = Frac A, and assume F_q ⊆ A (true if A is normal). Let C be the smooth projective curve over F_q with function field K, of genus g_C. Write H10_{F_p}(A) for the set of polynomial systems with coefficients in F_p that are solvable in A.

**(i) A has a maximal ideal m with A/m = F_q.** Then H10_{F_p}(A) = H10_{F_p}(F_q), which is decidable. A solution in A maps to one in A/m = F_q, and a solution in F_q is already a solution in A.

**(ii) No maximal ideal of A has residue field F_q.** Every residue field is then F_{q^f} with f ≥ 2.

*Lemma 1a (nonzero is definable).* Write q = p^r.
- For each prime ℓ, let h_ℓ ∈ F_p[z] be irreducible over F_p of degree d_ℓ = ℓ^{v_ℓ(r)+1}. Its roots generate F_{p^{d_ℓ}}. So h_ℓ has a root in F_{q^f} = F_{p^{rf}} iff d_ℓ | rf iff ℓ | f. Because d_ℓ ∤ r, it has no root in F_q, and hence none in K (algebraic elements of K lie in F_q).
- Let H be a smooth geometrically integral affine curve over F_p, of genus g(H) > g_C, with H(F_q) = ∅. Take any such curve of large genus, for instance an affine Fermat curve with p ∤ d. Then delete its finitely many F_q-points: this finite set is defined over F_p, and its complement is affine. Present H by F_p-polynomials G_1, …, G_k in variables y.
- H(A) = ∅. A morphism Spec A → H either has a closed point as image, whose residue field embeds in A and so lies in F_q, which is impossible since H(F_q) = ∅. Or it is dominant. In that case F_q(H) embeds in K over F_q, and after base change to F̄_p this gives a nonconstant map between smooth projective curves. Such a map factors as a power of Frobenius followed by a separable map, so Riemann–Hurwitz gives g(H) ≤ g_C, a contradiction.
- By the Weil bound there is f₀ such that H has smooth affine points over F_{q^f} for every f ≥ f₀.

Define
  NZ(s) :⟺ ∃ (z_ℓ)_{ℓ<f₀ prime}, y, w_1, …, w_k : (∏_{ℓ<f₀} h_ℓ(z_ℓ)) · G_i(y) = s · w_i (i = 1, …, k).

If s = 0, then A is a domain and the product of the h_ℓ(z_ℓ) is nonzero, so G_i(y) = 0 for all i, which means y ∈ H(A) = ∅. So NZ(0) is false.

If s ≠ 0, then sA = Q_1 ∩ … ∩ Q_m with pairwise comaximal primary ideals Q_j. Each A/Q_j is an Artinian local ring with residue field F_{q^{f_j}}, f_j ≥ 2.
- If f_j ≥ f₀, lift a smooth F_{q^{f_j}}-point of H to A/Q_j. H is smooth, so infinitesimal lifting applies.
- If f_j < f₀, pick a prime ℓ | f_j. Then ℓ < f₀, and h_ℓ has a simple root in F_{q^{f_j}}, which Hensel-lifts to A/Q_j.

By the Chinese remainder theorem choose z_ℓ, y ∈ A with these residues. At each Q_j some factor of every product lies in Q_j, so every product lies in sA and the w_i exist. Hence NZ defines A ∖ {0}, with coefficients in F_p. ∎

*Reduction.* Take an existential sentence over K with F_p-coefficients, in disjunctive normal form. Write every unknown as a/b with a, b ∈ A and b ≠ 0, and clear denominators.
- An equation P(a/b) = 0 becomes the homogenised equation b^{deg P} P(a/b) = 0.
- An inequation Q(a/b) ≠ 0 becomes NZ(b^{deg Q} Q(a/b)), and b ≠ 0 becomes NZ(b).
- A disjunction of systems becomes one system through products, since A is a domain.
- If single equations are wanted, a system becomes one equation through the binary form Y^{d}h_ℓ(X/Y). It has no nontrivial zero in K because h_ℓ has no root in K.

This is a computable many-one reduction Th∃(K) ≤_m H10_{F_p}(A). By (B), Th∃(K) is Σ⁰₁-complete, and H10_{F_p}(A) is c.e. ∎

*Corollary 1b.* R_p = F_p[x, 1/(x^p − x)] is the coordinate ring of A¹ with its p rational points removed. It is smooth, geometrically integral and has no F_p-point, so H10_{F_p}(R_p) is Σ⁰₁-complete. The repository package *LiteralRingCoefficientsParameterFree* (Theorems 2 and 4) proves LIT(R_p, xy) ≡_m H10_{F_p}(R_p) ≡_m H10(R_p^perf; x), so all three are undecidable. This answers that package's open question 1. It also answers the reading of Manin's Remark 7.10(1) (arXiv:2007.10632) with integer coefficients over this ring.

*Corollary 1c.* If U is a smooth affine pointless curve with A = O(U), then G ∈ H10_{F_p}(A) iff V_G(F_q) ≠ ∅ or there is a nonconstant morphism U → V_G. The first condition is decidable. So existence of nonconstant morphisms from U into a varying affine F_p-variety is undecidable. This settles the problem left open in the package *ParameterFreeHilbertTenthByBaseChangeAndRetraction* (row 3.1, open question 2).

### Theorem 2 (parameter-free dichotomy for fields of characteristic p)

Let L be any field of characteristic p and k₀ the algebraic closure of F_p in L.

*k₀ infinite.* Every infinite algebraic extension of a finite field is PAC (Fried–Jarden, *Field Arithmetic*, Ch. 11). L/k₀ is regular, because k₀ is perfect and algebraically closed in L. A PAC field is existentially closed in every regular extension (Fried–Jarden). Hence Th∃(L) = Th∃(k₀). Write N = N(k₀) for the Steinitz number.
- For each n, ∃z h_n(z) = 0 with h_n irreducible of degree n over F_p decides whether n | N. So Div(N) ≤ Th∃(k₀).
- Conversely, for an F_p-constructible set V, the set {n : V(F_{p^n}) ≠ ∅} is computable from V. It is a finite union of sets dℕ with a finite set removed, together with a finite set: recurse on the dimension, use Lang–Weil on the components and their fields of definition, and send the points of an F_p-irreducible but geometrically reducible component to the intersection of its conjugate components. Since N is infinite, d | N already gives arbitrarily large n | N with d | n. So Th∃(k₀) ≤_T Div(N).

This recovers, for every such L, the classification of H10 over algebraic extensions of F_p in the package *HilbertTenthDegreesOfComputableFields* (row 2.1). In particular Th∃(F̄_p(C)) and Th∃(F_p(t)^sep) are decidable.

*k₀ finite, L finitely generated, trdeg ≥ 1.* This is Goel's Corollary B. The set is Σ⁰₁-complete by (B).

*2a.* Let L ⊆ M ⊆ L^perf. A parameter-free existential sentence true in M has witnesses in L^{p^{−n}} for some n. Applying Frobenius n times gives witnesses in L, because the coefficients lie in F_p and Frobenius is injective, so inequations are preserved. So Th∃(M) = Th∃(L).

*2b.* Infinite finitely generated fields: in characteristic 0, Z is parameter-free Diophantine (Jaswal–Ryan, hexagon:2612.03500; for number fields Bhargava–Burungale, arXiv:2612.08971). In characteristic p, use (B). In both cases H10 is Σ⁰₁-complete, hence 1-complete, because H10 over a computable domain is a cylinder (*HilbertTenthDegreesOfComputableFields* 1.1). ∎

The answer is completely different with a parameter. By Goel's Theorem D, Th∃(L; u) is undecidable for every L finitely generated over any k₀ with trdeg ≥ 1, including L = F̄_p(C). So for F̄_p(C), the parameter t separates a decidable theory from an undecidable one, as Q^rc(t) does in characteristic 0.

### Theorem 3 (no reduction is uniform in the constant field)

Let S ⊆ ℕ_{≥1} be divisibility-cofinal, meaning that every m divides some n ∈ S. For n ∈ S let L_n be any field of characteristic p whose algebraic part is F_{p^n}. Suppose e ↦ σ_e is computable and that L_n ⊨ σ_e ⟺ e ∈ W for all n ∈ S and all e. We show that e ∈ W ⟺ F̄_p ⊨ σ_e.

- (⇒) Take e ∈ W and any n ∈ S. Then L_n ⊨ σ_e, so L_nF̄_p ⊨ σ_e. An algebraically closed field is existentially closed in every extension, so F̄_p ⊨ σ_e.
- (⇐) If F̄_p ⊨ σ_e, the witnesses lie in some F_{p^m}. Choose n ∈ S with m | n. Then L_n ⊨ σ_e, so e ∈ W.

ACF_p is decidable, so W is decidable. ∎

*3a.* Suppose N(u) were existential and defined the nonconstants in every F_{p^n}(t). Let W be undecidable, take a Diophantine definition of {T^e : e ∈ W} over F_p[T] (Demeyer), and relativise it through φ_{p,0}(·, u). This gives a uniform family σ_e := ∃u (N(u) ∧ …), which contradicts Theorem 3. Goel's reduction uses "u^q ≠ u", with q the size of the constant field. The theorem shows that some dependence on the constant field is necessary. It is the function-field counterpart of the absence of uniform definitions across totally real or CM fields (*NoUniformDiophantineDefinitionOfIntegersAcrossCMOrTotallyRealFields*, by Fried–Haran–Völklein). Here the mechanism is that F̄_p(t) ≡∃ F̄_p.

### Theorem 4 (the genus dependence is necessary)

Suppose φ(x,t), with coefficients in Z[t], defined F_p[t] in L for every finite separable extension L of F_p(t) inside K = F_p(t)^sep. Then φ defines F_p[t] in (K, t).
- If x ∈ F_p[t] and x ∈ L, then L ⊨ φ(x,t), so K ⊨ φ(x,t).
- If K ⊨ φ(x,t), the witnesses lie in some finite L′ ⊇ L, so x ∈ F_p[t].

Then δ(x,y) := φ(x,t) ∧ φ(y,t) ∧ ∃z (φ(z,t) ∧ xz = y) satisfies δ(t^i, t^j) ⟺ i ≤ j. That is the order property, so Th(K, t) is unstable. But the theory of separably closed fields of finite imperfection degree is stable (C. Wood, J. Symbolic Logic 44 (1979)), and naming a constant preserves stability. This is a contradiction. The same argument applies to any family of fields whose union is separably closed. Formulas of bounded size (unknowns, degree, t-degree of coefficients) are finitely many after reducing coefficients mod p. So a pigeonhole argument along a tower L_1 ⊂ L_2 ⊂ … with union K shows that σ_t(L_i) → ∞. By Goel, σ_t(L) is bounded in terms of p and g(L). ∎

### Theorem 5 (one formula, universal in every curve at once)

The relation {(T^e, T^n) : n ∈ W_e} ⊆ F_p[T]² is c.e. By Demeyer (Invent. Math. 170 (2007)) it is the projection of the zero set of a system E(x, y, ȳ, T) over Z[T]. Put

  Ψ_{p,g}(x,y,u) := φ_{p,g}(x,u) ∧ φ_{p,g}(y,u) ∧ ∃ȳ (⋀_i φ_{p,g}(y_i,u) ∧ E(x,y,ȳ,u) = 0).

For L ∈ C_{p,g} and u nonconstant, T ↦ u is an isomorphism F_p[T] ≅ F_p[u], so L ⊨ Ψ(x,y,u) ⟺ (x,y) = (u^e, u^n) with n ∈ W_e. ∎

So one fixed formula, with the integer marking e entering as u^e, behaves as a fixed universal object simultaneously in every field of C_{p,g}. As in Theorem B of *FixedObjectUniversalityForDecisionProblems*, for any one (L, u) the sets R_e = {n : L ⊨ Ψ(u^e, u^n, u)} are exactly the W_e. So "R_e = ∅" is Π⁰₁-complete, "finite" is Σ⁰₂-complete, "cofinite" and "decidable" are Σ⁰₃-complete, and Rice's theorem holds for the fixed field. This gives a universal pair (ν(p,g), δ(p,g)) of unknowns and degree, uniform over C_{p,g}, for c.e. subsets of F_p[u]^m.

On the lower side, one unknown is always decidable. By the curve-layer package *CurveLayerOverGlobalFunctionFields*, two unknowns are decidable over F_q(t) modulo the Tate conjecture for divisors on elliptic surfaces and an effectivity statement in characteristic p. So conditionally 3 ≤ ν_min ≤ ν(p,g).

### Theorem 6 (definable port, but no definable copy of ℕ)

*Port.* Let K be a global function field. Let D = {(x,u) : u nonconstant, x = u^n for some n} and π(u^n, u) = n, which is well defined because u is transcendental. D is c.e. and End-stable, since τ(u^n) = τ(u)^n. So by (C) it is existentially definable without parameters. Likewise the following relations are c.e. and End-stable, hence parameter-free existential:
- {(a,b) ∈ D² : π b ∈ W_{π a}};
- the equivalence π a = π b;
- the graphs of + and × on π-values.

So K is programmable through a parameter-free definable port, in the sense of *FixedObjectUniversalityThroughOneDefinablePortInterpretsArithmetic*. It pp-interprets (ℕ, +, ×) without parameters (Cor. 2 there), with the classes {(u^n, u)}.

*No definable copy.* Let F be any field of characteristic p. Suppose X ⊆ F^m and the graphs of ⊕, ⊗ are parameter-free existentially definable, with (X, ⊕, ⊗) ≅ (ℕ, +, ×). Frobenius Fr is a field endomorphism, so it maps X into X and preserves both graphs. Hence Fr|_X is an injective endomorphism of (ℕ, +, ×), which must be the identity: f(0) = 2f(0) gives f(0) = 0, f(1) = f(1)² and injectivity give f(1) = 1, and then f(n) = n. So X ⊆ Fix(Fr)^m = F_p^m, which is finite. This is a contradiction. In any parameter-free existential interpretation, Fr maps each class into itself, so a class containing a nonconstant tuple is infinite. This contrasts with every number field, where Z itself is parameter-free Diophantine (Bhargava–Burungale). ∎

### Theorem 7 (arithmetical and analytical levels)

Let K be a global function field with Goel's presentation, generated by t and a primitive element a with minimal polynomial m(T,Y).

*With parameters.* We show by induction that every Σ⁰_n subset of K^m is Σ_n-definable from t, a. The case n = 1 is (C). For the inductive step, Π⁰_n sets are complements. For Σ⁰_{n+1}, quantify over D_t = {t^k} (decidable, and existentially definable by (C)) in place of ℕ. Conversely, a Σ_n formula over a computable field defines a Σ⁰_n set.

*Without parameters, n ≥ 2.* Let N(y,u,b) say: u is nonconstant, m(u,b) = 0 and y ∉ F_p(u,b). It is decidable: compare [F_p(u,b,y) : F_p(u)] with [F_p(u,b) : F_p(u)]. It is End-stable, because τ(F_p(u,b)) = F_p(τu, τb) and τ is injective. By (C), N is parameter-free existential. Then Gen(u,b) := ¬∃y N(y,u,b) is Π_1. Under E(u,b) := (u^q ≠ u ∧ m(u,b) = 0), the map t ↦ u, a ↦ b is an embedding with image F_p(u,b), and Gen says that it is an automorphism. Let X be an Aut(K)-invariant Σ⁰_n set, defined from (t,a) by θ. Then

  X = {z : ∃u, b (E(u,b) ∧ Gen(u,b) ∧ θ(z,u,b))}.

This is Σ_n for n ≥ 2, and automorphisms preserve θ. Conversely, parameter-free formulas define Aut-invariant sets. The finite Aut-orbit of t is Σ_2-definable without parameters but not existentially definable, since Frobenius moves it out. So the change from End to Aut between n = 1 and n ≥ 2 is real.

*Theories.* For a Σ⁰_n-complete S ⊆ ℕ, k ∈ S ⟺ K ⊨ ∃u, b (E ∧ Gen ∧ θ_S(u^k, u, b)). So the parameter-free Σ_n-theory is Σ⁰_n-complete for n ≥ 2, and for n = 1 by (B). Hence Th(K) ≡_T 0^(ω). Here we use that "x ∉ F_p[u]" is itself parameter-free existential, being c.e. and End-stable, so ∀-quantifiers over F_p[u] cost no extra alternation.

*Σ¹₁.* Given a parameter-free existential ψ(c, x, y, u), consider the question whether there exist a nonconstant u and a sequence (x_i) with ψ(u^e, x_i, x_{i+1}, u) for all i, starting at a code of the root. This is Σ¹₁. It is Σ¹₁-complete through Theorem 5 applied to the c.e. edge relations of computable trees, by Kleene's theorem that existence of an infinite path through a computable tree is Σ¹₁-complete. No first-order question about K reaches Σ¹₁, because Th(K) is arithmetical. ∎

### Theorem 8 (subrings containing a rational subfield)

Let F_p(w) ⊆ R ⊆ L ∈ C_{p,g}. Soundness of φ_{p,g}(x,w) passes down from L, and the witnesses for x ∈ F_p[w] lie in F_p(w) ⊆ R. So φ_{p,g}(·,w) defines F_p[w] in R. For the parameter-free statement, relativise as in Goel's Corollary B with ∃u (u^q ≠ u ∧ …), assuming the constant field of L is F_q:
- true instances are witnessed with u = w;
- false instances stay false, because any nonconstant u ∈ R works in L.

Hence Th∃(R) is undecidable. For R = F_p[w], parameter-free H10 equals H10(F_p), which is decidable. So a one-formula-for-every-subring statement, which holds over number fields (Bhargava–Burungale, Cor. 1.1), fails without parameters in characteristic p, and the rational subfield is what makes the transfer work. ∎

### Item 9 (bounded versions)

Height-bounded H10 asks: given f ∈ F_q[u][X̄] and H in unary, is there a zero with all coordinates of height ≤ H? It is in NP, by guessing coefficients. It is NP-hard, because X(X − 1) = 0 forces constants and 3-SAT embeds. Goel's reduction is a fixed-formula substitution, so it is linear in the size of the formula. But in the proof, x = P(u) is witnessed through W = (1 + ϖ)^N with N ≥ p^{e_i} and through Frobenius iterates b^{B^n}. So the heights of the witnesses are at least exponential in deg P, and the reduction does not preserve height bounds polynomially. Whether every existential definition of F_p[u] needs super-polynomial witness heights is open (question 4).

## Remarks on the source

We checked the logical parts of Goel's Corollary B, Theorem 6.4 and Corollary 6.6(2) and found no gap:
- "u^q ≠ u ⟺ u transcendental" holds because the constant field of a finitely generated field is finite.
- The embedding t ↦ u, a ↦ b in Theorem 6.4(2) uses irreducibility of m(u, Y) over F_p(u), which follows from T ↦ u being an isomorphism.
- The single-equation trick in 6.6(2) is correct with m > |v(u)|.

Theorem C, the curve case of Theorem A and the undecidability statements are not formalised in the source (its footnote 2). Our results inherit that status.

## Open questions

1. Theorem 1 in dimension ≥ 2: for a pointless finitely generated domain A of char p and dimension ≥ 2, is A ∖ {0} positive-existentially definable with F_p-coefficients? Equivalently (given Goel), is H10_{F_p}(A) undecidable? The Chinese-remainder argument needs A/sA finite.
2. Parameter-free H10 for finitely generated domains of char p that do not contain the constant field of their fraction field.
3. Fields of finite trdeg with finite algebraic part that are not finitely generated: towers with constant field F_q and unbounded genus, for example Z_ℓ-towers. Theorem 4 shows that no single formula works along a separably closing tower. Does Th∃ stay undecidable?
4. Lower bounds for the witness heights of any existential definition of F_p[u] in F_q(u).
5. Exact growth of σ_t(L) in terms of g(L), and whether the number of unknowns alone (rather than the size) must be unbounded.
6. Subrings: is H10(R; Z[w]) undecidable for every infinite subring R of a global function field, as Bhargava–Burungale prove for subrings of number fields?

## Credits

D. Goel, hexagon:2612.04094 (Theorems A, A′, C, D, Corollary B). A. Fehm, arXiv:2612.11560, and the companion pole-predicate repository. N. Daans, arXiv:2509.02290. J. Demeyer, Invent. Math. 170 (2007). J. Denef (1979). H. Pasten and X. Vidaux, arXiv:2611.31218. M. Jaswal and J. Ryan, hexagon:2612.01489 and hexagon:2612.03500. M. Bhargava and A. Burungale, arXiv:2611.16130 and arXiv:2612.08971. K. Eisenträger and A. Shlapentokh. M. Fried and M. Jarden, *Field Arithmetic* (PAC fields). M. Fried, D. Haran and H. Völklein. S. Lang and A. Weil. A. Weil (bound for curves). C. Wood, stability of separably closed fields (J. Symbolic Logic 44, 1979). S. C. Kleene. F. Manin, arXiv:2007.10632 (Remark 7.10). M. Davis, H. Putnam, J. Robinson, Y. Matiyasevich. Related packages in this repository: LiteralRingCoefficientsParameterFree, ParameterFreeHilbertTenthByBaseChangeAndRetraction, HilbertTenthDegreesOfComputableFields, FixedObjectUniversalityForDecisionProblems, FixedObjectUniversalityThroughOneDefinablePortInterpretsArithmetic, NoUniformDiophantineDefinitionOfIntegersAcrossCMOrTotallyRealFields, CurveLayerOverGlobalFunctionFields, HilbertTenthOverFieldsLaws, HilbertTenthResidueCores, GlobalFunctionFieldDPRMAndBilinearFeasibility.
