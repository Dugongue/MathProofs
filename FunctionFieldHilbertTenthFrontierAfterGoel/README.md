# The frontier of Hilbert's tenth problem for function fields after Goel: genus uniformity, constant fields, and characteristic zero

**Status: Informal, for review.** Written proofs, not independently audited. No Lean. Goel's theorems (hexagon:2612.04094) are used as cited results and are not claimed here.

## Summary

D. Goel (hexagon:2612.04094) proves that for every prime p and genus bound g one parameter-free existential formula φ_{p,g}(x,u) defines F_p[u] in every function field of a curve of genus ≤ g over every field of characteristic p. Consequences include: the existential theory of every infinite finitely generated field is undecidable, every global function field has the DPRM property, and H10 with coefficients in Z[t] is undecidable for every curve over every algebraically closed field of characteristic p. This package looks at what the paper does **not** reach and proves several sharp statements about it. (1) **The genus bound cannot be removed in characteristic 0, and in characteristic p only if F_q((t)) is undecidable.** No existential formula defines Z[t] in the henselization ℂ(t)^h, so any characteristic-0 analogue of Goel's Theorem A must fail on some finite extension of ℂ(t) inside ℂ(t)^h. In characteristic p, a formula that defines F_p[t] in every finite subextension of F_q(t)^h would make H10(F_q((t)), Z[t]) undecidable. Under resolution of singularities (Denef–Schoutens) no such formula exists. (2) **Constant-field dichotomy for parameter-free H10 in characteristic p.** If the algebraic part k₀ of a field L of characteristic p is infinite, then Th_∃(L) = Th_∃(k₀), which is Turing equivalent to the Steinitz set of k₀, whatever L is. In particular plain H10 of every function field over F̄_p is decidable, while with one parameter it is undecidable (Goel). Perfect closures of all finitely generated fields are undecidable. (3) **A characteristic-free power-orbit criterion.** If the multiplicative orbit relation b ∈ a^ℕ is existentially definable on a two-generator monoid of independent elements, then H10 is undecidable. This is the characteristic-0 replacement for the Frobenius test, and it is the precise missing ingredient for ℂ(t) and for Q^ab. (4) **Geometric reformulations.** Existence of rational maps from a fixed curve over F_q into affine F_p-varieties is undecidable, and so is existence of rational lifts along a fixed map C → P¹ over F̄_p. The second problem for ℂ and C = P¹ is exactly the open case. (5) **A function-field Mazur-type property fails** in every function field of characteristic p. We also record which earlier entries of this repository the paper closes or corrects.

**Correction (same day).** The companion package *DefinabilityBeyondFinitelyGeneratedFieldsAfterGoel* (Theorem 6, henselian obstruction) proves that F_p[u] is never existentially definable, even with parameters, in a henselian nontrivially valued field of characteristic p, in particular in F_q(t)^h. So the hypothesis of 1b is never satisfied and 1b says nothing about F_q((t)). The dichotomy 1c resolves unconditionally to its second branch: **Goel's genus dependence is necessary** (no resolution hypothesis needed). The question whether Th_∃(F_q((t)), t) is decidable stays open, and Goel's route (an existential copy of F_p[u]) cannot settle it. Rows 1b–1c, Corollary 1c and open question 2 below should be read with this correction.

## Results

| # | Statement | Status |
|---|---|---|
| 1a | No existential formula with parameters from H₀ = ℂ(t)^h defines Z[t] in H₀. Hence for every existential ψ(x,u) (constants from ℂ allowed) there is a finite extension K of ℂ(t) inside H₀ with ψ(K,t) ≠ Z[t]. A characteristic-0 Theorem A cannot be genus-uniform | PROVED modulo Ax–Kochen–Ershov, Artin approximation, DPRM |
| 1b | If F_p[t] is existentially definable in H_p = F_q(t)^h with parameters (for instance by one formula valid in every finite subextension, of unbounded genus), then Th_∃(F_q((t)), t) is undecidable. Under resolution of singularities in characteristic p, no existential formula defines F_p[t] in all finite subextensions of F_q(t)^h | PROVED modulo Artin–Popescu approximation and Denef; second sentence modulo Denef–Schoutens (conditional on resolution) |
| 1c | Unconditional dichotomy: either Th_∃(F_q((t)), t) is undecidable, or Goel's genus dependence is necessary along the henselian tower | PROVED (from 1b) |
| 2 | L of characteristic p, k₀ the algebraic closure of F_p in L. If k₀ is infinite, then Th_∃(L) = Th_∃(k₀) ≡_T S(k₀) := {n : F_{p^n} ⊆ k₀}, for every L (any transcendence degree, finitely generated or not). If k₀ is finite and L is finitely generated and infinite, Th_∃(L) is undecidable (Goel, Cor. B) | PROVED modulo Lang–Weil; second part is Goel's |
| 2′ | Plain H10 of every function field (any transcendence degree) over F̄_p is decidable; with one transcendental parameter u it is Σ⁰₁-complete. Every Turing degree is the degree of plain H10 of k₀(C) for a fixed curve C | PROVED modulo Goel Thm D |
| 2″ | Th_∃(L^perf) = Th_∃(L) for every field L of characteristic p; so the perfect closure of every infinite finitely generated field of characteristic p has undecidable plain H10 | PROVED modulo Goel Cor. B |
| 3 | Any field K, u, v ∈ K^× multiplicatively independent. If an existential formula (with parameters) defines {(a,b) : b ∈ a^ℕ} for all bases a in {u, v, uv} ∪ {u^n v : n ≥ 0}, then Th_∃(K, parameters) is Σ⁰₁-hard | PROVED (elementary) |
| 3′ | Applications: ℂ(t) with (u,v) = (t, t+1), Q^ab with (2,3), the Carlitz cyclotomic tower over F_q(t). In every number field and every global function field the orbit relation is Diophantine (DPRM). In ℂ((t)) and ℂ(t)^h it is not | PROVED (consequences of 3, 1a, DPRM) |
| 4a | For every smooth projective geometrically integral curve C over F_q: given an affine F_p-variety V, whether a rational map C ⇢ V over F_q exists is Σ⁰₁-complete. For C = P¹: whether an F_p-variety without F_p-points contains an F_p-curve of geometric genus 0 is undecidable | PROVED modulo Goel Cor. B (Fehm for C = P¹) |
| 4b | Over F̄_p, for every curve C and nonconstant t: C → P¹: given V → A¹ over F_p, whether a rational s: C ⇢ V with π∘s = t exists is Σ⁰₁-complete. The same question over ℂ with C = P¹ is H10(ℂ(t), Z[t]) | PROVED modulo Goel Thm D; char-0 case OPEN |
| 5 | For every function field L of a curve over a field of characteristic p (or f.g. field of char p) and every discrete valuation w of L trivial on the constants, there is an infinite set, existentially definable with one parameter, that is uniformly discrete and closed in L_w. A function-field Mazur-type finiteness property therefore fails | PROVED modulo Goel Thms A, D |
| 6 | The local exclusion half of Goel's quadratic pole test (the p = 3 shape) is characteristic-free. Over ℂ(u), quadratic twists of a constant elliptic curve by very general D of degree ≥ 6 have rank 0, so the finite-field existence mechanism has no characteristic-0 counterpart | PROVED (first part); second part PROVED modulo Zarhin; as an obstruction it is heuristic |
| 7 | Corrections and closures of earlier entries in this repository (table in §7) | assembled |

## 1. Genus uniformity

### 1.1 The tool: henselizations are existentially closed in completions

Let R be the local ring of 𝔸¹ at t = 0 over a field k (k = ℂ or k = F_q). Write H = Frac(R^h), the henselization of k(t) at t, inside k((t)). By Artin approximation (Artin 1969 for rings essentially of finite type over a field, in every characteristic; in general Popescu), a finite system of polynomial equations over R^h that has a solution in k[[t]] has solutions in R^h that agree with it to any prescribed t-adic order. Inequations h ≠ 0 are preserved by sufficiently close approximation. Fractions are handled by writing each field variable as a/b with b ≠ 0. Hence:

**Lemma 1.1.** H ≼_∃ k((t)): every existential sentence with parameters from H that holds in k((t)) holds in H.

Also H is algebraic over k(t), and an existential formula true in H has its witnesses in a finitely generated, hence finite, subextension K ⊂ H of k(t). If k is algebraically closed or finite, K is the function field of a smooth projective curve over k (or over a finite extension of k, which is again k when k is algebraically closed). Its genus is unbounded as K varies.

### 1.2 Characteristic 0 (unconditional)

**Theorem 1a.** No existential formula with parameters from H₀ = ℂ(t)^h defines Z[t] in H₀. Consequently, for every existential formula ψ(x,u) (with constants from ℂ allowed), there is a finite extension K of ℂ(t) inside H₀ with ψ(K,t) ≠ Z[t].

*Proof.* Suppose ψ(x, t, c̄) defines Z[t] in H₀ (c̄ ∈ H₀). Given an existential sentence θ(T) of the language of rings with a constant T, form θ* := ∃z̄ (⋀ ψ(z_i, t, c̄) ∧ θ′(z̄, t)), where θ′ is the matrix of θ. Then Z[T] ⊨ θ ⇔ H₀ ⊨ θ* (T ↦ t is an isomorphism Z[T] ≅ Z[t]) ⇔ ℂ((t)) ⊨ θ* (Lemma 1.1). Each c_i ∈ H₀ is algebraic and separable over ℂ(t). It is the unique root of its minimal polynomial m_i in a small t-adic ball around a truncation a_i ∈ ℂ[t]. The ball condition (y − a_i)/t^N ∈ ℂ[[t]] is existential with parameter t, by the Hensel definition x ∈ ℂ[[t]] ⇔ ∃y y² = 1 + t x². So θ* is equivalent in ℂ((t)) to an existential sentence whose only parameters are t and the finitely many complex numbers occurring in the coefficients of the m_i, the a_i and ψ. These generate a finitely generated subfield F₀ ⊂ ℂ, which we fix with a computable presentation. The map θ ↦ θ* is computable. The existential theory of Z[T] with T named is undecidable, since it contains H10(Z) (DPRM). The theory of ℂ((t)) with constants for t and for F₀ is decidable by Ax–Kochen–Ershov. It is determined by the theory of the residue field ℂ with constants for F₀ (ACF₀ with the diagram of F₀, decidable by quantifier elimination) and by the value group Z with v(t) = 1 (Presburger). Contradiction.

For the second sentence: if ψ(K,t) = Z[t] for every finite K ⊂ H₀ containing ℂ(t), then ψ(H₀,t) = ⋃_K ψ(K,t) = Z[t], because witnesses lie in a finite level and Z[t] ⊆ ψ(K,t) for all K. That contradicts the first part. ∎

**Remark.** Goel's Theorem A is uniform over all constant fields of characteristic p but depends on a genus bound, through the Riemann–Hurwitz counting (2D + 2g − 2 ramification points). Theorem 1a shows that in characteristic 0 this dependence is forced: whatever existential definition of Z[t] in ℂ(t) may exist, it cannot remain correct on all curves over ℂ that are unramified over t = 0 at a point. Any characteristic-0 proof for ℂ(t) must use global information on the curve, as Goel's counting does.

### 1.3 Characteristic p

**Theorem 1b.** Let H_p = F_q(t)^h. If F_p[t] is existentially definable in H_p with parameters, then Th_∃(F_q((t)), t) is undecidable. In particular this holds if some existential ψ(x,u) satisfies ψ(K,t) = F_p[t] for every finite subextension F_q(t) ⊆ K ⊂ H_p.

*Proof.* As in 1a. The existential theory of F_p[T] with T named is undecidable (Denef 1979). Parameters from H_p are eliminated in the same way. For p odd the valuation ring is defined by x ∈ F_q[[t]] ⇔ ∃y y² = 1 + t x². For p = 2 use ∃y y² + y = t x², by Hensel's lemma; for v(x) < 0 the right side has odd negative valuation, which y² + y cannot have. Every finite K ⊂ H_p has constant field F_q, since the residue field of H_p is F_q. The directed-union step is as before. ∎

**Corollary 1c.** Assume the form of resolution of singularities in characteristic p used by Denef–Schoutens, who prove under it that the existential theory of F_q[[t]] with t is decidable. Then the existential theory of F_q((t)) with t is decidable too (write field elements as quotients), and there is no existential formula defining F_p[t] in all finite subextensions of F_q(t)^h. Goel's genus dependence cannot be removed. Without the hypothesis: **either H10(F_q((t)), Z[t]) is undecidable, or no genus-uniform version of Goel's Theorem A exists** (even along the countable tower H_p).

This puts the F_q((t)) question in a sharper form. Goel's method settles every finite level of H_p, but each level needs its own formula φ_{p,g}. Deciding F_q((t)) with t is equivalent, as far as this route goes, to uniformity in g along H_p.

## 2. Constant fields and parameter-free H10 in characteristic p

For a field L of characteristic p let k₀ be the algebraic closure of F_p in L and S(k₀) = {n ≥ 1 : F_{p^n} ⊆ k₀}. Here k₀ is perfect, so L/k₀ is regular.

**Theorem 2.** If k₀ is infinite, then Th_∃(L) = Th_∃(k₀) and Th_∃(k₀) ≡_T S(k₀).

*Proof.* (⊇) k₀ ⊆ L. (⊆) Let V be an affine F_p-variety with a point x ∈ V(L). Let W be the k₀-locus of x, an irreducible k₀-subvariety of V with function field k₀(x) ⊆ L. Since L/k₀ is regular, so is k₀(x)/k₀, and W is geometrically integral. W is defined over a finite field F_{p^m} ⊆ k₀ and is geometrically integral there. Since k₀ is infinite, S(k₀) is infinite and closed under lcm, so it contains arbitrarily large multiples N of m. By Lang–Weil, W(F_{p^N}) ≠ ∅ for all large N. Hence V(k₀) ≠ ∅.

(S ≤ Th_∃) n ∈ S ⇔ k₀ ⊨ ∃x f_n(x) = 0, for a computable irreducible f_n ∈ F_p[X] of degree n.

(Th_∃ ≤ S) Decide V(k₀) ≠ ∅ by recursion on dim V. Compute the irreducible components of V over F̄_p and the field of definition F_{p^{m_W}} of each. If some W has m_W ∈ S, then W is a geometrically integral variety over a subfield of k₀, and the Lang–Weil argument above gives V(k₀) ≠ ∅. Otherwise every k₀-point x lies on a component W with σW ≠ W for some σ ∈ Gal(F̄_p/k₀), so x ∈ W ∩ σW. The union Z of all W ∩ W′ over pairs of distinct components is defined over F_p, has smaller dimension and contains every k₀-point of V. Recurse on Z. In dimension 0, a closed point with residue field F_{p^d} gives a k₀-point iff d ∈ S. ∎

**Corollaries.**
- (2′) For every L ⊇ F̄_p (for example every function field, of any transcendence degree, over F̄_p, and F̄_p((t))), plain H10(L) = H10(F̄_p) is decidable. By Goel's Theorem D, for L finitely generated over F̄_p and u ∈ L transcendental, Th_∃(L, u) is Σ⁰₁-complete. The many-one reduction from the existential theory of F_p[T] is Goel's, and membership in Σ⁰₁ holds because L is computable. **One parameter makes the whole difference.** The trick u^q ≠ u of Goel's Cor. B has no substitute, and none can exist.
- For every set A of natural numbers, let k₀ be the union of the F_{p^{n!}} together with the F_{p^{ℓ}} for primes ℓ ∈ A. Then S(k₀) ≡_T A, and for any geometrically integral curve C over F_p, plain H10(k₀(C)) ≡_T A.
- (2″) An existential sentence true in L^perf = ⋃ L^{1/p^n} holds in some L^{1/p^n}, which is isomorphic to L via x ↦ x^{p^n}. Hence Th_∃(L^perf) = Th_∃(L). With Goel's Cor. B, the perfect closure of every infinite finitely generated field of characteristic p has undecidable plain H10. This includes K^perf for global function fields K of positive genus.

So for parameter-free H10 in characteristic p the remaining territory is exactly: **finite constant field and L not finitely generated, not a perfect closure of one.** Examples are F_q(t)^h (§1), F_q((t)) (plain: decidable, Anscombe–Fehm), the Carlitz cyclotomic tower, and other algebraic towers of unbounded genus.

## 3. A power-orbit criterion valid in every characteristic

For a field K let O_K = {(a,b) ∈ K² : b = a^n for some n ∈ ℕ}.

**Theorem 3.** Let u, v ∈ K^× be multiplicatively independent (u^i v^j = 1 only for i = j = 0). Suppose ψ(a,b) is an existential formula with parameters such that ψ(a,b) ⇔ (a,b) ∈ O_K for all b ∈ K and all a ∈ B := {u, v, uv} ∪ {u^n v : n ≥ 0}. Then (ℕ, +, ×) is positive-existentially interpretable in K with these parameters, and Th_∃(K, parameters) is Σ⁰₁-hard.

*Proof.* Represent n by u^n; this is injective. Addition corresponds to multiplication. Define
Sq(x,z) := ψ(u,x) ∧ ψ(u,z) ∧ ∃y [ψ(v,y) ∧ ψ(uv, xy) ∧ ψ(xv, zy)].
Let x = u^n. From ψ(v,y), y = v^k. From ψ(uv,xy), u^n v^k = (uv)^m, so n = m = k by independence; thus y = v^n. From ψ(xv, zy) and z = u^l: u^l v^n = (u^n v)^j = u^{nj} v^j, so j = n and l = n². Conversely the true values satisfy Sq. All bases used lie in B. Multiplication: z = u^{mn} iff ψ(u,z) ∧ ∃a,b,w [Sq(x,a) ∧ Sq(y,b) ∧ Sq(xy,w) ∧ w = a b z²], since (m+n)² = m² + n² + 2mn and z ↦ z² is injective on u^ℕ. DPRM converts every Diophantine equation over ℕ into an existential sentence over K, preserving truth both ways. ∎

**Consequences (3′).**
- In ℂ(t) take (u,v) = (t, t+1). If the orbit relation is existentially definable with parameters on these bases, then H10(ℂ(t)) with those parameters is undecidable. By Theorem 1a's argument (Ax–Kochen–Ershov for ℂ((t))), the orbit relation on B is **not** existentially definable in ℂ((t)) or in ℂ(t)^h. So, as with Z[t], any definition in ℂ(t) must fail on some finite extension inside ℂ(t)^h.
- In Q^ab take (2,3). An existential definition of O on ⟨2,3⟩ would make H10(Q^ab) undecidable. Under the local–global hypothesis LGP_ab of the earlier package LocalGlobalTransferForHilbertTenthOverQab, together with uniform local decidability, H10(Q^ab) is decidable, so no such definition exists there.
- In every number field (Z Diophantine: Bhargava–Burungale, arXiv:2612.08971, with Alpöge et al.) and in every global function field (Goel, Thm C), O_K is computably enumerable, hence Diophantine with parameters. The criterion is consistent with all known cases.
- Goel's directed Frobenius relation D_u(U,a,b) (b = a^{p^j} with j synchronized to U = u^{p^j}) is the characteristic-p analogue. Frobenius exponents compose additively, which is why Goel and Fehm read integers off orders at admissible points and use the Pasten–Pheidas–Vidaux arithmetic, rather than Theorem 3.

## 4. Geometric reformulations

An F_q(C)-point of an affine F_p-variety V is the same thing as a rational map C ⇢ V defined over F_q. Constant maps correspond to F_q-points.

**Theorem 4a.** For every smooth projective geometrically integral curve C over F_q, the problem "given V (integer equations), is there a rational map C ⇢ V over F_q?" is Σ⁰₁-complete. Since V(F_q) ≠ ∅ is decidable, existence of a **nonconstant** rational map C ⇢ V from a fixed curve is undecidable. *Proof:* this is plain H10(F_q(C)), undecidable by Goel's Cor. B; for C = P¹ by Fehm (arXiv:2612.11560). It is Σ⁰₁ because F_q(C) is computable. ∎

For C = P¹ over F_p: genus-0 curves over finite fields have rational points and are rational. So with the criterion of the earlier package PlainHilbertTenthOverFiniteFieldFunctionFields (a system is solvable in F_p(t) iff it has an F_p-point or contains a geometrically integral F_p-curve of geometric genus 0), **it is undecidable whether an affine F_p-variety without F_p-points contains a geometrically integral F_p-curve of geometric genus 0.** That package's first open question is thereby answered negatively.

**Theorem 4b.** Let k be algebraically closed of characteristic p, C/k a curve, t: C → P¹ nonconstant. Given an F_p-morphism π: V → A¹, the question whether a rational map s: C ⇢ V over k with π∘s = t exists is undecidable, and Σ⁰₁-complete for k = F̄_p. *Proof:* such s are exactly the k(C)-points of the fibre V_t, a system with coefficients in Z[t]. Apply Goel's Thm D. ∎

Over ℂ with C = P¹ and t the identity, the same question asks for rational sections of V → A¹. This is H10(ℂ(t), Z[t]), which is open. For rationally connected generic fibre the answer is always yes (Graber–Harris–Starr). The curve layer (fibres of dimension ≤ 1) reduces to Picard numbers of elliptic surfaces (earlier package HilbertTenthForCurvesOverCtAndPicardNumbers).

## 5. A function-field Mazur-type property fails

Mazur's conjecture on the topology of rational points implies that Z is not Diophantine in Q (Cornelissen–Zahidi). With Bhargava–Burungale (arXiv:2611.16130) it is therefore false over Q. Here is the function-field analogue.

**Theorem 5.** Let L be the function field of a curve over a field k₀ of characteristic p, or a finitely generated field of characteristic p. Let w be a discrete valuation of L trivial on the algebraic constants. Then there is an infinite set D ⊂ L, existentially definable with one parameter, that is uniformly discrete and closed in the completion L_w. In particular the property "every infinite set existentially definable with parameters has a non-isolated point in L_w" fails.

*Proof.* Choose u ∈ L with w(u) < 0 (Riemann–Roch, or any element with a pole along w). Then u is transcendental over F_p, and D = F_p[u] is existentially definable with parameter u (Goel, Thms A and D). For P ≠ Q in F_p[T] of difference degree d, the leading term dominates: w(P(u) − Q(u)) = d·w(u) ≤ 0, so |P(u) − Q(u)|_w ≥ 1. A uniformly discrete subset of a complete metric space is closed. ∎

In ℂ(t) the analogous statement for Z[u] would follow from, and is open together with, H10(ℂ(t), Z[t]). We do not attempt the Cornelissen–Zahidi passage from Diophantine sets to closures of point sets of varieties.

## 6. Which of Goel's ingredients survive in characteristic 0

| Ingredient (Goel §§3–6) | Characteristic 0 |
|---|---|
| Local exclusion half of the pole tests | Survives for the quadratic test of shape c z² = f_{ε₁}(X) f_{ε₂}(Y), f_ε(X) = (1+ε²)X⁴ + X + 1 (Goel's p = 3 test). The valuation argument uses only v(ε) < 0 odd and is characteristic-free (Lemma 6.1) |
| Existence half (witnesses in F_p(u) from Selmer and Tate–Shafarevich arithmetic of isotrivial Jacobians over finite fields) | No counterpart; see Lemma 6.2 |
| Daans's genus-g Frobenius test | No Frobenius. The replacement target is the orbit relation O (Theorem 3), whose definability in ℂ(t) is open |
| Riemann–Hurwitz counting | Survives, better: tame ramification, and fibres over roots of unity μ_M replace F_Q-points (Goel already uses μ_M in §5.3) |
| Bertini / base change to curves | Survives |
| Genus-uniform version | Impossible (Theorem 1a) |

**Lemma 6.1.** Let K_v be a discretely valued field (any characteristic), ε₁, ε₂ of negative odd valuation, and suppose c z² = f_{ε₁}(X) f_{ε₂}(Y) with z ≠ 0. Then v(c) is even. *Proof.* If v(X) = n < 0, the term (1+ε²)X⁴ has valuation 2v(ε) + 4n, strictly below n and 0, so it dominates. If n = 0, the minimum valuation 2v(ε) is attained only by the leading term. If n > 0, the leading valuation 2v(ε) + 4n is odd + even ≠ 0 and X + 1 is a unit; the minimum is unique and even in each case. f(0) = 1. So v(f_ε(X)) is even, and v(c) = v(RHS) − 2v(z) is even. ∎

**Lemma 6.2.** Let E/ℂ be an elliptic curve and D ∈ ℂ[u] squarefree of degree ≥ 6, very general. Then the quadratic twist E^D(ℂ(u)) is finite. *Proof.* Points of E^D over ℂ(u) correspond to morphisms H_D → E anti-invariant under the hyperelliptic involution, where H_D: y² = D(u). Modulo torsion these form Hom(J(H_D), E) (the involution acts by −1 on J(H_D)). For very general D, End J(H_D) = Z (Zarhin, for Galois group S_n, transported to ℂ). So J(H_D) is simple of dimension ≥ 2 and Hom(J(H_D), E) = 0. ∎

Over F_q(u) the same twists often have positive rank or nontrivial Selmer classes, which is what supplies Fehm's witnesses. Lemma 6.2 does not show that every characteristic-0 pole predicate fails. It shows that the specific existence mechanism does not transfer. This is an obstruction, not an impossibility theorem.

**The abc comparison.** Mason–Stothers abc holds in every function field, up to the Frobenius-depth factor in characteristic p (earlier package MasonStothersWorldFunctionFieldComparison, row 1). Goel's Depth predicate (Prop. 4.2, x ∈ K^{p^d}) measures the same Frobenius depth. Goel's theorem confirms in the strongest form the earlier observation that abc does not imply decidability: every global function field satisfies abc and is Σ⁰₁-complete with DPRM. F̄_p(t) is C₁ (Tsen) with algebraically closed constants, so it lacks the order, norm-form and constant-arithmetic channels, and it is still undecidable with t through the Frobenius channel alone. Hence the obstruction for ℂ(t) is precisely the missing Frobenius channel, and Theorem 3 names the characteristic-free target. Whether a Frobenius-free proof exists for any global function field (an analogue of the elliptic-curve routes over number fields) is left open; we do not analyse the internals of the number-field proofs here.

**Goel's other Hexagon papers.** Goel (hexagon:2612.00955) proves decidability of multiple reachability for diagonalizable maps (effective Subspace theorem). Single orbit instances "∃n b = a^n" are decidable in ℂ(t), Q and F_q(t) by height or degree comparison. Theorem 3 shows that existential definability of the orbit graph, not decidability of instances, is what makes H10 undecidable. In number fields and global function fields the orbit graph is Diophantine, so decidable reachability coexists with Σ⁰₁-complete H10. In characteristic p the Subspace theorem fails because of Frobenius (zero sets of linear recurrences are p-automatic, Derksen). That is the same Frobenius phenomenon Goel's Daans test exploits in hexagon:2612.04094.

## 7. Effect on earlier entries of this repository

| Earlier entry | Change |
|---|---|
| HilbertTenthOverFieldsLaws, open question 5 (plain H10 of F_p(t)) | **Closed**: undecidable (Fehm, arXiv:2612.11560). Every infinite finitely generated field of char p is undecidable (Goel, Cor. B) |
| PlainHilbertTenthOverFiniteFieldFunctionFields, "plain H10(F_p(t)) open", open question 1 | **Closed** negatively; Theorem 4a gives the geometric form |
| HilbertTenthOverPerfectClosuresAndGenusZeroTowers, open question 1 (K^perf, genus ≥ 1) | **Closed** for plain H10: undecidable (2″ + Goel) |
| same, open question 2 (parameter-free F̄_p(t), F̄_p(t)^perf) | **Closed**: decidable (Theorem 2); the obstruction noted there is in fact total |
| same, open question 5 (trdeg-1 field, not genus-zero, not separably closed, decidable with a parameter) | Conditional answer: F_q(t)^h, under resolution (Corollary 1c) |
| PointlessCurvesAndPerfectClosuresInHilbertTenth, Result 4 and open question 1 (field part) | H10_Z(K) undecidable for K = F_p(X) pointless of genus ≥ 2 (Goel), so H10(K^perf; K^perf) is undecidable; the ring case (Result 6) stays open |
| GlobalFunctionFieldDPRMAndBilinearFeasibility, Theorems 1–2 | Now hold for **every** global function field (Goel Thm C replaces Pasten–Vidaux; F_q[t] = F_q-span of F_p[t] is Diophantine with t); open question 3 (q ≡ 1 mod 4) closed |
| same, Theorem 3 ("constant field is the lever: finite vs algebraically closed") | **Corrected**: F̄_p(C) with t is Σ⁰₁-complete (Goel Thm D). The dividing line is the characteristic together with the parameter, not finiteness of constants. Also "existential theory of ℂ(t)" there should read "with coefficients in Z[t]"; plain H10(ℂ(t)) is decidable (HilbertTenthResidueCores, row 4) |
| ExistentialValuationsAndFunctionFieldHilbertTenthTrichotomy, tier A | The thesis "decidability in tier A is forced by algebraically closed constants" holds in characteristic 0 only; in characteristic p tier A is undecidable with a parameter |
| MasonStothersWorldFunctionFieldComparison, row 2 table | Add: every function field of char p with a parameter, including over F̄_p; ℂ(t) (row 5) stays open |
| HilbertTenthOverFieldsLaws, open question 4 (Q^ab); LocalGlobalTransferForHilbertTenthOverQab | Unchanged; Theorem 3 gives one more sufficient criterion |
| KroneckerWeberFunctionFieldsAndAbelianSurfaceManinCrossover, Theorem 1 (plain H10(F^ab) decidable) | Consistent; it is the case k₀ = F̄_p of Theorem 2 |

## 8. Doubtful or unverified points in the source

- The existence half of Goel's pole predicate (Prop. 3.1(2)) rests on the five constructions in Fehm's companion repository ([11] in Goel), which is not a refereed publication. An earlier package here (HilbertTenthOverPerfectClosuresAndGenusZeroTowers) records that Fehm describes it as AI-generated and Lean-verified only for p = 3. We did not re-verify it.
- Goel's Lean scope (footnote 2) excludes the curve case of Theorem A, Theorem C and all undecidability statements.
- We checked the counting in Lemma 4.1: the number of unramified points in f⁻¹(Y) is at least mD − 2(2D + 2g − 2) ≥ (m − 4 − 4g)D, and the number of ramified points is at most 2D + 2g − 2 ≤ (2 + 2g)D. We also checked the conjunction trick in Cor. 6.6(2) and the endomorphism-stability argument of Thm 6.4. We found no gap in these.

## Open questions

1. Is there an existential definition of Z[t] in ℂ(t) with parameter t? By Theorem 1a it would have to fail on some curve over ℂ unramified over t = 0, so it must use global geometry. Weaker target: the orbit relation O on ⟨t, t+1⟩ (Theorem 3).
2. Is Th_∃(F_q((t)), t) decidable unconditionally? (The genus-uniform route is closed: F_p[t] is not existentially definable in F_q(t)^h, by the henselian obstruction in *DefinabilityBeyondFinitelyGeneratedFieldsAfterGoel*; any undecidability proof must avoid a definable discrete copy of F_p[t].)
3. Plain H10 for algebraic towers of unbounded genus with finite constants: the Carlitz cyclotomic field ⋃_M F_q(t)(Λ_M), the maximal extension of F_q(t) split completely at a place, and F_q(t)^h without parameters.
4. A characteristic-0 existence mechanism for pole predicates, given that quadratic twists over ℂ(u) generically have rank 0 (Lemma 6.2).
5. Is there a single existential formula working for infinitely many p (uniformity in the characteristic)?
6. Does F̄_p(t) with t have the DPRM property (Diophantine with parameters = c.e.)? This needs an existential coding of F̄_p[t] by F_p[t]-data.
7. A Frobenius-free undecidability proof for some global function field.

## Credits

- D. Goel, *Hilbert's tenth problem is undecidable for every function field of positive characteristic*, hexagon:2612.04094 (Zenodo doi:10.5281/zenodo.25387919): Theorems A, A′, C, D, Corollary B, the Depth predicate and the directed Frobenius relation used throughout.
- D. Goel, hexagon:2612.00955 and hexagon:2612.00876 (reachability and effective Subspace / Siegel).
- A. Fehm, *Existential definability in F_p(t)*, arXiv:2612.11560, and its companion repository; N. Daans, arXiv:2509.02290; H. Pasten and X. Vidaux, arXiv:2611.31218; H. Pasten, T. Pheidas and X. Vidaux (Invent. Math. 2014); J. Denef (F_p[T], 1979); J. Demeyer (Invent. Math. 2007).
- J. Denef and H. Schoutens (existential theory of F_q[[t]] under resolution); S. Anscombe and A. Fehm (existential theory of equicharacteristic henselian fields); J. Ax, S. Kochen, Yu. Ershov; M. Artin and D. Popescu (approximation).
- S. Lang and A. Weil; M. Fried and M. Jarden (*Field Arithmetic*); C. Tsen; Yu. Zarhin (endomorphisms of hyperelliptic Jacobians); T. Graber, J. Harris and J. Starr; H. Derksen (Skolem–Mahler–Lech in characteristic p); R. C. Mason and W. W. Stothers.
- G. Cornelissen and K. Zahidi (Mazur's conjecture and Diophantine sets); M. Bhargava and A. Burungale (arXiv:2611.16130, arXiv:2612.08971) and L. Alpöge et al. (Z Diophantine in Q and in every number field); Y. Matiyasevich, J. Robinson, M. Davis, H. Putnam (DPRM).
- Earlier packages of this repository named in §7.
