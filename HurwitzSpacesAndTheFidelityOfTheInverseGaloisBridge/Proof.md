# Proofs — Hurwitz spaces and the fidelity of the inverse Galois bridge

Informal, not independently audited. Fidelity notions are those of the foundations package of this series. An enriched problem assigns to an instance a c.e.-presented simplicial set (here a set or a groupoid). A reduction is fidelity n if the n-truncations agree for every instance. Structured versions use a fixed diagram shape (here: a G_ℚ-action), and rational points are the *genuine* fixed points, as opposed to Borel or homotopy-fixed-point data.

## 0. Set-up

Let G be a finite group, K a field of characteristic 0 and B a smooth projective geometrically connected curve of genus 0 over K (B = P¹_K or a conic). A *G-cover of B over K* is a finite morphism f : X → B with X smooth, projective and geometrically connected over K, together with an injective homomorphism G → Aut_B(X) that makes f a Galois cover with group G (generically). The *branch locus* is the reduced divisor of branch points. It is defined over K, i.e. it is a K-rational reduced divisor. Let Reg_{G,n}(B)(K) be the groupoid whose objects are G-covers of B over K with exactly n branch points and whose morphisms are G-equivariant B-isomorphisms. For B = P¹_ℚ these are the regular realisations of G over ℚ(t) with n branch points, with a fixed identification of the Galois group with G. The enriched problem is RIGP: instance (G, n), solution groupoid Reg_{G,n}(P¹)(ℚ). It is c.e.-presented (search over equations).

Over ℚ̄, by the Riemann existence theorem, the G-covers of B_ℚ̄ with branch locus D ⊂ B(ℚ̄), |D| = n, correspond to Nielsen tuples (g_1,…,g_n) ∈ (G∖1)^n with ∏ g_i = 1 and ⟨g_i⟩ = G, modulo simultaneous conjugation by G. Let H^{in}_{G,n}(B) be the coarse Hurwitz space (the inner Hurwitz space) and 𝓗_{G,n}(B) the Hurwitz stack. Then H^{in}(B)(ℂ) → Conf_n(B)(ℂ) is a finite covering space. The automorphism group of a G-cover is its group of G-equivariant deck transformations, which is Z(G).

## 1. The stack bridge and the coarse bridge (Row 1)

**Proposition 1.1.** (a) The groupoid of ℚ-points of the stack is Reg_{G,n}(P¹)(ℚ). (b) If Z(G) = 1, the map Reg_{G,n}(P¹)(ℚ)/≅ → H^{in}_{G,n}(P¹)(ℚ) is a bijection.

*Proof.* (a) is the moduli property. For (b), injectivity: two G-covers over ℚ that become isomorphic over ℚ̄ are related by a G-equivariant isomorphism ψ, and ψ is unique because the automorphism group Z(G) is trivial. For σ ∈ G_ℚ, σ(ψ) is again such an isomorphism, so σ(ψ) = ψ and ψ is defined over ℚ.

Surjectivity: a ℚ-point of the coarse space is the isomorphism class of a G-cover X over ℚ̄ (defined over a number field) with σX ≅ X for all σ. For each σ let φ_σ : X → σX be the unique G-equivariant isomorphism over P¹_ℚ̄. Uniqueness gives the cocycle condition φ_{στ} = σ(φ_τ)∘φ_σ, and φ_σ depends only on σ modulo an open subgroup. Weil descent for quasi-projective varieties gives a model X_0 over ℚ. Since each φ_σ is G-equivariant and lies over P¹, the G-action and the map to P¹_ℚ descend. Geometric connectedness and the branch locus are unchanged.

Effectiveness: both directions are realised by searching over equations, and the forward map (compute the point of the moduli space) is computable. So the reduction is effective, discrete on both sides, and hence fidelity ∞ (parsimonious). ∎

This is the correspondence behind the Fried–Völklein theorem (G with trivial centre is regular over ℚ(t) iff some H^{in}_{G,n} has a rational point), recalled and not opened.

## 2. Strictness: ℤ/2 with two branch points (Row 2)

Let G = ℤ/2 and n = 2. The Nielsen class has a single element (g, g), where g is the involution. So H^{in}_{ℤ/2,2}(P¹) ≅ Conf_2(P¹) = (P¹×P¹∖Δ)/S₂, and its ℚ-points are the ℚ-rational reduced divisors D of degree 2.

**Proposition 2.1.** For every such D, the ℤ/2-covers of P¹_ℚ with branch locus D, up to isomorphism, are in bijection with ℚ*/ℚ*². Each has automorphism group ℤ/2.

*Proof.* After a ℚ-rational change of coordinate we may assume ∞ ∉ D. Then D is the zero set of a separable quadratic f ∈ ℚ[t] (f is irreducible if the two points are conjugate, and splits otherwise). A quadratic extension of ℚ(t) is ℚ(t)(√h) with h ∈ ℚ[t] squarefree, determined up to ℚ(t)*²; it is branched exactly at the zeros of h, together with ∞ when deg h is odd. Branch locus exactly D forces h = c·f with c ∈ ℚ*. Since D ≠ ∅, h is not a constant times a square in ℚ̄(t), so the cover is geometrically connected. As ℤ/2-covers, √(cf) and √(c′f) give isomorphic covers iff cf/(c′f) ∈ ℚ(t)*², i.e. iff c/c′ ∈ ℚ*². The automorphism group is Z(ℤ/2) = ℤ/2 (y ↦ −y). ∎

**Corollary 2.2.** The coarse bridge Reg_{ℤ/2,2}(P¹)(ℚ) → H^{in}_{ℤ/2,2}(P¹)(ℚ) is surjective (fidelity −1). Its fibres are infinite, so it is not a bijection on π₀ (not fidelity 0). Each object has π₁ = ℤ/2 while the target is discrete (not fidelity 1 even on the image). The stack bridge is an equivalence. These are natural instances, not constructed ones, of the strictness of the first rungs.

## 3. Twist invariance (Row 3)

Let C be a smooth conic over ℚ and choose ψ : C_ℚ̄ ≅ P¹_ℚ̄. For σ ∈ G_ℚ put a_σ = ψ∘σ(ψ)^{−1} ∈ PGL₂(ℚ̄), a 1-cocycle. Transport of structure along ψ gives isomorphisms H^{in}_{G,n}(C)_ℚ̄ ≅ H^{in}_{G,n}(P¹)_ℚ̄ (and likewise for stacks). Under this identification, the action of σ on the left corresponds to a_σ∘σ on the right, where PGL₂ acts on the Hurwitz space by moving covers along automorphisms of P¹.

**Proposition 3.1.** (a) H^i_c(H^{in}_{G,n}(C)_ℚ̄, ℚ_ℓ) ≅ H^i_c(H^{in}_{G,n}(P¹)_ℚ̄, ℚ_ℓ) as G_ℚ-modules, for all i. (b) π₀(H^{in}_{G,n}(C)_ℚ̄) ≅ π₀(H^{in}_{G,n}(P¹)_ℚ̄) as G_ℚ-sets. (c) For C = {x²+y²+z²=0} and every prime p ∤ 2|G|, the two Hurwitz schemes over ℤ_(p) (tame covers) have isomorphic special fibres. Hence #H^{in}(C)(𝔽_q) = #H^{in}(P¹)(𝔽_q) for all powers q of such p.

*Proof.* (a), (b): PGL₂ is a connected algebraic group acting algebraically on the Hurwitz space. A connected group acts trivially on ℓ-adic cohomology (each element is joined to the identity by a connected family, and cohomology is locally constant in families) and trivially on the set of geometric components. So a_σ acts trivially and the twisted action equals the untwisted one. (c): C has good reduction at odd p, and a smooth conic over 𝔽_q has a rational point (Chevalley–Warning), so it is ≅ P¹_{𝔽_q}. The tame Hurwitz construction commutes with base change for p ∤ |G|. ∎

So every "truncate, then add structure" invariant is the same for C and P¹: Galois-module cohomology, the Galois set of components, and Frobenius traces. This holds in particular for everything that homological stability provides.

## 4. Separation (Row 4)

Let C = {x² + y² + z² = 0}. Then C(ℝ) = ∅, so C(ℚ) = ∅.

**Lemma 4.1.** For K = ℚ or ℝ, Pic(C_K) maps isomorphically onto 2ℤ under the degree. In particular C has no K-rational divisor of odd degree.
*Proof.* Pic(C_K) ↪ Pic(C_K̄) = ℤ (the kernel is controlled by H¹(K, K̄*) = 0). A K-rational line bundle of degree 1 has h⁰ = 2 by Riemann–Roch, hence a nonzero section, whose divisor would be a K-point. The anticanonical bundle has degree 2. ∎

**Proposition 4.2.** (a) S₃ is realised with exactly 3 branch points over P¹_ℚ, and Reg_{S₃,3}(C)(ℚ) = ∅. (b) ℤ/2 is realised with exactly 2 branch points over P¹_ℚ, and Reg_{ℤ/2,2}(C)(K) = ∅ for K = ℚ and K = ℝ, although H^{in}_{ℤ/2,2}(C)(ℚ) ≠ ∅.

*Proof.* (a) Let F(x) = x³ − 3x − t over ℚ(t). The critical points x = ±1 have critical values t = ∓2, so the degree-3 cover x ↦ x³ − 3x of P¹ is branched exactly at {2, −2, ∞}. The discriminant is 27(4 − t²), not a square in ℚ̄(t). Since F is irreducible, the geometric monodromy group is S₃, and it equals the arithmetic group. So the Galois closure is a regular S₃-cover of P¹_ℚ, branched exactly at those three points. Over C, a G-cover defined over ℚ has a ℚ-rational reduced branch divisor, which would have degree 3. That contradicts Lemma 4.1.
(b) Over P¹, use Proposition 2.1. Over C: let π : X → C be a ℤ/2-cover over K branched exactly at a reduced divisor D of degree 2. The ℤ/2-eigenspace decomposition gives π_*𝒪_X = 𝒪_C ⊕ L^{−1}, and the multiplication L^{−1}⊗L^{−1} → 𝒪_C vanishes exactly on D, so L^{⊗2} ≅ 𝒪(D) and deg L = 1. That contradicts Lemma 4.1. Rational points of the coarse space exist: C ∩ {z = 0} is the reduced degree-2 divisor {(1 : ±i : 0)}, which is ℚ-rational, and over ℚ̄ the cover branched there exists. ∎

*Remark.* In (b) the failure is located in the gerbe 𝓗 → H (the coarse point does not lift), in (a) in the configuration space. Both are detected by real points, i.e. by arithmetic (adelic) data, and by nothing in Proposition 3.1.

## 5. No-go (Row 5)

**Theorem 5.1.** Let Φ be any predicate of (G, n) whose value depends only on the data of Proposition 3.1 for the Hurwitz spaces over P¹: ℓ-adic cohomology as a G_ℚ-module, components as a G_ℚ-set, and Frobenius traces at almost all primes. Suppose Φ is evaluated identically on the conic forms, i.e. Φ is a function of the geometric Hurwitz data with its Galois structure, as any method that never uses rational points of the base must be. Then Φ cannot satisfy "Φ(G,n) ⟺ Reg_{G,n}(B)(ℚ) ≠ ∅" for all bases B. In particular it cannot do so for B = P¹ in a way that extends to C.

*Proof.* By Proposition 3.1 the data agree for B = P¹ and B = C, while by Proposition 4.2 the solvability differs at (S₃, 3) and at (ℤ/2, 2). ∎

*Reading.* A proof of a realisation over ℚ(t) from geometric Hurwitz data must contain a step that fails for the conic. In the rigidity method this step is the use of ℚ-rational branch points: a rational rigid class vector gives a component isomorphic, over ℚ, to (an open part of) the configuration space of P¹, which has rational points. Homological stability (EVW Thm 6.1: b_p stabilises with period D for n ≥ Ap + B under non-splitting; Landesman–Levy Thm 1.4.7: each component has the stable rational homology of Conf_n) is a statement about Proposition 3.1-type data, so by itself it gives no rational points.

## 6. What stability transfers (Row 6)

EVW (1.8.2): #X(𝔽_q) = Σ_j (−1)^j tr(Frob | H^j_{c}(X_{𝔽̄_q}, ℚ_ℓ)). For a Hurwitz scheme X, the left side is the cardinality of the tier-0 solution set of the 𝔽_q(t)-version of the enriched problem. The right side is tier-∞⁺ data (cohomology with Frobenius). So over finite fields the structured top tier determines the cardinality of the bottom tier. This is how stable homology gives Cohen–Lenstra-type averages over 𝔽_q(t), and how H₀ stability gives component counts.

Over ℚ there is no such formula. Rational points are genuine fixed points of an infinite profinite group, and Proposition 4.2 shows that they are not determined by the Galois-structured cohomology. This is a precise sense in which "∞⁺ ⇒ tier-0 counts" is a base-field phenomenon, not a theorem of the hierarchy.

Existence over 𝔽_q for q large needs only tier-0 structured data together with dimension: by Lang–Weil, a Frobenius-fixed geometrically irreducible component has 𝔽_q-points once q is large.

## 7. Tier-0 Galois data (Row 7)

*Branch cycle lemma (Fried; recalled, not opened).* For σ ∈ G_ℚ with cyclotomic character χ(σ), σ maps components of Nielsen type with class vector (C_1,…,C_n) to components with class vector (C_1^{χ(σ)},…,C_n^{χ(σ)}), the branch points being permuted by σ. Hence a ℚ-point forces a G_ℚ-fixed component, which forces the multiset of classes to be stable under all powers prime to |G| (a rational class vector).

*Fried–Völklein and Conway–Parker (recalled, not opened).* For G with trivial centre there are n and a component of H^{in}_{G,n} defined over ℚ. This yields regular realisations over every PAC field of characteristic 0.

Granting these, the tier-0 structured invariant "there is a G_ℚ-fixed component for some n" is constant "yes" on all G with Z(G) = 1. By the conservation principle it separates nothing. Combining with Proposition 1.1: regular IGP for G (Z(G) = 1) holds iff some G_ℚ-fixed component of some H^{in}_{G,n} has a ℚ-point. This is a reformulation, not progress.

## 8. Assessment (Row 8)

- Hierarchy earns: a natural strict ladder (Row 2); an exact placement of the Fried–Völklein bridge (fidelity 1 at stack level, parsimonious at coarse level for Z(G) = 1); and a clean no-go (Row 5) for the class of methods that only see geometric Hurwitz data with Galois structure. That class includes every application of homological stability.
- Hierarchy does not earn: new realisations, or a criterion. The decisive information is the genuine-fixed-point (rational point) question on specific components, i.e. the original problem.
- Most likely weak point: Row 7 rests on recalled statements that we did not open. Rows 1–6 are self-contained modulo Riemann existence, Weil descent and standard facts about ℓ-adic cohomology.
