# Beyond finitely generated fields: bounded-genus towers, perfect closures, and henselian limits of Goel's definability

**Status: Informal, for review.** Crossover with D. Goel, *Hilbert's tenth problem is undecidable for every function field of positive characteristic*, hexagon:2612.04094v1 (Zenodo doi:10.5281/zenodo.25387919). Goel's theorems are used as cited results and credited throughout. Nothing here is formalized.

## Summary

Goel gives, for each prime p and genus bound g, one parameter-free existential formula φ_{p,g}(x,u) that defines 𝔽_p[u] in every function field of a curve of genus ≤ g over any field of characteristic p (Theorem A), and extends this to finitely generated fields (Theorems A′, D). We first check the curve case and record what it depends on. We found no gap. One input, Fehm's existence half of the pole predicates, is a repository and not a refereed paper. Then we push the method past finitely generated fields, where Goel's theorems stop. (1) **Bounded-genus directed unions.** φ_{p,g} keeps working in every directed union of fields in which it works. Consequences: the perfect closure K^perf of *every* global function field (genus ≥ 1 was open) has undecidable parameter-free existential theory, and φ_{p,g(K)} defines 𝔽_p[u] in it for every nonconstant u. One formula, φ_{p,0}, works in every purely transcendental extension k₀(T) of every field of characteristic p, of any transcendence degree, including infinite. It also works in the function field of every unirational variety, for example supersingular K3 surfaces and Zariski surfaces. (2) **DPRM for perfect closures.** For every global function field K, the existentially definable subsets of K^perf are exactly the c.e. sets (with parameters), and exactly the c.e. sets stable under all field endomorphisms (without parameters). (3) **Henselian obstruction.** In a henselian, nontrivially valued field of characteristic p (for example 𝔽_q((t)), 𝔽_p(t)^h, or k((t)) for any k), no set 𝔽_p[u] with u transcendental is existentially definable, even with parameters. So Goel's route cannot reach 𝔽_q((t)). Applied to the henselization 𝔽_p(t)^h, which is a union of global function fields of unbounded genus, this shows that **the genus dependence in Goel's Theorem A is necessary**: no single existential formula defines 𝔽_p[u] in all global function fields. The same argument in characteristic 0 shows that no single existential formula defines ℤ in all number fields. (4) **Large and PAC fields.** In a perfect large field, 𝔽_p[u] is never existentially definable. For a PAC field K of characteristic p, the parameter-free existential theory is Turing-equivalent to the Steinitz set of its algebraic part, so it is **decidable when the algebraic part is finite**. Goel's dichotomy (finite algebraic part ⇒ undecidable) is therefore special to finitely generated fields and their bounded-genus unions. (5) **Which algebraic towers have bounded genus** (Riemann–Hurwitz). Over a base of genus ≥ 2, only the purely inseparable direction. Over genus ≤ 1, genus-0 towers and isogeny towers of elliptic curves. Everything else (geometric ℤ_ℓ-towers, Carlitz cyclotomic towers, abelian closures) lies outside the method and is open.

## Results

| # | Statement | Status |
|---|---|---|
| 0 | Check of the curve case of Theorem A (Prop. 3.1 local exclusions, Lemma 4.1, depth/height, §5 coding, base change) and of Thm 6.1, Cor. B, Thm C, Cor. 6.6. No gap. Daans's Frobenius test [Daans, Lemma 4.2] is valid over every base field of characteristic p, as Goel needs for Theorem D. Typos only. Trust point: the existence half of Fehm's five pole predicates (repository) | CHECKED (§1) |
| 1 | Sandwich and union lemma: if φ_{p,g}(·,u) defines 𝔽_p[u] in L, then it does in every field E with 𝔽_p(u) ⊆ E ⊆ L; and it does in every directed union of fields in which it does | PROVED |
| 2a | L a directed union of function fields of curves of genus ≤ g over fields k_i, u transcendental over each k_i: φ_{p,g} defines 𝔽_p[u]. If the algebraic part of L is finite, the parameter-free existential theory of L is undecidable | PROVED modulo Goel Thm A |
| 2b | For every finitely generated field M of char p and trdeg ≥ 1, and every E with M ⊆ E ⊆ M^perf: φ_{p,g(M)} defines 𝔽_p[u] in E for every u transcendental over 𝔽_p. In particular K^perf for every global function field K, every genus | PROVED modulo Goel Thm A′ |
| 2c | φ_{p,0} defines 𝔽_p[u] in k₀(T) for every field k₀ of char p, every set T of independent transcendentals (any cardinality) and every u transcendental over k₀. The same holds in every subfield containing u, in particular in function fields of unirational varieties (over k₀, or geometrically unirational over a finite field): supersingular K3 surfaces, Zariski surfaces z^p = f(x,y), Fermat hypersurfaces of degree q+1 | PROVED modulo Goel Thm A (Remark 6.3 argument) |
| 2d | Isogeny towers ⋃_n [n]^*𝔽_q(E) of an elliptic curve E/𝔽_q; 𝔽_q(t_1, t_2, …); perfect closures of all of these: parameter-free undecidable | PROVED modulo Goel Thm A |
| 3 | DPRM for K^perf, every global function field K: definable with parameters = c.e.; parameter-free definable = c.e. and σ(X) ⊆ X for all endomorphisms σ | PROVED modulo Goel (Thm A, §4 synchronized Frobenius relation) and Demeyer |
| 4 | Bounded-genus algebraic towers with finite constant field: if the separable part is infinite, all layers have genus ≤ 1 (genus-0 towers and unramified genus-1 towers); over a base of genus ≥ 2 the tower lies in (finite separable)^perf | PROVED (Riemann–Hurwitz) |
| 5 | Lemma: in a henselian nontrivially valued field (any characteristic), no infinite existentially definable set (with parameters) is discrete in the valuation topology | PROVED (henselian inverse function theorem) |
| 6 | Henselian, nontrivially valued K of char p, u ∈ K transcendental over 𝔽_p: 𝔽_p[u] is not existentially definable in K, even with parameters. Covers 𝔽_q((t)), 𝔽̄_p((t)), 𝔽_p(t)^h, k((t)) for all k | PROVED |
| 7 | Genus dependence in Goel's Theorem A is necessary: for every existential ψ(x,u,ā) with ā from 𝔽_p(t), some finite extension F of 𝔽_p(t) inside 𝔽_p((t)) has ψ(F,t,ā) ≠ 𝔽_p[t] | PROVED |
| 8 | Characteristic 0: no existential formula with parameters from ℚ defines ℤ in every number field (already not in every number field inside ℚ_p) | PROVED |
| 9 | Perfect large K of char p, u transcendental: 𝔽_p[u] is not existentially definable in K, even with parameters | PROVED modulo Pop's characterization of large fields |
| 10 | PAC K of char p with algebraic part k: Th_∃(K) ≡_T D_k = {n : 𝔽_{p^n} ⊆ k}. Decidable whenever k is finite; so finite algebraic part plus trdeg ≥ 1 does not force undecidability outside finitely generated fields | PROVED |
| 11 | Frontier table for the fields of characteristic p beyond Goel's theorems (§8) | assembled |

## 1. Check of the curve case

We read §§2–6 of Goel's paper line by line. Findings:

1. **Prop. 3.1, local exclusions.** Over the completion K_v (residue field algebraically closed), a finite separable extension has residue degree 1, so its degree equals its ramification index e. If ℓ ∤ m, some field factor of a rank-m étale algebra has degree, hence e, prime to ℓ. We re-checked the displayed valuation computations. Quadratic test, p = 3: f_ε(X) = (1+ε²)X⁴ + X + 1 has even order for every argument X when v(ε) is negative and odd; the left side c z² has odd order. The test for p ≡ 2 mod 3 has orders 2a, a, n, 0 with a odd, so again even. The test for p ≡ 7 mod 12 has leading order ≡ 2 mod 4 because p+1 ≡ 0 mod 4. The two ℓ-power tests are for p ≡ 1 mod 12, where (p+1)/2 is odd and prime to 3, so ℓ ≥ 5, and for p = 2 with ℓ = 3. These cases cover all primes. The inequality ϵ < ℓ < ϵp needed in §4 holds in every case. The exclusion argument uses only that v(u) ≥ 0 forces v(s) ≥ 0, and this follows from Daans's test in either Frobenius direction.
2. **Daans's test.** Daans [arXiv:2509.02290, Lemma 4.2] states: there is a positive-existential φ_g such that for *every* field K of characteristic p and every function field in one variable F/K of genus ≤ g, φ_g(f,g′) holds if g′ = f^{p^s} or f = g′^{p^s}, and conversely forces such a relation unless both are algebraic over K. This is exactly what Remark 6.8 of Goel's paper needs for transcendental algebraically closed constant fields. Daans also corrects an earlier synchronizing formula of Pasten, which lacked the condition with a+1. Goel's §4 synchronization includes the condition φ_g(u(a+1), U(b+1)), so it is not affected.
3. **Lemma 4.1.** In wild ramification the different exponent is still ≥ e_P − 1, so Σ(e_P − 1) ≤ 2D + 2g − 2. The unramified count is mD − Σ_{ramified} e_P ≥ mD − 2(2D + 2g − 2) ≥ (m − H)D with H = 4 + 4g, using D ≥ 1. Correct.
4. **Depth (Prop. 4.2).** The second test has order p^a(ℓ − ϵp^{d−a}), which is negative because ℓ < ϵp ≤ ϵp^{d−a} and prime to ℓ because ℓ ∤ ϵp. The final inequality (q−H)(Q−H) > (2+2g)(q+1) follows from Q ≥ 10H + 25. Correct.
5. **§5.2.** The text says "y − b^n vanishes" where it should say "y − βb^n"; β = 1 is then forced by the second test. This is a typo, not a gap.
6. **Thm 6.1 (Bertini).** Pole survival, the uniform degree bound deg x|_{C_h} ≤ eδ and the finite list of polynomials of degree ≤ eδ are correct. The genus is constant in the smooth proper family over the irreducible base. Only global function fields are needed.
7. **Cor. B, Thm C, Cor. 6.6.** The reductions are correct. The trick h₁^m − u h₂^m = 0 ⇔ h₁ = h₂ = 0 is valid for m > |v(u)| > 0.

Trust points: the existence halves of Fehm's five pole predicates (Selmer and Tate–Shafarevich arithmetic of isotrivial Jacobians over finite fields), which Goel cites from a code repository, and the characteristic-0 input of Corollary B (Jaswal–Ryan).

## 2. Bounded-genus directed unions

Say that φ_{p,g} is *correct for (L, u)* if for all x ∈ L: L ⊨ φ_{p,g}(x,u) ⇔ x ∈ 𝔽_p[u].

**Lemma 1 (sandwich and union).** (i) If φ_{p,g} is correct for (L,u) and 𝔽_p(u) ⊆ E ⊆ L, it is correct for (E,u). (ii) If L = ⋃_i L_i is a directed union and φ_{p,g} is correct for (L_i,u) whenever u ∈ L_i, it is correct for (L,u).

*Proof.* (i) If E ⊨ φ(x,u), then L ⊨ φ(x,u), because existential formulas go up; so x ∈ 𝔽_p[u]. Conversely, Goel's witnesses for x ∈ 𝔽_p[u] lie in 𝔽_p(u) ⊆ E. (ii) A witness tuple for L ⊨ φ(x,u) together with x and u lies in some L_i, so x ∈ 𝔽_p[u]. Completeness is as in (i). ∎

(Part (i) for rings is also observed in the companion package PointlessCurveRingsAndUniformityLimitsOfFunctionFieldDPRM.)

**Corollary 2.**

(a) Let L = ⋃ L_i be directed, where L_i is the function field of a smooth projective geometrically integral curve of genus ≤ g over a field k_i, and let u ∈ L be transcendental over k_i whenever u ∈ L_i. Then φ_{p,g} is correct for (L,u). *Proof:* Goel's Theorem A in each L_i, then Lemma 1(ii).

(b) Let M be finitely generated of characteristic p with trdeg ≥ 1, let g = g(M) be as in Goel's Theorem A′, and let M ⊆ E ⊆ M^perf. Then φ_{p,g} is correct for (E,u) for every u ∈ E transcendental over 𝔽_p. *Proof:* Frobenius gives an isomorphism M → M^{1/p^n}, x ↦ x^{1/p^n}. Since φ is parameter-free and correct for (M, v) for every v transcendental over 𝔽_p, it is correct for (M^{1/p^n}, v) for every such v. Apply Lemma 1(ii) to M^perf = ⋃ M^{1/p^n}, then Lemma 1(i) to E. ∎

(c) Let k₀ be any field of characteristic p, T a set of algebraically independent elements over k₀ (any cardinality), and u ∈ k₀(T) transcendental over k₀. Then φ_{p,0} is correct for (k₀(T), u), and for (E,u) for every field E with 𝔽_p(u) ⊆ E ⊆ k₀(T).

*Proof.* u ∈ L_n := k₀(t₁, …, t_n) for some finite subset. Goel's base-change argument (his Remark 6.3, used in Cor. 6.6(1)) runs as follows. Let C_i be the algebraic closure of k₀(t_j : j ≠ i) in an algebraic closure of L_n. By the exchange lemma, u ∉ C_i for some i. The field L_n C_i = C_i(t_i) is rational, of genus 0. If L_n ⊨ φ_{p,0}(x,u), then C_i(t_i) ⊨ φ_{p,0}(x,u), and Theorem A over the algebraically closed field C_i gives x ∈ 𝔽_p[u]. Completeness: witnesses in 𝔽_p(u). So φ_{p,0} is correct for (L_n,u) for every n large enough, and Lemma 1 gives the claim for k₀(T) and for every intermediate E. ∎

*Applications of (c).* Let V be a unirational variety over k₀, that is, k₀(V) ↪ k₀(t₁,…,t_n). Then φ_{p,0} is correct for (k₀(V), u) for every u transcendental over k₀. For V over a finite field 𝔽_q that is unirational over 𝔽̄_p, we have 𝔽_q(V) ↪ 𝔽̄_p(V) ↪ 𝔽̄_p(t₁,…,t_n), and every u ∈ 𝔽_q(V) transcendental over 𝔽_q is transcendental over 𝔽̄_p, so again φ_{p,0} is correct. Examples: supersingular K3 surfaces (unirational by Shioda, and by Liedtke in general), Zariski surfaces z^p = f(x,y) (purely inseparable covers of ℙ², of arbitrary geometric genus), and Fermat hypersurfaces of degree q+1 (Shioda–Katsura). For these non-rational fields the genus parameter in Goel's formula can be taken to be 0.

(d) **Parameter-free consequences.** Suppose the algebraic part of L (the relative algebraic closure of 𝔽_p) is a finite field 𝔽_q, and φ_{p,g} is correct for (L,u) for every u ∈ L ∖ 𝔽_q. Then Goel's reduction (proof of Cor. B) applies verbatim:
∃u, z₁,…,z_m (u^q ≠ u ∧ ⋀ φ_{p,g}(z_i,u) ∧ ψ(z,u)).
This reduces the existential theory of 𝔽_p[T] with T named, which is undecidable by Denef, to Th_∃(L) in the pure ring language. So **Th_∃(L) is undecidable**. This applies to:
- M^perf and every E with M ⊆ E ⊆ M^perf, for M finitely generated of trdeg ≥ 1; in particular K^perf for every global function field K of any genus;
- 𝔽_q(T) for every nonempty set T of independent transcendentals, including 𝔽_q(t₁, t₂, …), and its perfect closure;
- isogeny towers: for an elliptic curve E/𝔽_q, the direct limit L_E of 𝔽_q(E) along the pullbacks [n]^* (each layer is ≅ 𝔽_q(E), of genus 1, with constant field 𝔽_q), and its perfect closure;
- every directed union of global function fields of genus ≤ g with finite algebraic part.

For the genus-0 case (𝔽_q(t)^perf, radical towers, iterated-preimage towers) these statements were proved earlier from Fehm's theorem in our package HilbertTenthOverPerfectClosuresAndGenusZeroTowers. The parameter-free undecidability of plain H10 over M^perf also follows from Th_∃(M^perf) = Th_∃(M) (companion package FunctionFieldHilbertTenthFrontierAfterGoel). What is new here is the genus ≥ 1 and higher-transcendence-degree cases, and the definability of 𝔽_p[u] for *every* u in these fields.

## 3. DPRM for perfect closures of global function fields

**Theorem 3.** Let K be a global function field with constant field 𝔽_q and genus g, and let K^perf be presented computably by pairs (y, n) standing for y^{1/p^n}, y ∈ K. For X ⊆ (K^perf)^m:
(1) X is existentially definable with parameters iff X is c.e.;
(2) X is existentially definable without parameters iff X is c.e. and σ(X) ⊆ X for every field endomorphism σ of K^perf.

*The synchronized Frobenius relation.* In Goel's §4, for u nonconstant, the existential relation D_u(U, a, b) holds exactly when U = u^{p^j} and b = a^{p^j} for one j ∈ ℕ. Soundness is proved in function fields of genus ≤ g over algebraically closed fields, and so holds in every function field of genus ≤ g, by base change and upward persistence. Completeness: Daans's test holds in any genus-≤ g field containing the entries, and the pole test has argument in 𝔽_p[u] with witnesses in 𝔽_p(u). In K^perf every finite set of elements lies in a layer K^{1/p^M} ≅ K of genus g, so D_u defines {(u^{p^j}, a, a^{p^j})} in K^perf for every u ∉ 𝔽_q.

*Proof.* Definable ⇒ c.e. (and stable in the parameter-free case) is as in Goel's Thm 6.4: K^perf is computable, and endomorphisms preserve parameter-free existential formulas.

(1) Fix a separating transcendental t and a primitive element a of K/𝔽_p(t) with minimal polynomial m(T,Y) ∈ 𝔽_p[T][Y]. Let θ(c,s) = Σ_{i<d} c_i(t)a^i / s(t), as in Goel. Given a c.e. set X, the set
X̂ = {((c^{(j)}, s^{(j)})_{j≤m}, N) : s^{(j)} ≠ 0, N = T^{p^n} for some n, (θ(c^{(j)},s^{(j)})^{1/p^n})_j ∈ X}
is a c.e. subset of 𝔽_p[T]^{m(d+1)+1}, so it is Diophantine over 𝔽_p[T] by Demeyer, via a system E(c,s,N,y,T) = 0 with coefficients in ℤ[T]. By Cor. 2(b), φ_{p,g}(·,t) defines 𝔽_p[t] in K^perf. Then z ∈ X iff
∃ c, s, N, y, η [ all of c, s, N, y in 𝔽_p[t] ∧ E(c,s,N,y,t) = 0 ∧ ⋀_j ( s^{(j)} ≠ 0 ∧ η_j s^{(j)} = Σ_i c_i^{(j)} a^i ∧ D_t(N, z_j, η_j) ) ].
Indeed, D_t(N, z_j, η_j) with N = t^{p^n} forces η_j = z_j^{p^n}, since t is nonconstant. So z_j = θ(c^{(j)}, s^{(j)})^{1/p^n}. Conversely, every z ∈ X has such a representation with a common n, and the witnesses for D_t exist in K^{1/p^n}.

(2) Let X' be defined by ∃u, b (u^q ≠ u ∧ m(u,b) = 0 ∧ Ψ(z,u,b)), where Ψ is the formula in (1) with t, a replaced by the variables u, b and φ_{p,g}(·,u) used for 𝔽_p[u]. Then X ⊆ X' (take u = t, b = a). Conversely, let z ∈ X' with witnesses u, b. Since u ∉ 𝔽_q = the algebraic part of K^perf, u is transcendental over 𝔽_p, and φ_{p,g}(·,u) defines 𝔽_p[u] by Cor. 2(b). The polynomial m(u,Y) is irreducible over 𝔽_p(u), so t ↦ u, a ↦ b gives a field embedding σ₀: K → K^perf. It extends uniquely to σ: K^perf → K^perf, because the target is perfect. Write c, s, N, y as polynomials C, S, 𝒩, Y in u. Pulling back gives (C,S,𝒩) ∈ X̂ with 𝒩 = T^{p^n}, so ζ := (θ(C^{(j)},S^{(j)})^{1/p^n})_j ∈ X. From D_u(N, z_j, η_j) we get z_j^{p^n} = η_j = σ(θ(C^{(j)},S^{(j)})), hence z_j = σ(ζ_j). So z = σ(ζ) ∈ σ(X) ⊆ X. ∎

Thus K^perf has the full DPRM property, in both forms, for every global function field K. For K = 𝔽_q(t) this answers open question 3 of HilbertTenthOverPerfectClosuresAndGenusZeroTowers, and the same proof covers every genus.

## 4. Which algebraic towers have bounded genus

**Proposition 4.** Let K be a global function field and L/K algebraic with finite algebraic part, L = ⋃ L_n a chain of finite extensions of K with genus(L_n) ≤ g for all n. Let M_n be the separable closure of K in L_n.
(i) genus(L_n) = genus(M_n).
(ii) If [M_n : K] is unbounded, then genus(M_n) ≤ 1 for all n, in particular genus(K) ≤ 1. If moreover some M_n has genus 1, then all later steps are unramified.
(iii) Hence, if genus(K) ≥ 2, then L ⊆ M^perf for a finite separable extension M/K.

*Proof.* (i) L_n/M_n is purely inseparable of some degree p^e. A function field in one variable over a perfect constant field has a unique purely inseparable extension of degree p^e, namely M_n^{1/p^e}, which is ≅ M_n by Frobenius and so has the same genus. (ii) For a separable extension F'/F of function fields with constant fields k' ⊇ k, the Hurwitz formula gives 2g' − 2 = ([F':F]/[k':k])(2g − 2) + deg Diff ≥ ([F':F]/[k':k])(2g − 2). The constant degrees stay bounded because the algebraic part of L is finite. If some genus(M_N) ≥ 2, the genera of later layers tend to infinity, a contradiction. If g = g' = 1, then deg Diff = 0. (iii) follows from (ii). ∎

So the fields reached by Corollary 2(a) inside algebraic extensions of global function fields are: perfect closures of finite extensions, genus-0 towers, unramified genus-1 (isogeny-type) towers, and their perfect closures. **Geometric ℤ_ℓ-towers, Carlitz cyclotomic towers 𝔽_q(t)(Λ_{P^∞}), and abelian or solvable closures with finite constant field have unbounded genus, and lie outside every bounded-genus method.** Constant-field towers k₀(C) with k₀/𝔽_p infinite algebraic keep the genus of C and are covered by Theorem A directly (with a parameter). Without parameters their existential theory equals that of k₀ (see §8).

## 5. The henselian obstruction

**Lemma 5.** Let (K, v) be a henselian valued field with v nontrivial (any characteristic). If X ⊆ K is existentially definable with parameters and infinite, then X is not discrete in the v-topology.

*Proof.* Write X = π(V(K)), where V ⊆ 𝔸^{1+n} is an affine K-variety (inequations removed by extra variables) and π is the first coordinate.

*Step 1: reduce to a geometrically integral piece.* Let Z be the Zariski closure of V(K). It is defined over K, being the closure of a set of K-points. Let Z₁, …, Z_r be its K-irreducible components, each with Zariski-dense K-points. Each Z_i is geometrically irreducible: otherwise its K-points would lie in the intersection of its Galois-conjugate geometric components, a proper closed subset. Each Z_i is also geometrically reduced. Its regular locus is open and dense (varieties are excellent), so it contains a K-point. At a K-rational point, regular implies smooth, so the smooth locus is nonempty. Since X = ⋃ π(Z_i(K)) is infinite, some W := Z_i has π nonconstant on W. The smooth locus W_sm is open and dense, and W_sm(K) is Zariski-dense in W.

*Step 2: local analytic structure.* Fix P ∈ W_sm(K) and functions z = (z₁,…,z_d) defined over K that give an étale map W → 𝔸^d at P. For henselian K, an étale morphism induces a local homeomorphism on K-points (Gabber–Gille–Moret-Bailly, *Fibrés principaux sur les corps valués henséliens*, Algebr. Geom. 1 (2014), Prop. 3.1.4). So some v-neighbourhood N of P in W(K) is mapped bijectively onto an open ball B ⊆ K^d.

*Step 3.* π is a polynomial in the coordinates, hence v-continuous on N. If X were discrete, π would be locally constant at P, hence constant on a smaller neighbourhood N' ≅ B' (a ball). Such N' is Zariski-dense in W. Indeed, if f ∈ K[W] is nonzero and vanishes on N', take a relation G(z, f) = 0 with G(z, 0) = g₀(z) ≠ 0, which exists because f is algebraic over K(z). Then g₀ vanishes on z(N') = B'. But a ball in K^d contains a product of infinite sets, and K is infinite, so g₀ = 0, a contradiction. Hence π is constant on W, a contradiction. ∎

**Theorem 6.** Let (K,v) be henselian, v nontrivial, char K = p, and u ∈ K transcendental over 𝔽_p. Then 𝔽_p[u] is not existentially definable in K, even with parameters.

*Proof.* Suppose it is. The restriction of v to 𝔽_p(u) is trivial on 𝔽_p, so it is either trivial or (equivalent to) the valuation at one place of 𝔽_p(u).
- *v trivial on 𝔽_p(u).* Distinct elements of 𝔽_p[u] differ by units, so 𝔽_p[u] ∩ (a + 𝔪) ⊆ {a} for a ∈ 𝔽_p[u]. Then 𝔽_p[u] is an infinite discrete definable set, contradicting Lemma 5.
- *v(u) < 0.* For a nonconstant P ∈ 𝔽_p[T], v(P(u)) = deg P · v(u) < 0, so 𝔽_p[u] ∩ 𝔪 = {0}, and 𝔽_p[u] is discrete as before. Contradiction.
- *v(Q(u)) > 0 for a monic irreducible Q.* Put w = 1/Q(u), so v(w) < 0 and 𝔽_p[w] is discrete as in the previous case. 𝔽_p[w] is existentially definable from 𝔽_p[u]. The set {(a,b) ∈ 𝔽_p[T]² : b ≠ 0, a/b ∈ 𝔽_p[1/Q(T)]} is c.e., hence Diophantine over 𝔽_p[T] by Demeyer, via a system with coefficients in ℤ[T]. Relativizing to the definition of 𝔽_p[u] defines {a/b} = 𝔽_p[w] in K. Contradiction. ∎

Examples: 𝔽_q((t)), 𝔽̄_p((t)), k((t)) for every k of characteristic p, 𝔽_p(t)^h, iterated Laurent series fields, Hahn and Puiseux-type fields, and their perfect closures (purely inseparable extensions of henselian fields are henselian). **Goel's route, an existential definition of some 𝔽_p[u], cannot reach any of them.**

**Corollary 7 (the genus dependence is necessary).** Let ψ(x, u, ā) be existential with parameters ā ∈ 𝔽_p(t). Then there is a finite extension F of 𝔽_p(t) with F ⊆ 𝔽_p((t)) such that ψ(·, t, ā) does not define 𝔽_p[t] in F. In particular no single existential formula φ(x,u) defines 𝔽_p[u] in every global function field for every nonconstant u, and Goel's dependence of φ_{p,g} on g cannot be removed.

*Proof.* The henselization H = 𝔽_p(t)^h (t-adic) is the directed union of its finite subextensions F ⊇ 𝔽_p(t). These are global function fields with constant field 𝔽_p, since the algebraic part of H ⊆ 𝔽_p((t)) is 𝔽_p. If ψ(·,t,ā) defined 𝔽_p[t] in each of them, then by Lemma 1(ii), whose proof uses only upward persistence and witnesses in 𝔽_p(t), it would define 𝔽_p[t] in H. This contradicts Theorem 6. ∎

By Goel's Theorem A, the global function fields inside 𝔽_p(t)^h therefore have unbounded genus. This is also clear from Riemann–Hurwitz, but here it comes out of logic. Corollary 7 makes unconditional the "genus dependence is necessary along the henselian tower" alternative in the dichotomy of the companion package FunctionFieldHilbertTenthFrontierAfterGoel (its 1b–1c). The hypothesis of its 1b is false: 𝔽_p[t] is not existentially definable in 𝔽_q(t)^h, so 1b gives no information about Th_∃(𝔽_q((t)), t). The companion package PointlessCurveRingsAndUniformityLimitsOfFunctionFieldDPRM proves a related non-uniformity statement over all finite separable extensions, via stability of separably closed fields. The henselian proof here works inside the smaller family of subfields of 𝔽_p((t)) and allows parameters.

**Corollary 8 (characteristic 0).** No existential formula with parameters from ℚ defines ℤ in every number field. Already, none defines ℤ in every number field contained in ℚ_p (for any fixed p).

*Proof.* If φ did, then by the union argument it would define ℤ in the henselization ℚ^h_p, which is henselian and a directed union of number fields. Relativizing a Diophantine definition over ℤ of {p^n : n ∈ ℕ} (DPRM) and taking inverses would give the infinite set {p^{−n}}. This set is existentially definable and discrete, since |p^{−n} − p^{−m}| ≥ p^{max(n,m)}. That contradicts Lemma 5. ∎

So every Diophantine definition of ℤ in number fields depends on the field. This includes the field-by-field definitions of Bhargava–Burungale and Jaswal–Ryan, and the formulas in "one polynomial defines ℤ in every subring of K".

## 6. Perfect large fields

**Theorem 9.** Let K be a perfect large field of characteristic p and u ∈ K transcendental over 𝔽_p. Then 𝔽_p[u] is not existentially definable in K, even with parameters.

*Proof.* Suppose X = π(V(K)) = 𝔽_p[u], with V and π as in Lemma 5 (all data over K). Large fields are infinite, and Step 1 of Lemma 5 is purely algebraic. So there is a geometrically integral W ⊆ V with W(K) Zariski-dense and π nonconstant on W. Since K is perfect and K(W)/K is finitely generated, there is a largest e with π ∈ K(W)^{p^e}. It is finite: if π^{1/p^e} ∈ K(W), then p^e ≤ [K(W) : K(π, x₂, …, x_d)] for a transcendence basis π, x₂, …, x_d. Write π = y^{p^e} with y ∉ K(W)^p, so dy ≠ 0 in Ω_{K(W)/K}. The function y is regular on W_sm, because smooth points are normal. Moreover {z ∈ K : z^{p^e} ∈ 𝔽_p[u]} = 𝔽_p[u'] with u' = u^{1/p^e} ∈ K, since Frobenius is injective and fixes 𝔽_p. So y(W_sm(K)) ⊆ 𝔽_p[u'].

Choose P ∈ W_sm(K) with dy(P) ≠ 0, and étale coordinates z₁ = y − y(P), z₂, …, z_d at P. In K[[t]], Hensel's lemma (formal étaleness) lifts every point of z(P) + tK[[t]]^d uniquely to a K[[t]]-point of W reducing to P. Let w₁ and w₂ be the lifts of z(P) + t e₁ and z(P) + c t e₁, where c ∈ K. Then y(w₁) − y(P) = t and y(w₂) − y(P) = c t. Hence K((t)) satisfies the existential sentence with parameters in K:
∃w₁, w₂ ∈ W_sm [ y(w₂) − y(P) = c (y(w₁) − y(P)) ∧ y(w₁) ≠ y(P) ].
By Pop's theorem (K large ⇔ K is existentially closed in K((t))), the sentence holds in K. Then D₁ = y(w₁) − y(P) and D₂ = c D₁ both lie in 𝔽_p[u'] with D₁ ≠ 0, so c ∈ 𝔽_p(u'). Now choose c ∈ K ∖ 𝔽_p(u'). This is possible because 𝔽_p(u') is not large: an elliptic curve E over 𝔽_p has E(𝔽_p(u')) = E(𝔽_p), which is finite, since there is no nonconstant map ℙ¹ → E. Contradiction. ∎

This covers perfect PAC fields, perfect pseudo-finite fields, perfect closures of all large fields (for example of totally S-adic algebraic extensions of 𝔽_q(t)), and perfect henselian fields. For imperfect large fields that are not henselian (for example imperfect PAC fields) the argument breaks at the inseparable case π ∈ K·K(W)^p. We expect the conclusion to hold there as well (Open question 1).

## 7. PAC fields: finite algebraic part does not force undecidability

**Theorem 10.** Let K be a PAC field of characteristic p with algebraic part k = K ∩ 𝔽̄_p, and put D_k = {n ≥ 1 : 𝔽_{p^n} ⊆ k}. Then Th_∃(K), the parameter-free existential theory, is Turing-equivalent to D_k. In particular, it is decidable if k is finite.

*Proof.* D_k ≤_T Th_∃(K): n ∈ D_k iff K ⊨ ∃x h_n(x) = 0, where h_n is a computable irreducible polynomial of degree n over 𝔽_p. Since k is algebraically closed in K, it contains every root in K of a polynomial over 𝔽_p.

Th_∃(K) ≤_T D_k. An existential sentence φ defines a constructible set Z_φ over 𝔽_p, and φ holds in K iff Z_φ(K) ≠ ∅. Compute effectively a finite partition of Z_φ into locally closed 𝔽_p-subvarieties S_j such that the irreducible components of each S_j ⊗ 𝔽̄_p are pairwise disjoint (Noetherian induction, removing intersections). Each component C is defined over a computable finite field 𝔽_{p^{r(C)}}. **Claim:** Z_φ(K) ≠ ∅ iff some component C has r(C) ∈ D_k.

(⇐) Such a C is a geometrically irreducible variety defined over 𝔽_{p^{r(C)}} ⊆ k ⊆ K, so C(K) ≠ ∅ because K is PAC.

(⇒) Let P ∈ S_j(K). Since K/k is regular, Gal(𝔽̄_p/k) acts on K𝔽̄_p ≅ K ⊗_k 𝔽̄_p fixing K, hence fixing P. So it permutes the components of S_j through P. There is exactly one such component, since they are disjoint, so it is Gal(𝔽̄_p/k)-stable and is defined over 𝔽_{p^r} ⊆ k.

So φ ∈ Th_∃(K) iff some r(C) ∈ D_k, a finite check relative to D_k. If k is finite, D_k is finite. ∎

PAC fields with finite algebraic part and positive (even infinite) transcendence degree exist. For example, take a nonprincipal ultraproduct of the fields 𝔽_{p^ℓ} over primes ℓ. It is PAC by Lang–Weil, and its algebraic part is 𝔽_p, since m | ℓ for only one prime ℓ when m > 1. Its existential theory is decidable, while Goel's Corollary B makes every finitely generated field with the same algebraic part undecidable. Together with Corollary 2(d), this shows that undecidability for fields with finite algebraic part is governed by function-field structure (bounded genus), not by the algebraic part. The companion packages prove Th_∃(L) ≡_T D_k for *every* L whose algebraic part is infinite; Theorem 10 settles the finite case for PAC fields.

## 8. Frontier table: fields of characteristic p beyond Goel's theorems

| Field | With a transcendental parameter u | Parameter-free |
|---|---|---|
| k₀(C), any k₀, any genus (Goel Thm A, D) | undecidable; 𝔽_p[u] definable by φ_{p,g} | undecidable if algebraic part finite (Cor. B); = Th_∃(k₀ ∩ 𝔽̄_p) ≡_T D_k if infinite (companion packages) |
| L ⊇ algebraically closed field (any trdeg, e.g. 𝔽̄_p(t₁,…,t_n)) | undecidable for f.g. L/𝔽̄_p (Goel D) | decidable (= ∃-theory of ACF_p; constants from the algebraically closed subfield may even be added) |
| K^perf, K global, any genus | undecidable, φ_{p,g(K)} (Cor. 2b); full DPRM (Thm 3) | undecidable (Cor. 2d); DPRM with endomorphism stability (Thm 3) |
| 𝔽̄_p(C)^perf, any genus | undecidable (Cor. 2a) | decidable |
| k₀(T), T of any cardinality (e.g. 𝔽_q(t₁,t₂,…)); unirational function fields | undecidable, one formula φ_{p,0} (Cor. 2c) | undecidable if k₀ finite (Cor. 2d) |
| Isogeny towers of elliptic curves over 𝔽_q; genus-0 towers | undecidable (Cor. 2a) | undecidable |
| Constant-field towers 𝔽_{q^{ℓ^∞}}(C) | undecidable (Goel Thm A) | ≡_T D_k: decidable |
| Geometric ℤ_ℓ-towers, Carlitz towers, 𝔽_q(t)^{ab} with finite constant field | **open**: unbounded genus (Prop. 4) | **open** |
| 𝔽_p(t)^sep (separably closed, contains 𝔽̄_p) | decidable via the theory of separably closed fields of imperfection degree 1 with a named p-basis (Ershov, Delon; cited, not re-checked) | decidable |
| 𝔽_q((t)), 𝔽_p(t)^h, any henselian field | Goel route **impossible** (Thm 6); Th_∃(𝔽_q((t)), t) open, decidable under resolution (Denef–Schoutens) or (R4) (Anscombe–Dittmann–Fehm) | Th_∃(𝔽_q((t))) decidable (Anscombe–Fehm 2016) |
| Perfect large fields | Goel route **impossible** (Thm 9) | — |
| PAC fields | Goel route impossible if perfect (Thm 9) | ≡_T D_k; decidable when k finite (Thm 10) |
| Imperfect non-henselian large fields | open (Open question 1) | — |

## Open questions

1. **Imperfect large fields.** In an imperfect PAC (or large, non-henselian) field of characteristic p, is 𝔽_p[u] ever existentially definable? Theorem 9 fails only at functions π ∈ K·K(W)^p.
2. **Unbounded-genus towers with finite constant field.** Is H10 (with a parameter) undecidable over a geometric ℤ_ℓ-tower of 𝔽_q(t), the Carlitz cyclotomic tower, or 𝔽_q(t)^{ab}? Proposition 4 shows that these are exactly the algebraic extensions that bounded-genus methods cannot see. They are the characteristic-p counterparts of cyclotomic ℤ_p-extensions and ℚ^ab.
3. **DPRM beyond global fields.** Does every finitely generated field of trdeg ≥ 2 (and its perfect closure) have the DPRM property? Goel's Theorem C is for trdeg 1, and coding multivariate polynomials needs a definable evaluation map for several generators. The same question applies to radical towers 𝔽_q(t^{1/n} : n ≥ 1) and isogeny towers, where Theorem 2 gives undecidability but the c.e. sets must be coded across changing generators.
4. **The Goel genus.** Let γ_p(L) be the least g for which φ_{p,g} is correct for all transcendental u ∈ L. It is monotone under subfields containing u. It is 0 for unirational L (Cor. 2c), and unbounded on subfields of 𝔽_p(t)^h (Cor. 7). Is γ_p(𝔽_q(C)) = 0 for some curve C of genus ≥ 1? Is γ_p a birational invariant beyond the bound γ_p ≤ genus?
5. **Th_∃(𝔽_q((t)), t)** remains open. Theorem 6 shows that any undecidability proof must interpret arithmetic without an existentially definable discrete copy of 𝔽_p[u], for example through an existentially definable equivalence relation.

## Effect on earlier open entries in this repository

| Earlier entry | Change |
|---|---|
| HilbertTenthOverPerfectClosuresAndGenusZeroTowers, open question 1 (K^perf, K of genus ≥ 1) | **Closed**: 𝔽_p[u] definable for every u, parameter-free undecidable (Cor. 2b, 2d) |
| same, open question 3 (DPRM for 𝔽_q(t)^perf) | **Closed**, for every global function field (Thm 3) |
| same, open question 5 (trdeg-1 field, not genus-zero, not separably closed, decidable with a parameter) | Partial: in 𝔽_p(t)^h the definability route is provably blocked (Thm 6); its decidability with t is tied to Th_∃(𝔽_p((t)), t) |
| PointlessCurvesAndPerfectClosuresInHilbertTenth, open question 1 (H10 with parameters over perfect closures) | **Closed** for every global function field, including pointless curves (Cor. 2b) |
| Laws/atlas entries listing 𝔽_p(t) as open | Closed by Fehm and Goel (not by this package) |
| Laws/atlas entries listing 𝔽_p((t)) as open | Still open; the obstruction of Thm 6 is added |
| Companion FunctionFieldHilbertTenthFrontierAfterGoel, 1b–1c | 1c resolved: the genus-dependence alternative holds unconditionally (Cor. 7); the hypothesis of 1b is false (Thm 6) |

## Credits

D. Goel, hexagon:2612.04094 (Theorems A, A′, C, D, Corollary B, Remark 6.3, Proposition 5.2 and the §4 synchronized Frobenius relation), used as cited results. N. Daans, arXiv:2509.02290 (Lemma 4.2, the genus-g Frobenius test; Theorem 4.3). A. Fehm, arXiv:2612.11560 and the companion pole-predicate repository. J. Demeyer, Invent. Math. 170 (2007) (c.e. sets over 𝔽_q[T] are Diophantine). J. Denef (1979). H. Pasten, T. Pheidas, X. Vidaux, Invent. Math. 196 (2014). F. Pop, Ann. of Math. 144 (1996) (large fields are existentially closed in K((t))). O. Gabber, P. Gille, L. Moret-Bailly, Algebr. Geom. 1 (2014) (inverse function theorem over henselian fields). S. Lang, A. Weil (1954). M. Fried, M. Jarden, *Field Arithmetic* (PAC fields). T. Shioda; C. Liedtke (unirationality of supersingular K3 surfaces); T. Shioda, T. Katsura (Fermat varieties); O. Zariski. S. Anscombe, A. Fehm (2016); S. Anscombe, P. Dittmann, A. Fehm, arXiv:2205.05438; J. Denef, H. Schoutens (2003). Yu. Ershov; F. Delon (separably closed fields). M. Bhargava, A. Burungale, arXiv:2611.16130 and 2612.08971; M. Jaswal, J. Ryan, hexagon:2612.01489 and 2612.03500 (field-by-field definitions of ℤ). Companion packages in this repository: PointlessCurveRingsAndUniformityLimitsOfFunctionFieldDPRM, FunctionFieldHilbertTenthFrontierAfterGoel, HilbertTenthOverPerfectClosuresAndGenusZeroTowers.
