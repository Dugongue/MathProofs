# Entire solutions in families of affine surfaces: proofs

Status: written proof, not independently audited.

## 0. Setting

K = Q̄(z). A system with candidate component X → A¹ whose generic fibre S = X_K is a smooth, geometrically irreducible affine surface over K; S̄ = S ×_K K̄; κ̄ = κ̄(S̄) is the logarithmic Kodaira dimension (Iitaka). An entire solution is a holomorphic section of X(C) → C. B is a finite set of bad values of z, enlarged as needed. We use the companion package LocalGlobalPrincipleAlongFibredTowers (cited as [T]) and the repository package EntireSolutionsInSprayFibredFamilies (cited as [S]; its Theorem A, Proposition B, Theorem C).

## 1. Two corrections to the starting picture

**1.1. P² minus four general lines has κ̄ = 2.** With D the four lines, K_{P²} + D = −3H + 4H = H is ample, so κ̄ = 2 (log general type). It is not M_{0,5}. M_{0,5} ≅ (P¹ ∖ {0, 1, ∞})² minus the diagonal; in affine coordinates this is A² minus x = 0, x = 1, y = 0, y = 1, x = y, so it is P² minus six lines: the complete quadrilateral through four general points, together with the line at infinity. P² minus four general lines is not hyperbolic: by Green (Trans. AMS 169, 1972) its entire curves lie in the three diagonal lines, each ≅ C*.

**1.2. Every arrangement complement is already decided.** Let ℓ_1, …, ℓ_n (n ≥ 3, spanning) be linear forms over K̄ whose zero lines form a Gal(K̄/K)-stable arrangement 𝒜 ⊂ P²_K. The map x ↦ (ℓ_1(x) : … : ℓ_n(x)) embeds P² ∖ 𝒜 as a closed subvariety of the torus G_m^n / G_m (the image is the linear subspace spanned by the image of P², intersected with the torus). The Galois action permutes the coordinates, so this is a closed subvariety of a twisted K-torus. The repository package EntirePointsOnSubvarietiesOfTwistedTori (Theorem 5.1) decides existence of entire points on closed subvarieties of K-tori of any twist. **So systems whose generic fibre is P² minus any (moving) line arrangement with at least three lines in general position are decidable.** The same holds for every surface S that embeds as a closed subvariety of a K-torus. Fewer lines: P² minus ≤ 2 lines is A² or A¹ × C*, which is spray-fibred and decided by [S].

## 2. A¹- and C*-fibred surfaces

**2.1. The fibration is defined over K in the cases that matter.** Suppose S̄ has a fibration φ̄ : S̄ → Γ̄ onto a curve, whose general fibre is A¹ (an A¹-fibration) or C* (a C*-fibration), and suppose φ̄ is Gal(K̄/K)-invariant up to automorphisms of the base. Then φ̄ descends to φ : S → Γ over K (Galois descent of the subring φ̄*K̄[Γ̄] ⊂ K̄[S̄]). Two cases where this holds automatically:

- κ̄ = −∞ and the Makar-Limanov invariant ML(S̄) ≠ K̄. By Miyanishi–Sugie and Fujita, S̄ is A¹-ruled. If ML(S̄) ≠ K̄, the A¹-fibration is unique: it is Spec of ML(S̄), which is Galois-stable.
- κ̄ = 1. By Kawamata's structure theorem, the logarithmic Iitaka fibration is a C*-fibration. An affine surface contains no complete curves, so its general fibre, an affine curve with κ̄ = 0, is C*. This fibration is defined by the log pluricanonical systems, so it is defined over K.

Spreading out gives X → Y → A¹, with Y a family of affine curves whose generic fibre is Γ. The generic fibre of X → Y over the function field of Y is a form of A¹ or of G_m, so it is A¹ or a conic minus a degree-2 divisor. Hence X → Y is Oka-type off a closed E ⊂ Y ([T], Definition 3.1, Example (a)). The horizontal components E_1, …, E_r of E correspond to the closed points of Γ over which φ has a degenerate fibre (multiple, split, or with A¹-components), or over which it is not locally trivial. Each E_i has a *lifting set* M_i ⊂ N₊. This is the set of crossing orders k for which a crossing germ of a base section, at a general point of E_i, lifts to X (Lemma 4.2 of [T] computes it in the classical case). Its *Campana multiplicity* is μ_i = min M_i. Points of Γ̄ ∖ φ(S̄) and points at infinity of Γ̄ are *punctures*, with μ = ∞.

**Theorem 2.2 (classical case).** Suppose every E_i has classical multiplicity ([T], Definition 4.1), and hypothesis (P) of [T] holds. This includes the case where the base Γ is A¹_K or a split C*_K. Then entire solvability is decidable. When every root cover Y'_e of [T], Theorem 4.3, is spray-fibred, the answer is the local germ test at finitely many points (Proposition B of [S]). When some Y'_e is hyperbolic, the proof uses the uniformity sketch, Lemma 3.6 of [T].

*Proof.* [T], Corollary 4.4. Y has fibre dimension one. Sections lying over E are sections of p⁻¹(E), a system of fibre dimension ≤ 1, which is decided by the repository package UnconditionalPolynomialSectionsOfCurveFamilies. ∎

**Theorem 2.3 (hyperbolic Campana base with a split triple).** Let Γ have genus 0, embedded in P¹_K. Suppose there are three K-rational points a_1, a_2, a_3 of P¹_K, each a puncture or some E_i, with Σ_{j=1}^{3} 1/μ_j < 1. Then the base coordinate y ∘ s of every entire solution (s, s̃) with s(C) ⊄ E is a rational function of z of computably bounded degree. Hence entire solvability is decidable (using [T], Lemma 3.6, sketched).

*Proof.* Choose a Möbius transformation φ ∈ PGL_2(K) with φ(a_1, a_2, a_3) = (0, 1, ∞), and let w = φ(y ∘ s). Then w is meromorphic on C. Let S ⊂ P¹_z be the finite set made of ∞, B, the zeros and poles of the coefficients of φ, and the points where two of the a_j collide. Outside S, a zero of w (resp. of w − 1, a pole of w) is a crossing of s with a_1 (resp. a_2, a_3). Its order is the crossing order, so it is ≥ μ_j when a_j is some E_i, and there is no such point when a_j is a puncture.

If w is transcendental: let N̄(r, c) count distinct c-points. For c ∈ {0, 1, ∞} with multiplicity μ_c outside S,
N̄(r, c) ≤ (1/μ_c) N(r, c) + O(log r) ≤ (1/μ_c) T(r, w) + O(log r).
Nevanlinna's second main theorem, T(r, w) ≤ Σ_{c} N̄(r, c) + S(r, w), gives (1 − Σ 1/μ_c) T(r, w) ≤ O(log r) + S(r, w). For transcendental w, log r = o(T(r, w)) and S(r, w) = o(T(r, w)) outside a set of finite measure. This is a contradiction. (This is Nevanlinna's theorem on totally ramified values, with finitely many exceptional points allowed.)

If w is rational of degree n ≥ 1: by Riemann–Hurwitz for w : P¹ → P¹, Σ_{c ∈ {0,1,∞}} (n − #w⁻¹(c)) ≤ 2n − 2. Also #w⁻¹(c) ≤ |S| + n/μ_c. Hence n(1 − Σ 1/μ_c) ≤ 3|S| − 2, which bounds n. Then y ∘ s = φ⁻¹(w) has degree ≤ n + deg φ.

The sections of Y whose coordinate has bounded degree form a constructible family. [T], Theorem 3.2 and Lemma 3.6, decide which of them lift. ∎

If Γ is hyperbolic as a curve (genus ≥ 1, or genus 0 with ≥ 3 punctures), the base sections are polynomial of computably bounded degree with no extra hypothesis (UnconditionalPolynomialSectionsOfCurveFamilies, Theorem 3.1). The same conclusion follows.

**2.4. What is left among A¹- and C*-fibred surfaces.** Theorems 2.2 and 2.3 leave three cases:
(a) a non-classical lifting set together with a Campana base that has no hyperbolic split triple. This covers non-hyperbolic Campana bases, and hyperbolic ones whose hyperbolicity needs ≥ 4 points or non-split points. For transcendental base sections, Yamanoi's second main theorem for small functions (Acta Math. 192, 2004) gives the transcendental half for any number of split moving targets. A truncated second main theorem over function fields would be needed for the rational half; we did not check its availability;
(b) twisted C* bases where (P) fails (deg E_i odd, m_i even);
(c) A¹-ruled S̄ with ML(S̄) = K̄ (Gizatullin surfaces) and no K-rational A¹-fibration. Spray-fibred instances (A², Danielewski surfaces xy = p(w), flexible surfaces) are decided by [S]. We did not settle whether every smooth Gizatullin surface family is spray-fibred.

## 3. Worked classes from the target list

**3.1. P² minus a smooth conic Q and a transversal line L (κ̄ = 0).** Take f = Q/L². It is regular on P² ∖ (Q ∪ L), and its values avoid 0 and ∞, so f maps to a split C*. The members λL² − Q of the pencil meet Q ∪ L only at the two points Q ∩ L. For λ ≠ 0, ∞ and λ ≠ λ_0 the member is a smooth conic minus two points, which is C*. The unique singular member at λ_0 (K-rational, being unique) is the pair of tangent lines T_1 ∪ T_2 at the points of Q ∩ L. Its trace is (T_1 ∖ p_1) ∪ (T_2 ∖ p_2): two A¹'s crossing once, both reduced. So f is a C*-fibration with one degenerate fibre, which is reduced; every E_i has classical multiplicity 1. (P) is not needed when all m_i = 1. The base Y is a split C*-family, which is spray-fibred. By [T], Theorem 4.3 (with Y'_e = Y) and Corollary 3.5(i): **a system with this generic fibre has an entire solution iff it has local germs at the finitely many bad points**. Decidable unconditionally. (In affine coordinates this is A² ∖ {xy = 1} with f = xy − 1.) If L is tangent to Q, the complement is A² minus a parabola ≅ A¹ × C*, which is spray-fibred.

**3.2. P² minus a smooth cubic E (κ̄ = 0, log Calabi–Yau).**

*Structure.* Take a flex point p and its tangent line T. The pencil λE + μT³ gives f = T³/E : P² ∖ E → A¹. Its general fibre is a smooth cubic minus one point, which is hyperbolic. Its fibre over 0 is 3·(T ∖ p): a triple A¹. So the base orbifold is (A¹; 3), which is not hyperbolic, and the general fibre is hyperbolic. This is exactly the residual regime of [T], Remark 5.2(iii): hyperbolic fibres over a base with transcendental sections. By Buzzard–Lu (Invent. Math. 139, 2000; Prop. 5.1 of arXiv math/9903193), P² ∖ E is dominable by C², so Zariski-dense entire curves exist.

*Reformulation as a single natural system.* Write E = {F = 0} with F a ternary cubic form over Q̄[z]. A section of P² ∖ E_z over C lifts to an entire triple x = (x_0, x_1, x_2) without common zeros. F(z; x(z)) has no zeros off B, so after rescaling x by a cube root of a unit we get F(z; x) = ∏_{b∈B}(z − b)^{k_b}. Conversely such x gives a section. Common zeros of x are forced into B, because they give zeros of F(x) of order ≥ 3. So **the P²-minus-cubic problem is the problem of representing ∏(z − b)^{k_b} by a smooth cubic form over O(C)**. Off B, this is the family of affine cubic surfaces {F_z = c}, which are the unramified triple covers of P² ∖ E_z (the cubic surface F = w³ minus its hyperplane section at infinity).

**Theorem 3.3 (conditional).** Assume:

(X1) The holomorphic ellipticity of {F = 1} ⊂ C³ for a smooth cubic form F, as proved in S.-Y. Xie, *Elliptic complements of cubic hypersurfaces*, arXiv 2608.02413 (2026, preprint, not checked by us), holds in holomorphic families. That is, for every disc U and holomorphic family (F_z)_{z∈U} of smooth ternary cubic forms, the family {F_z = 1} → U carries fibre-dominating sprays, or subelliptic families of sprays.

Then a system with generic fibre P² minus a smooth cubic has an entire solution iff it has local germs at the finitely many bad points. In particular such systems are decidable.

*Proof.* Fix a choice of k = (k_b). Off B, the family {F_z(x) = ∏(z − b)^{k_b}} is locally isomorphic to {F_z = 1}, by x ↦ c(z)^{1/3}x on small discs. By (X1) it is an elliptic submersion over C ∖ B, or a subelliptic one. In the subelliptic case Forstnerič's theorem still applies, by the remark of arXiv math/0110201 ((F2) in [T]). Its fibres are connected, and it is a C⁰ bundle off finitely many z (Verdier). By Theorem A of [S], or [T] Theorem 2.2 with T = B, it has an entire solution iff it has germs at every b ∈ B.

A germ of the P² ∖ E family at b has a local coprime homogeneous lift x with F(x) = (z − b)^{k}·(unit). Absorbing a local cube root of the unit gives a germ of the k-system with k_b = k. The choices at different b are independent. So the P² ∖ E family has an entire solution iff it has germs at every b, and the germ test is Proposition B of [S]. ∎

*Why (X1) is plausible but unchecked.* According to the abstract and HTML of the preprint, Xie's sprays are built from the 27 lines on the cubic surface {F = w³}, from the conic bundles cut out by planes through each line, and from Hamiltonian flows on the residual conics. These flows are affine-linear ODEs with entire solutions and no division by the discriminant. Over a small disc of smooth members, the 27 lines are 27 holomorphic families and every ingredient is holomorphic in the parameter. So a family version looks routine. The preprint states none, the spanning step chooses pairs of skew lines pointwise, and we have not read the proof. The sprays do *not* obviously descend from {F = 1} to P² ∖ E. The μ_3-action permutes the lines in triples, so no single line is invariant. This is why the reformulation above goes through the cover.

**3.3. Log K3 and other κ̄ = 0 surfaces.** κ̄ = 0 surfaces with a K-rational C*-fibration fall under Theorems 2.2 and 2.3. Closed subvarieties of tori fall under 1.2. P² minus a smooth cubic falls under 3.2, conditionally. We did not go through Fujita's classification of κ̄ = 0 open surfaces to check whether every remaining type has a C*-fibration.

**3.4. κ̄ = 2.** These include P² minus four or more lines, decided by 1.2. In general the only route we see is conditional on the hypothesis

(H_LGT) For X → A¹ with generic fibre of log general type there is a computable proper closed subvariety Z ⊂ X such that every entire section not contained in Z is algebraic over C(z), with computable degree bounds.

This is a function-field Lang–Vojta statement for holomorphic sections. It is not known in general. It is known when the fibres are hyperbolically embedded (Noguchi's extension theorem; see §7 (R2) of [S]) and for arrangement complements (1.2). Under (H_LGT), sections in Z have fibre dimension ≤ 1 and are decided by UnconditionalPolynomialSectionsOfCurveFamilies. Algebraic entire sections are polynomial, and are decided by bounded-degree elimination.

## 4. The table for fibre dimension two

| Generic fibre S̄ | Status for H10 over O(C) |
|---|---|
| Spray-fibred: A², A¹×C*, (C*)², homogeneous, flexible, Danielewski | decidable ([S]) |
| Closed in a (twisted) torus, incl. P² minus ≥ 3 lines (any number, moving) | decidable (1.2, repository torus package) |
| A¹- or C*-fibred over K with classical multiplicities, (P) | decidable (Thm 2.2) |
| A¹- or C*-fibred over K, hyperbolic Campana base with a split triple, or hyperbolic base curve | decidable (Thm 2.3) |
| P² minus smooth conic + line | decidable, local germ test (3.1) |
| P² minus smooth cubic | local germ test, conditional on (X1) (Thm 3.3) |
| κ̄ = 2 in general | conditional on (H_LGT) |
| **Residual** | (i) hyperbolic-fibred surfaces over a non-hyperbolic orbifold base without the conditional input (P² minus cubic without (X1); twisted products C × H with H hyperbolic); (ii) non-classical lifting sets on a non-hyperbolic or non-split Campana base; (iii) twisted C* bases failing (P); (iv) non-flexible Gizatullin surfaces without a K-rational ruling; (v) κ̄ = 0 types not C*-fibred, not toric, not P² minus a cubic (not checked); (vi) κ̄ = 2 without (H_LGT) |

The only general mechanism for undecidability left in fibre dimension two is regime (i) of the residual list: hyperbolic curves varying transcendentally along a transcendental base section. By [S], Corollary 6.7, any undecidability proof must use infinitely many instances where the local–global principle fails. In fibre dimension two such instances can only come from rows (i)–(vi).
