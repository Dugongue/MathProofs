# Where Mazur's conjecture on the real topology of rational points survives

Status: written proof, not independently audited. Labels: PROVED (proof below, or proved in the cited reference), CONDITIONAL on X, OPEN, FALSE.

## 0. Conventions and the statements

A variety is a reduced separated scheme of finite type over ℚ. For a variety X put

  Z(X) := closure of X(ℚ) in X(ℝ) (Euclidean topology).

- **(M)** Z(X) has finitely many connected components. (Mazur 1992/1995, Conjecture 3; Cornelissen–Zahidi math/0006140, Conjecture 2.1.)
- **(D)** Z(X) is a union of connected components of X(ℝ). (The conclusion of Mazur's Conjecture 1, which assumes X smooth with X(ℚ) Zariski dense.)

By Whitney's theorem X(ℝ) has finitely many connected components, so (D) ⇒ (M).

Bhargava–Burungale (arXiv 2611.16130) proved that ℤ is Diophantine in ℚ. With it, (M) fails for an affine hypersurface (remark after their Cor. 1.2; the implication is Mazur's). The companion package MazurConjectureFailsForSmoothProjectiveVarieties proves that (M) also fails for some smooth projective geometrically integral X₀ with X₀(ℚ) Zariski dense. We quote that result as **Theorem F**. Its dimension d₀ is not determined here. Curves satisfy (M), so d₀ ≥ 2.

## 1. General lemmas

**Lemma 1.1 (images).** Let h: S → T be continuous and A ⊆ S. If the closure of A has k components, then the closure of h(A) has at most k components.

*Proof.* By continuity h(cl A) ⊆ cl h(A), so cl h(A) = cl h(cl A). The set h(cl A) is a union of k connected sets. The closure of a finite union is the union of the closures, and the closure of a connected set is connected. A union of k connected sets has at most k components. ∎

**Lemma 1.2 (unions, closures, components).**
(a) If X = X₁ ∪ … ∪ X_r as sets of closed subvarieties, then Z(X) = ∪ Z(X_i). Hence (M) for every X_i implies (M) for X.
(b) Let Y be the Zariski closure of X(ℚ), with the reduced structure. Then Z(X) = Z(Y), so (M) for X ⇔ (M) for Y.
(c) If (M) fails for X, it fails for some irreducible component Y_i of Y. That Y_i is geometrically integral and Y_i(ℚ) is Zariski dense in it.

*Proof.* (a) and (b) are immediate, because Y(ℝ) is closed in X(ℝ). (c) Apply (a) to the components of Y. The points of Y(ℚ) off the other components are dense in Y_i. A variety with a Zariski-dense set of rational points is geometrically irreducible, since those points lie in every Galois conjugate of a geometric component. ∎

**Lemma 1.3 (products).** Z(X × Y) = Z(X) × Z(Y). If X(ℚ) and Y(ℚ) are nonempty, then (M) holds for X × Y ⇔ it holds for X and for Y. The same equivalence holds for (D).

*Proof.* (X×Y)(ℚ) = X(ℚ) × Y(ℚ), and the closure of a product is the product of the closures. The components of a product of spaces are the products of components. A product of nonempty sets has infinitely many components iff one factor does. For (D): a product of subsets is open and closed iff both factors are, when both are nonempty. ∎

**Lemma 1.4 (Lang–Nishimura, fibre form).** Let g: X' → X be a proper birational morphism with X smooth over ℚ, and let x ∈ X(ℚ). Then g⁻¹(x) has a ℚ-point.

*Proof.* Induct on n = dim X; n = 0 is trivial. Let b: B → X be the blow-up at x, with exceptional divisor F ≅ ℙ^{n−1}. The rational map B ⇢ X' over X is defined at the generic point of F, by the valuative criterion of properness applied to the DVR at that point. It sends that point into g⁻¹(x). So it restricts to a rational map F ⇢ W, where W is the closure of the image, a proper variety inside g⁻¹(x). F has smooth rational points. By the Lang–Nishimura lemma (proved by the same induction: blow up a smooth rational point of the source and pass to the exceptional divisor), W has a ℚ-point. ∎

**Proposition 1.5 ((D) is a birational invariant of smooth projective varieties).** Let X and X' be smooth projective varieties over ℚ that are birational over ℚ. Then (D) holds for X ⇔ it holds for X'.

*Proof.* Resolving the indeterminacy of a birational map reduces this to a birational morphism g: X' → X. X is normal, so g is an isomorphism over an open V ⊆ X with codim(X∖V) ≥ 2. Put E = X' ∖ g⁻¹(V). Let n = dim X.

Two facts about real points will be used.
(i) (X∖V)(ℝ) has dimension ≤ n−2, so it does not disconnect any connected component C of the n-manifold X(ℝ). Also C ∩ V(ℝ) is dense in C.
(ii) E(ℝ) has dimension ≤ n−1, so it is nowhere dense in X'(ℝ).

(D)(X) ⇒ (D)(X'). Put Z = Z(X), a union of components, hence open and closed. g⁻¹(Z) is open and closed and contains X'(ℚ). Let O ⊆ g⁻¹(Z) ∖ E(ℝ) be open and nonempty. Then g(O) is open in X(ℝ) and lies in Z, so it meets X(ℚ). Such a point lies in V, so it lifts uniquely to a point of X'(ℚ) in O. Hence X'(ℚ) is dense in g⁻¹(Z) ∖ E(ℝ). By (ii) that set is dense in g⁻¹(Z). So Z(X') = g⁻¹(Z), which is open and closed.

(D)(X') ⇒ (D)(X). By Lemma 1.4, g(X'(ℚ)) = X(ℚ). X'(ℝ) is compact, so Z(X) = g(Z(X')). Let C' be a component of X'(ℝ) inside Z(X'), and let C be the component of X(ℝ) containing the connected set g(C'). The map g is a homeomorphism from g⁻¹(V)(ℝ) onto V(ℝ). So g(C' ∖ E(ℝ)) is open in V(ℝ). It also equals g(C') ∩ V(ℝ), which is closed in V(ℝ) because g(C') is compact. It is nonempty by (ii). By (i), C ∩ V(ℝ) is connected, so g(C' ∖ E(ℝ)) = C ∩ V(ℝ). Taking closures gives g(C') = C. Hence Z(X) is a union of components. ∎

*Remark 1.6.* We do not know whether (M) itself is a birational invariant. Blowing up a closed point of degree ≥ 2 that has a real geometric point in Z(X) can separate infinitely many arcs of Z(X) that meet at that point, because the exceptional curve has no rational points. This is why the positive results below are stated through (D) wherever possible.

**Proposition 1.7 (Brauer–Manin varieties; observed by Mazur 1995).** Let X be smooth projective over ℚ with Br X / Br₀ X finite. Suppose X(ℚ) is dense in X(𝔸)^{Br}. Then (D) holds.

*Proof.* Choose representatives α₁, …, α_r. Each evaluation X(ℚ_v) → Br ℚ_v is locally constant. There is a finite set T of primes outside which X has a smooth projective model over ℤ_p to which every α_i extends. For p ∉ T, evaluation factors through Br ℤ_p = 0. Hence X(𝔸)^{Br} = A_T × ∏_{p∉T∪{∞}} X(ℚ_p), where A_T ⊆ ∏_{v∈T∪{∞}} X(ℚ_v) is open and closed, and compact because X is proper. Its projection P_∞ to X(ℝ) is open (projections are open) and compact, hence closed. So P_∞ is a union of components. X(ℚ) ⊆ X(𝔸)^{Br}, and X(ℚ) is dense there by hypothesis, so Z(X) = P_∞. (If X(𝔸)^{Br} = ∅ then X(ℚ) = ∅.) ∎

## 2. Classes where finiteness is a theorem

**Theorem 2.1 (dimension ≤ 1; Mazur, see CZ Example 2.2(a)).** (M) holds for every variety of dimension ≤ 1.

*Proof.* By Lemma 1.2 we may take X a geometrically integral curve with X(ℚ) infinite. Let ν: X̃ → X be the normalisation and X̄ the smooth projective model. Points of X(ℚ) outside ν(X̃(ℚ)) are finitely many (the non-normal locus is finite). Write U ⊆ X̄ for the open set where X̄ ⇢ X is defined; X̄ ∖ U is finite.

- If genus ≥ 2, X̄(ℚ) is finite (Faltings).
- If genus 0, X̄ ≅ ℙ¹ and X̄(ℚ) is dense in the circle X̄(ℝ).
- If genus 1, X̄(ℚ) is a finitely generated group (Mordell). Its closure in the compact one-dimensional Lie group X̄(ℝ) is a closed subgroup, hence finite or a union of components.

In each case the closure of U(ℚ) in U(ℝ) has finitely many components. Removing finitely many points from a closed set without isolated points keeps the rest dense. Apply Lemma 1.1 to U(ℝ) → X(ℝ) and add the finitely many leftover points. ∎

**Theorem 2.2 (connected algebraic groups).** Let G be a connected algebraic group over ℚ. Then Z(G) = closure of G(ℚ) has finitely many components. The same holds for every torsor under G with a rational point (it is isomorphic to G), and for non-connected G (finitely many cosets gG⁰ with g ∈ G(ℚ)). In particular (M) holds for abelian varieties: the closure of A(ℚ) is a closed subgroup of the compact Lie group A(ℝ), hence a compact Lie group with finitely many components.

*Proof.* By Chevalley's theorem there is an exact sequence 1 → L → G → A → 1 with L connected linear and A an abelian variety. Let H be the closure of G(ℚ) in G(ℝ).

- By real approximation for connected linear groups (Platonov–Rapinchuk, *Algebraic Groups and Number Theory*, §7.3), L(ℚ) is dense in L(ℝ). Hence H ⊇ L(ℝ) and H is a union of L(ℝ)-cosets.
- G → A is smooth and surjective, so G(ℝ) → A(ℝ) is open. Its image has finite index, because its cokernel injects into the finite set H¹(ℝ, L). So G(ℝ)/L(ℝ) is isomorphic to an open, hence closed, subgroup of the compact Lie group A(ℝ).
- The image of H in G(ℝ)/L(ℝ) is closed (H is closed and L(ℝ)-saturated), so it is a compact Lie group with finitely many components.
- The quotient map is open, and its fibres have as many components as L(ℝ), which is finitely many. So each component of the image pulls back to finitely many components of H.

For non-connected G: a component of G that contains g ∈ G(ℚ) has rational points exactly gG⁰(ℚ), so Lemma 1.2(a) applies. ∎

**Theorem 2.3 (homogeneous spaces of connected linear groups, any stabiliser).** Let G be a connected linear algebraic group over ℚ, and X a homogeneous space of G (over ℚ̄ the action is transitive). Then (D) holds for X: Z(X) is the union of those G(ℝ)-orbits in X(ℝ) that contain a rational point, and each such orbit is a finite union of components of X(ℝ).

*Proof.* Assume X(ℚ) ≠ ∅. For x ∈ X(ℚ), the orbit map G → X, g ↦ gx, is a smooth surjective morphism (characteristic 0). So every G(ℝ)-orbit in X(ℝ) is open. The orbits are disjoint and open, so each connected component of X(ℝ) lies in a single orbit, and every orbit is a finite union of components. By real approximation, G(ℚ) is dense in G(ℝ). So G(ℚ)x is dense in G(ℝ)x. Hence Z(X) is the union of the orbits that meet X(ℚ). ∎

No hypothesis on the stabiliser is needed. In particular finite stabilisers are allowed, where weak approximation at finite places is open (the Grunwald problem). Only the real place matters here.

**Corollary 2.4 (finitely many orbits).** Let Y be a variety with an action of a connected linear group G over ℚ, with finitely many orbits over ℚ̄. Examples are toric varieties, flag varieties, and spherical varieties. Then (M) holds for Y. If Y is smooth and has a dense open orbit U with U(ℚ) dense in U(ℝ), then (D) holds and Y(ℚ) is dense in Y(ℝ). This applies to smooth toric varieties: there U is a torus, and real approximation applies.

*Proof.* Galois permutes the ℚ̄-orbits. A rational point lies in a Galois-stable orbit, which is a homogeneous space defined over ℚ. Apply Theorem 2.3 to each orbit, then Lemma 1.1 to the inclusion and Lemma 1.2(a). For the second claim, (Y∖U)(ℝ) is nowhere dense in the manifold Y(ℝ). ∎

**Theorem 2.5 (real approximation, weak approximation, rationality).** If X(ℚ) is dense in X(ℝ), then (D) holds. This covers:
- varieties with weak approximation;
- smooth projective ℚ-rational varieties with a rational point. By Proposition 1.5 they are birational to ℙⁿ, where (D) holds with Z = ℙⁿ(ℝ);
- smooth projective stably ℚ-rational varieties. If X × ℙ^m is birational to ℙ^N, then Proposition 1.5 gives (D) for X × ℙ^m, and Lemma 1.3 gives (D) for X;
- smooth del Pezzo surfaces of degree ≥ 5 with a rational point, which are ℚ-rational (Manin; Swinnerton-Dyer);
- smooth complete intersections of two quadrics in ℙⁿ, n ≥ 5, with a rational point (Mazur 1992, as cited in CZ Example 2.2(b)).

**Theorem 2.6 (Brauer–Manin is the only obstruction ⇒ (D)).** By Proposition 1.7 and Proposition 1.5, (D) holds for every smooth projective X that is ℚ-birational to one of the following:
- Châtelet surfaces y² − az² = P(x), deg P ≤ 4 (proved in Colliot-Thélène–Sansuc–Swinnerton-Dyer, Crelle 1987);
- del Pezzo surfaces of degree 4 with a rational point (proved in Salberger–Skorobogatov, Duke 1991);
- smooth intersections of two quadrics in ℙⁿ, n ≥ 8 (CTSSD 1987);
- smooth compactifications of homogeneous spaces of connected linear groups with connected stabiliser (proved in Borovoi, Crelle 1996).

The Brauer group modulo constants is finite in every case listed. The citations record the theorem "X(ℚ) dense in X(𝔸)^{Br}" from those papers. We have not re-derived them.

**Theorem 2.7 (surfaces).** (M) holds for a smooth projective surface X in each of these cases:
(a) X(ℚ) is not Zariski dense. By Lemma 1.2(b) and Theorem 2.1.
(b) X admits a non-constant morphism to a curve of genus ≥ 2. Then X(ℚ) lies in finitely many fibres; use Theorem 2.1.
(c) X is ℚ-birational to a ℙ¹-bundle π: P → E (a smooth morphism whose fibres are conics) over a genus-1 curve E. In this case (D) holds.
(d) X is of general type: CONDITIONAL on the Bombieri–Lang conjecture for surfaces. Then (a) applies.

*Proof of (c).* By Proposition 1.5 it suffices to treat P. If E(ℚ) is finite, P(ℚ) lies in finitely many fibres. Otherwise E is an elliptic curve of positive rank.

The generic fibre gives a class β ∈ Br E[2]. It is unramified because every fibre is smooth. For e ∈ E(ℚ) the fibre P_e has a rational point iff β(e) = 0 ∈ Br ℚ, iff β(e)_v = 0 for every v. As in Proposition 1.7, β(e)_p = 0 automatically outside a finite set T of primes. Each map E(ℚ_v) → Br ℚ_v is locally constant. So W := π(P(ℚ)) = E(ℚ) ∩ (U_∞ × ∏_{p∈T} U_p), where U_v ⊆ E(ℚ_v) is open and closed.

Each U_p (p ∈ T) is a finite union of cosets of an open subgroup of the compact group E(ℚ_p). So E(ℚ) ∩ ∏ U_p is a finite union of cosets of a finite-index subgroup Γ of E(ℚ). If W is infinite, Γ is infinite. The closure in E(ℝ) of each coset of Γ is then a coset of a closed subgroup containing E(ℝ)⁰, i.e. a union of components. Intersecting with the open and closed set U_∞ shows that cl W is a union of components of E(ℝ). Over U_∞ every real fibre is a nonempty circle.

The map P(ℝ) → E(ℝ) is a proper submersion, hence locally trivial. For e ∈ W, P_e ≅ ℙ¹ and P_e(ℚ) is dense in P_e(ℝ). So Z(P) = π⁻¹(cl W), which is open and closed. ∎

*Remark.* Case (c) excludes conic bundles over E whose minimal models keep singular fibres. There β is ramified, the condition β(e) = 0 involves the primes dividing the values at e of the ramification data, and the method fails. Those surfaces are OPEN.

## 3. What a counterexample must look like

**Theorem 3.1 (κ = −∞ counterexamples exist).** For every n ≥ d₀ + 1 there is a smooth projective geometrically integral variety of dimension n, with Zariski-dense rational points, that is ℚ-birationally ruled (so κ = −∞) and violates (M). An example is X₀ × ℙ^{n−d₀}. Also X₀ × E^j (E an elliptic curve of positive rank) violates (M) in dimension d₀ + j with κ = κ(X₀).

*Proof.* Theorem F and Lemma 1.3. ∎

Thus a counterexample can be uniruled. The following say what it cannot be.

**Theorem 3.2 (constraints on the shape produced by the existence proof).** Let X be a variety over ℚ and f: X → ℙ¹ a morphism. Suppose N := f(X(ℚ)) is infinite and nowhere dense in ℙ¹(ℝ). The varieties produced in Theorem F have this shape: there N lies in a set whose real closure is totally disconnected. Then:

(i) Let W be a smooth geometrically integral variety, h: W ⇢ X a rational map over ℚ, and suppose W(ℚ) is dense in some nonempty open Ω ⊆ W(ℝ). Then f∘h is constant.
(ii) X is not ℚ-unirational. Every ℚ-unirational subvariety of X lies in a fibre of f.
(iii) Every geometrically integral curve C ⊆ X with C(ℚ) infinite lies in a fibre of f.
(iv) For every morphism φ: A → X from an abelian variety, φ(A(ℚ)) lies in finitely many fibres of f.
(v) If X is smooth projective with X(ℚ) Zariski dense, then (D) fails for X. In particular, if X is rationally connected, X violates Colliot-Thélène's conjecture that X(ℚ) is dense in X(𝔸)^{Br}.

*Proof.* (i) Let W° be the domain of f∘h. (W∖W°)(ℝ) is nowhere dense, so Ω° := Ω ∩ W°(ℝ) is a nonempty open set in which W(ℚ) is dense. A nonempty open subset of the real points of a smooth geometrically integral variety is Zariski dense. So if f∘h is non-constant, it is non-constant on some connected component of Ω°, and its image there contains an interval J. The images of the rational points are dense in J and lie in N, which contradicts nowhere density.
(ii) Apply (i) to a unirational parametrisation ℙ^m ⇢ X (or ⇢ the subvariety), with Ω = ℙ^m(ℝ). f is non-constant because N is infinite.
(iii) By Faltings the normalisation C̃ has genus 0 or 1. In genus 0, C̃ ≅ ℙ¹. In genus 1, C̃ is an elliptic curve of positive rank, and C̃(ℚ) is dense in a union of components of C̃(ℝ). Apply (i).
(iv) Let H be the closure of A(ℚ), a compact Lie group with finitely many cosets of H⁰. On a coset tH⁰ that meets A(ℚ), the real-analytic function f∘φ is constant. Otherwise its image on the connected set tH⁰ contains an interval in which the images of the dense set A(ℚ) ∩ tH⁰ are dense, a contradiction. So f∘φ takes finitely many values on A(ℚ).
(v) If (D) held, take a component C ⊆ Z(X) of X(ℝ). C is Zariski dense, so f is non-constant on C, and f(X(ℚ) ∩ C) is dense in the interval f(C). For rationally connected X, Br X/Br₀ is finite, so Proposition 1.7 applies. ∎

**Corollary 3.3 (conditional exclusions).**
(a) CONDITIONAL on Colliot-Thélène's conjecture (Brauer–Manin is the only obstruction to weak approximation for smooth projective rationally connected varieties): (D), hence (M), holds for every smooth projective rationally connected variety. This includes all geometrically rational surfaces, cubic surfaces, del Pezzo surfaces of degree 1 and 2, and conic bundles over ℙ¹. So no rationally connected counterexample exists. *Proof:* Proposition 1.7.
(b) CONDITIONAL on the Bombieri–Lang conjecture: a counterexample with Zariski-dense rational points is not of general type.
(c) CONDITIONAL on both, a smooth projective counterexample surface X satisfies one of:
- κ = 0 and X is not abelian (K3, Enriques, bielliptic);
- κ = 1 (properly elliptic);
- X is a conic bundle over an elliptic curve of positive rank that is not ℚ-birational to a ℙ¹-bundle.

*Proof of (c).* Suppose κ = −∞. Then X is geometrically rational (excluded by (a)) or birationally ruled over the Albanese curve B, which is defined over ℚ. If g(B) ≥ 2, Theorem 2.7(b) applies. If g(B) = 1 and B(ℚ) is finite, X(ℚ) lies in finitely many fibres. Otherwise Theorem 2.7(c) leaves only the stated case. Abelian surfaces are covered by Theorem 2.2. κ = 2 is excluded by Theorem 2.7(d). ∎

**Proposition 3.4 (minimal counterexamples are product-indecomposable).** If X ≅ X₁ × X₂ violates (M), with both factors having rational points, then one factor violates (M) (Lemma 1.3). So a counterexample of least dimension d₀ is not a product of positive-dimensional varieties with rational points.

## 4. Consequences of Bhargava–Burungale for related conjectures

**4.1 Mazur's Conjectures 2 and 3, and the semialgebraic form (CZ Remark 2.4).** All three are FALSE.
- Conjecture 3 fails for an affine hypersurface V with π(V(ℚ)) = ℤ. This was stated by Bhargava–Burungale; the implication is Mazur's.
- Conjecture 2 asserts that Z(V) has the homotopy type of a finite complex. That would force finitely many components, so it is FALSE for the same V.
- The semialgebraic form asserts that the closure of an existentially definable subset of ℚⁿ is semialgebraic. The set ℤ ⊂ ℝ is closed and not semialgebraic, so this is FALSE.
- All three also fail for smooth projective X₀ (Theorem F), because semialgebraic sets have finitely many components.

**4.2 Mazur's Conjecture 1 (density form).** FALSE, proved in Colliot-Thélène–Skorobogatov–Swinnerton-Dyer, Acta Arith. 79 (1997), §5. That refutation is independent of Bhargava–Burungale and leaves (M) intact there. Theorem F gives a second, smooth projective failure of Conjecture 1 in which (M) also fails.

**4.3 Non-archimedean question (CZ Question 4.1; Mazur 1998).** Mazur asked whether the set of "local Zariski closures" W(p) = ∩_U Zariski closure of (V(ℚ) ∩ U), over neighbourhoods U of p ∈ V(ℚ_v), is finite. The answer is FALSE at v = ∞. Take V with π(V(ℚ)) = ℤ. For p ∈ V(ℚ) with π(p) = n and U small, V(ℚ) ∩ U ⊆ π⁻¹(n). So W(p) is nonempty and contained in π⁻¹(n). Distinct n give distinct W(p). At v = p-adic, the same argument works with a Diophantine set discrete in ℚ_p, such as {p^{−k}}; this was observed in the companion synthesis.

**4.4 Bombieri–Lang and Lang-type statements.**
- *Hindry–Silverman F.5.2 form, as used by Koenigsmann (arXiv 1011.3424, §4).* The statement: if V is geometrically integral with V(ℚ) Zariski dense, then ∪_φ φ(A(ℚ)) is Zariski dense, over ℚ-rational maps φ: A ⇢ V from abelian varieties over ℚ. **FALSE.** Koenigsmann's Corollary (op. cit.) derives from it that no infinite subset of ℤ is Diophantine in ℚ, and Bhargava–Burungale contradicts this. The dimension of a counterexample is not determined.
- *Special-set form in Koenigsmann's survey (arXiv 1309.0441).* The statement: V(ℚ) ∖ Sp(V)(ℚ) is finite, where Sp(V) is the Zariski closure of the images of non-constant morphisms from abelian varieties over ℚ. The survey states the same consequence for this form. We did not re-check that deduction: the special set is geometric, while the proof needs points that come from A(ℚ). Status here: FALSE if the survey's deduction is correct; otherwise OPEN.
- *Geometric Bombieri–Lang* (general type ⇒ rational points not Zariski dense), *Lang's exceptional-set conjecture* (special set built from all group varieties over ℚ̄, including 𝔾_a and 𝔾_m), *Vojta's conjectures*, and *Campana's conjecture* (special ⇔ potentially dense): no contradiction with Bhargava–Burungale is known to us. **OPEN.** The rational-curve and 𝔾_m images that the arithmetic forms omit are exactly what absorbs the points of a definition of ℤ.

**4.5 Abelian varieties and the semialgebraic form.** Let H = Z(A) for an abelian variety A. Then H is semialgebraic iff H⁰ = B(ℝ)⁰ for an abelian subvariety B of A_ℝ.

*Proof.* The Zariski closure of the connected subgroup H⁰ is an algebraic subgroup of the same dimension. Two compact connected Lie groups of equal dimension, one inside the other, coincide. ∎

Whether every Z(A) has this form is a transcendence question. It is OPEN in general. It holds for elliptic curves, and for products whose factors satisfy it.

## 5. Table

| Class of X | (M): finitely many components | (D): union of components |
|---|---|---|
| dim ≤ 1 (any curve) | PROVED (Faltings, Mordell; Thm 2.1) | FALSE in general (finite X(ℚ)); true when X(ℚ) is infinite on each component (Thm 2.1) |
| abelian varieties; connected algebraic groups; torsors | PROVED (Thm 2.2) | OPEN in general (transcendence; §4.5) |
| homogeneous spaces of connected linear groups, any stabiliser | PROVED | PROVED (Thm 2.3) |
| varieties with finitely many orbits of a connected linear group (toric, flag, spherical) | PROVED (Cor 2.4) | PROVED for smooth toric (Cor 2.4) |
| smooth compactifications of homogeneous spaces, connected stabiliser | PROVED | PROVED (Borovoi + Prop 1.7) |
| real or weak approximation; ℚ-rational or stably rational smooth projective | PROVED | PROVED (Thm 2.5) |
| Châtelet surfaces; dP₄ with a point; dP_{≥5}; 2-quadric intersections n ≥ 5 | PROVED | PROVED (Thms 2.5, 2.6) |
| smooth projective X birational to any (D)-class above | PROVED | PROVED (Prop 1.5) |
| Brauer–Manin varieties (X(ℚ) dense in X(𝔸)^{Br}, Br/Br₀ finite) | PROVED | PROVED (Mazur 1995; Prop 1.7) |
| rationally connected (cubic surfaces, dP₁, dP₂, general conic bundles over ℙ¹, Fano) | OPEN; CONDITIONAL on CT conj. ⇒ PROVED | same |
| ℚ-unirational | OPEN (fails the shape of Thm 3.2) | OPEN |
| surfaces with non-dense rational points, or with a map to genus ≥ 2 | PROVED (Thm 2.7) | n/a |
| ℙ¹-bundles over elliptic curves (and birational models) | PROVED | PROVED (Thm 2.7(c)) |
| conic bundles over elliptic curves with singular fibres | OPEN | OPEN |
| surfaces of general type | CONDITIONAL on Bombieri–Lang ⇒ PROVED | n/a |
| K3, Enriques, bielliptic, properly elliptic surfaces | OPEN | OPEN |
| general type, dim ≥ 3 | OPEN (reduces under Bombieri–Lang to a proper subvariety) | — |
| uniruled, κ = −∞, smooth projective, dense points, dim ≥ d₀+1 | FALSE in some members (Thm 3.1) | FALSE |
| all smooth projective, dense points | FALSE in dimension d₀ ≥ 2 (Theorem F; d₀ not determined) | FALSE (CTSSD 1997; also Theorem F) |
| all varieties (affine hypersurface) | FALSE (Bhargava–Burungale, Mazur) | — |
| semialgebraic-closure form | FALSE (§4.1) | — |

## References

B. Mazur, The topology of rational points, Experiment. Math. 1 (1992); Speculations about the topology of rational points, Astérisque 228 (1995). G. Cornelissen, K. Zahidi, math/0006140. M. Bhargava, A. Burungale, arXiv 2611.16130. B. Poonen, Existence of rational points on smooth projective varieties, JEMS 11 (2009); Mazur's work relating logic and arithmetic geometry (2025 note). J.-L. Colliot-Thélène, A. N. Skorobogatov, P. Swinnerton-Dyer, Acta Arith. 79 (1997). J.-L. Colliot-Thélène, J.-J. Sansuc, P. Swinnerton-Dyer, J. reine angew. Math. 373/374 (1987). P. Salberger, A. N. Skorobogatov, Duke Math. J. 63 (1991). M. Borovoi, J. reine angew. Math. 473 (1996). V. Platonov, A. Rapinchuk, Algebraic Groups and Number Theory. J. Koenigsmann, arXiv 1011.3424 and 1309.0441. M. Hindry, J. Silverman, Diophantine Geometry, §F.5.2. G. Faltings (1983, 1991). S. Lang; H. Nishimura (Lang–Nishimura lemma).
