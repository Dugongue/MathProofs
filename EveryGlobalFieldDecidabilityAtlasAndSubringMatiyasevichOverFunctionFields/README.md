# The decidability atlas over every global field, and Matiyasevich's theorem for every subring of a global function field

**Status: Informal, for review.** Crossover with D. Goel, *Hilbert's tenth problem is undecidable for every function field of positive characteristic*, hexagon:2612.04094 (Dec 2026). Goel's results are cited, not claimed. Every row below carries its own status.

## Summary

Goel proves that for each prime p and genus bound g one parameter-free existential formula φ_{p,g}(x,u) defines F_p[u] in every function field of a curve of genus ≤ g over every field of characteristic p, with witnesses for x ∈ F_p[u] lying in F_p(u) (Theorem A). Every global function field therefore has the DPRM property (Theorem C), and with the number-field case (Bhargava–Burungale, arXiv:2612.08971; Jaswal–Ryan, hexagon:2612.01489) every global field has it. This package takes the decidability atlas that this repository built for number fields (69 rows; H10EveryNumberFieldDecidabilityAtlas) and transfers it, row by row, to global function fields K = F_q(C). It then assembles a single atlas for every global field. The rows split into three groups. Some transfer verbatim. Some transfer with a simpler proof, because Goel's formula depends only on (p, g) and some gadgets become unconditional in characteristic p. Some change or fail because of inseparability, the prime 2, the absence of real places, or resolution of singularities in characteristic p.

Four new theorems carry most of the weight.
- **Theorem 1 (one polynomial for every subring).** For each (p, g) there is a single integer polynomial F_{p,g}(x, u, w) such that, for every function field K of a curve of genus ≤ g over any field of characteristic p, every subring R ⊆ K and all x, u ∈ R with u transcendental: x ∈ F_p[u] ⟺ ∃ w ∈ R^m F_{p,g}(x, u, w) = 0. Witnesses for true instances lie in F_p[u]. The new ingredient is a denominator polynomial with no root in any such K but a root modulo every nonzero polynomial in u. For odd p it is (s² − a(u))(s² − b(u))(s² − a(u)b(u)), with a, b chosen by quadratic reciprocity in F_p[T]. For p = 2 it is (s² + s + a(u))(s² + s + b(u))(s² + s + a(u) + b(u)), which works by additivity of the trace.
- **Theorem 2 (Matiyasevich for every subring).** For every infinite subring R of every global function field and every Y ⊆ R^m: Y is Diophantine over R (coefficients from R) ⟺ the code set of Y is enumeration reducible to R. Consequences: HTP(R) ≅ K_{R°}; HTP(O_{K,S}) ≅ K_{S°} for every nonempty set S of places, finite or infinite; base change HTP(O_{L,S_L}) ≅ HTP(O_{K,S}); the Turing degrees of H10 over subrings of any fixed K are exactly the cone above 0′. This answers positively the subring question left open in the companion package PointlessCurveRingsAndUniformityLimitsOfFunctionFieldDPRM (its question 6), with a parameter u.
- **Theorem 3 (rigid fields are almost parameter-free).** If K is a global function field of genus ≥ 2, every field endomorphism of K is an automorphism composed with a power of Frobenius. So the parameter-free existentially definable sets are exactly the c.e. sets that are Aut(K)-invariant and closed under coordinatewise p-th powers. In particular F_p[Aut(K)·f] is parameter-free definable for every f. If Aut(K) = 1, then F_p[u] is parameter-free existentially definable for every u ∈ K.
- **Theorem 4 (smooth varieties and the Hasse principle, upper bounds).** Over every global function field, the existence of K-points on smooth quasi-projective varieties is Σ⁰₁-complete. This is unconditional, by a stratification lemma: over an imperfect field, a regular rational point is smooth. The Hasse principle for projective varieties is in Σ⁰₁ unconditionally, by Greenberg-type compactness over F_q[[t]]. No decidability of the completions F_q((t)) is needed.

## Results

| # | Statement | Status |
|---|---|---|
| T1 | One polynomial F_{p,g} defines F_p[u] in every subring containing u, uniformly over all function fields of genus ≤ g in characteristic p | PROVED MODULO Goel Thm A |
| T2 | Every infinite subring R of a global function field: Diophantine over R ⟺ ≤_e R°; HTP(R) ≅ K_{R°}; S-integers, base change, spectrum = cone ≥ 0′, complement law | PROVED MODULO Goel Thm A + Demeyer |
| T3 | Genus ≥ 2: End(K) = Aut(K)·Frob^ℕ; parameter-free ∃-definable = c.e. + Aut-invariant + p-th-power closed; infinite finitely generated parameter-free definable subrings exist | PROVED MODULO Goel Thm C |
| T4a | K-points on smooth quasi-projective K-varieties (possibly disconnected): Σ⁰₁-complete over every global function field | PROVED MODULO Goel Thm C |
| T4b | Hasse principle for projective K-varieties: in Σ⁰₁ over every global function field | PROVED |
| T5 | Unknown count: H10(K) is many-one Σ⁰₁-complete with ν(p,g) unknowns, uniformly over all global function fields of characteristic p and genus ≤ g. The choice K ↦ φ_{p,g(K)} is computable | PROVED MODULO Goel Thm A + Demeyer |
| T6 | Finite-dimensional algebras over a global function field: equations decidable iff A·A = 0, otherwise Σ⁰₁-complete | PROVED MODULO Goel Thm A and the Garreta–Miasnikov–Ovchinnikov interpretation |
| T7 | Groups and algebras: Aff, GL₂, SL₂, U_n(R), B_n(R) and Chevalley groups of rank ≥ 2 over every infinite subring; augmented algebras, K[G], U(g); Weyl algebras in characteristic p | PROVED MODULO T1/T2 and the cited characteristic-free interpretations |
| T8 | Smooth projective geometrically integral varieties: K-points, Hasse principle, Brauer–Manin sufficiency Σ⁰₁-hard in bounded dimension, for char K ≠ 2 | CONDITIONAL on resolution of singularities in characteristic p and on Poonen's Châtelet constructions over global function fields; the curve gadget becomes unconditional |
| T9 | Points of degree ≤ d: c.e.; Σ⁰₁-hardness | upper bound PROVED; hardness OPEN, with an explicit obstruction |
| T10 | Earlier open entries of this repository closed by Goel's paper (list in §8) | PROVED MODULO Goel |

## 1. Theorem 1: one polynomial defines F_p[u] in every subring

**Setting.** C_{p,g} is the class of function fields K of smooth projective geometrically integral curves of genus ≤ g over arbitrary fields k₀ of characteristic p. "u transcendental" means transcendental over k₀.

**Lemma 1.1 (genus test).** Let K ∈ C_{p,g}, u ∈ K transcendental, and let D be a geometrically integral affine plane curve over F_p whose smooth projective model has geometric genus > g. Then D has no K-point with a coordinate transcendental over k₀.

*Proof.* A K-point with nonconstant coordinate is a dominant rational map C_{k̄₀} ⇢ D_{k̄₀}, hence a nonconstant morphism of smooth projective curves C̃ → D̃ over k̄₀. Factor it as a power of Frobenius followed by a separable morphism. Frobenius twists preserve the genus. For a separable nonconstant morphism, Riemann–Hurwitz gives 2g(C̃) − 2 ≥ deg·(2g(D̃) − 2) ≥ 2g(D̃) − 2 when g(D̃) ≥ 1. So g(D̃) ≤ g(C) ≤ g, a contradiction. ∎

**Lemma 1.2 (denominator polynomial, odd p).** Let p be odd and g ≥ 0. There are monic irreducible a, b ∈ F_p[T] with deg a, deg b ≥ 2g + 3 and deg a even such that
Γ(T, s) := (s² − a(T))(s² − b(T))(s² − a(T)b(T))
satisfies:
(i) for every K ∈ C_{p,g}, every transcendental u ∈ K and every s ∈ K, Γ(u, s) ≠ 0;
(ii) for every nonzero β ∈ F_p[T] there are s, c ∈ F_p[T] with β·c = Γ(T, s).

*Proof.* Choose b monic irreducible of degree ≥ 2g + 3. By Dirichlet's theorem for F_p[T] (Kornblum), choose a monic irreducible a ≡ 1 mod b of even degree ≥ 2g + 3. Then (a/b) = 1. Quadratic reciprocity in F_p[T] for monic irreducibles, (a/b)(b/a) = (−1)^{((p−1)/2)·deg a·deg b}, gives (b/a) = 1 because deg a is even.
(i) The curves s² = a(T), s² = b(T) and s² = a(T)b(T) are geometrically integral (a, b, ab are squarefree and nonconstant) of geometric genus ≥ ⌊(2g + 3 − 1)/2⌋ > g. A root s ∈ K of Γ(u, ·) would be a K-point with first coordinate u. This is excluded by Lemma 1.1.
(ii) Write β = ∏ π^e over monic irreducibles π, and let F_π = F_p[T]/π. If π ∤ ab, then a and b are units in F_π, and since F_π^×/F_π^{×2} has order 2, one of a, b, ab is a nonzero square c₀ in F_π. If π = a, then b is a nonzero square mod a because (b/a) = 1. If π = b, then a is a nonzero square mod b. In every case one factor s² − c₀ of Γ has a simple root mod π (p odd, c₀ a unit), which lifts by Hensel's lemma to a root mod π^e. By the Chinese remainder theorem there is s ∈ F_p[T] with Γ(T, s) ≡ 0 mod β. ∎

**Lemma 1.3 (p = 2).** Let a, b ∈ F_2[T] have distinct odd degrees ≥ 2g + 3, and put Γ(T, s) := (s² + s + a)(s² + s + b)(s² + s + a + b). Then (i) and (ii) of Lemma 1.2 hold.

*Proof.* (i) s² + s = c(T) with deg c odd is a geometrically integral Artin–Schreier curve of genus (deg c − 1)/2 > g. Here deg(a + b) = max(deg a, deg b) is odd. Apply Lemma 1.1. (ii) For π irreducible with residue field F = F_{2^f}, s² + s + c has a root in F iff Tr_{F/F₂}(c) = 0. The trace is additive, so Tr(a), Tr(b) and Tr(a + b) cannot all equal 1. The root is simple, since the derivative is 1, so it lifts mod π^e. Finish by the Chinese remainder theorem. ∎

**Lemma 1.4 (combining equations).** For odd p, P² − a(u)Q² = 0 ⟺ P = Q = 0 in every K ∈ C_{p,g}, since a(u) is not a square in K by Lemma 1.2(i). For p = 2, P² + PQ + a(u)Q² = 0 ⟺ P = Q = 0. So finite systems over any subring R ⊆ K are single equations in the same unknowns.

**Theorem 1.** For every prime p and g ≥ 0 there is F_{p,g} ∈ Z[x, u, w₁, …, w_m] such that for every K ∈ C_{p,g}, every subring R ⊆ K and all x, u ∈ R with u transcendental:

  x ∈ F_p[u] ⟺ ∃ w ∈ R^m F_{p,g}(x, u, w) = 0.

For x ∈ F_p[u] the witnesses can be taken in F_p[u].

*Proof.* Write Goel's formula as φ_{p,g}(x, u) = ∃ z ⋁_j (E_j(x, u, z) = 0 ∧ H_j(x, u, z) ≠ 0) with integer polynomials. Disjunctions become products, systems become single equations (Lemma 1.4), so φ_{p,g} = ∃ z (E(x,u,z) = 0 ∧ H(x,u,z) ≠ 0). Replace each z_i by a_i/b_i, with new unknowns a_i, b_i, and replace "b ≠ 0" by "∃ c, s: b·c = Γ(u, s)". Concretely, with B = ∏ b_i and N large, the system is
  B^N·E(x, u, a/b) = 0, b_i c_i = Γ(u, s_i) for each i, B^N·H(x, u, a/b)·c₀ = Γ(u, s₀),
combined into one equation by Lemma 1.4.
*Soundness.* A solution in R gives Γ(u, s_i) ≠ 0 by Lemma 1.2(i) or 1.3(i). So every b_i ≠ 0 and H(x, u, a/b) ≠ 0, and z = a/b ∈ Frac(R) ⊆ K satisfies the matrix of φ_{p,g}. So K ⊨ φ_{p,g}(x, u), and x ∈ F_p[u] by Goel's Theorem A.
*Completeness.* For x ∈ F_p[u], Goel's witnesses z_i lie in F_p(u). Write z_i = a_i(u)/b_i(u) with a_i, b_i ∈ F_p[u] ⊆ R and b_i ≠ 0. Lemma 1.2(ii) or 1.3(ii), applied to b_i(T) and to the nonzero polynomial B^N H(x, u, a/b) ∈ F_p[u], gives c_i, s_i ∈ F_p[u] ⊆ R. ∎

*Remarks.* (1) Over number fields the corresponding statement holds with one polynomial per field (HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField, Cor. 2.2, after Bhargava–Burungale Prop. 4.3). Here one polynomial serves all fields of characteristic p and genus ≤ g at once, because Goel's φ_{p,g} is uniform. (2) The quadratic-reciprocity choice of (a, b) is the exact analogue of the number-field choice p ≡ q ≡ 1 mod 8, (p/q) = 1, in Γ(s) = (s² − p)(s² − q)(s² − pq). In characteristic 2 reciprocity is replaced by additivity of the trace, and no condition on (a, b) is needed beyond degrees. (3) The parameter u cannot be removed uniformly. For R = F_p[t], parameter-free H10 is H10(F_p), which is decidable. Parameter-free undecidability over subrings is governed by rational maximal ideals (companion package PointlessCurveRingsAndUniformityLimitsOfFunctionFieldDPRM, Theorem 1).

## 2. Theorem 2: Matiyasevich's theorem for every subring of a global function field

Fix a global function field K with a computable presentation. Every infinite subring R ⊆ K contains an element u transcendental over F_p, because the algebraic elements of K form the finite field F_q. Replacing K by Frac(R), which is again a global function field, we assume Frac(R) = K. Put R° = set of codes of elements of R. Finite subrings are finite fields, where H10 is decidable.

**Lemma 2.1 (c.e. relations inside R).** For every c.e. Q ⊆ F_p[T]^k there is G_Q ∈ Z[u, x, y] such that for every subring R ∋ u of every K ∈ C_{p,g} with u transcendental, and every x ∈ R^k:
  x ∈ Q(u) := {(P_1(u), …, P_k(u)) : P ∈ Q} ⟺ ∃ y ∈ R^r G_Q(u, x, y) = 0,
with witnesses in F_p[u].

*Proof.* By Demeyer (Invent. Math. 170, 2007), Q = {P : ∃ Z ∈ F_p[T]^s E(P, Z, T) = 0} with E over Z[T]. Impose F_{p,g}(x_i, u, ·) = 0 and F_{p,g}(z_l, u, ·) = 0 (Theorem 1) and E(x, z, u) = 0, and combine by Lemma 1.4. T ↦ u is an isomorphism F_p[T] ≅ F_p[u]. ∎

**Lemma 2.2 (finitely many memberships with d unknowns).** Choose ω₁, …, ω_d ∈ R integral over F_p[u] such that Λ := ⊕ F_p[u]ω_i is a lattice with Λ ⊗ F_p(u) = K. (Generators of K over F_p(u) can be taken in R, because Frac(R) = K. Multiply each by a polynomial in u to make it integral. The F_p[u]-module they generate is finite and torsion-free, hence free of rank d = [K : F_p(u)].) Every c ∈ K lies in b⁻¹Λ for some nonzero b ∈ F_p[u]. For c₁, …, c_k ∈ b⁻¹Λ:
  c₁, …, c_k ∈ R ⟺ ∃ g₁, …, g_d ∈ R ∩ b⁻¹Λ with every c_j ∈ Λ + F_p[u]g₁ + ⋯ + F_p[u]g_d.

*Proof.* (⇐) Λ ⊆ R and F_p[u] ⊆ R. (⇒) The image of Λ + Σ F_p[u]c_j in b⁻¹Λ/Λ ≅ (F_p[u]/b)^d is a submodule of a d-generated module over the principal ideal domain F_p[u], hence d-generated. Lift the generators into Λ + Σ F_p[u]c_j ⊆ R. ∎

**Theorem 2.** Let R be an infinite subring of a global function field and Y ⊆ R^m. Then Y is Diophantine over R, with coefficients from R, if and only if ⌜Y⌝ ≤_e R°.

*Proof.* (⇒) Enumerate finite sets of codes of elements of R together with candidate witnesses and check the equations. This is an enumeration reduction. (⇐) Let ⌜Y⌝ = Ψ_e(R°), so x ∈ Y ⟺ ∃ n [⟨⌜x⌝, D_n⟩ ∈ W_e ∧ D_n ⊆ R°]. Code x ∈ K by coordinates: x = (Σ c_i(u) ω_i)/s(u) with c_i, s ∈ F_p[u], s ≠ 0. Quantify c, s ∈ F_p[u] by Lemma 2.1, impose s ≠ 0 through the c.e. relation "s ≠ 0" on F_p[T], and impose the linear equation s·x = Σ c_i ω_i. The relation "⟨code of (c, s), D_n⟩ ∈ W_e" is c.e. in (c, s, n), with n coded by an element of F_p[T]. For D_n ⊆ R°, Lemma 2.2 turns the condition into: there are b ≠ 0 and a^{(l)} ∈ F_p[u]^d with a decidable relation between n, b and a^{(l)}, and elements g_l ∈ R with b·g_l = Σ_i a_i^{(l)} ω_i. The decidable relation is Diophantine by Lemma 2.1, and the last equations assert g_l ∈ R. Combine all equations by Lemma 1.4. ∎

**Corollaries.** Each one is proved from Theorem 2 exactly as over number fields (DiophantineSetsOverSubringsOfNumberFieldsAreEnumerableFromTheRing, Corollaries 2–7). The function-field inputs are as follows.
1. *HTP is the enumeration jump.* HTP(R) ≅ K_{R°} (computably isomorphic, by Myhill's theorem; both sets are cylinders).
2. *S-integers.* For every nonempty set S of places of K, O_{K,S} = {x : v_P(x) ≥ 0 for P ∉ S} satisfies R° ≡_e S°. For each place P_n, Riemann–Roch gives a computable f_n with poles exactly at P_n, so f_n ∈ O_{K,S} ⟺ P_n ∈ S. Conversely, c ∈ O_{K,S} ⟺ the finite computable pole set of c lies in S. Hence HTP(O_{K,S}) ≅ K_{S°}, and HTP(O_{K,V}) ≤₁ HTP(O_{K,W}) ⟺ V° ≤_e W°.
3. *Base change.* For a finite extension L/K and S_L the places above S: HTP(O_{L,S_L}) ≅ HTP(O_{K,S}). In particular, for K ⊇ F_p(t) and S a set of places of F_p(t), every HTP(O_{K,S_K}) is computably isomorphic to HTP of the corresponding ring of S-integers of F_p(t).
4. *Spectrum.* For a fixed K, {deg₁ HTP(R) : R ⊆ K infinite} = {deg₁ K_A : A ⊆ ℕ}. Take S = {P₀} ∪ {P_{n} : n ∈ A} for a fixed place P₀. The Turing degrees are exactly the degrees ≥ 0′, by Friedberg jump inversion.
5. *c.e. rings.* Every subring with c.e. code set (K, every finitely generated subring, O_{K,S} for c.e. S) has HTP ≅ ∅′. No such subring has H10 of intermediate degree.
6. *Complement law.* For c.e. U: HTP(O_{K,U}) ≅ ∅′ and HTP(O_{K,P∖U}) ≅ U′.

*What is new.* H10 with parameters is undecidable over every infinite subring of every global function field, for every set S of places, by one reduction per enumeration operator for all S at once. Earlier undecidability results for rings of S-integers in global function fields (Shlapentokh, for large S) covered particular density conditions. The integer-coefficient version is open here (question 3). The number-field stabiliser argument used the finiteness of Aut(F). In characteristic p the relevant monoid End(K) contains Frobenius and is infinite.

## 3. Theorem 3: endomorphisms in genus ≥ 2 and parameter-free definable sets

**Lemma 3.1.** Let K be a global function field of genus g ≥ 2. Every field endomorphism σ of K has the form σ = α ∘ F^e with α ∈ Aut(K), F the absolute Frobenius and e ≥ 0. Aut(K) is finite.

*Proof.* σ maps the constant field F_q onto itself, so σ(K) is a subfield isomorphic to K with the same constant field and [K : σ(K)] finite. Let M be the separable closure of σ(K) in K. Then K/M is purely inseparable of degree p^e. Since [K : K^{p^e}] = p^e and K^{p^e} ⊆ M, we get M = K^{p^e}, which has genus g. Riemann–Hurwitz for the separable extension M/σ(K), whose base has genus g ≥ 2, gives 2g − 2 ≥ [M : σ(K)](2g − 2). So M = σ(K), that is σ(K) = K^{p^e}, and α := F^{−e} ∘ σ is a surjective endomorphism, hence an automorphism. Aut(K) is an extension of a subgroup of Gal(F_q/F_p) by the finite group Aut_{F_q}(K) (Schmid; Stichtenoth's bound for g ≥ 2). ∎

**Theorem 3.** Let K be a global function field of genus ≥ 2 and X ⊆ K^m. Then X is existentially definable without parameters ⟺ X is c.e., Aut(K)-invariant, and closed under (x_i) ↦ (x_i^p). In particular:
(a) for every f ∈ K, the finitely generated ring F_p[α(f) : α ∈ Aut(K)] is parameter-free existentially definable. For f nonconstant it is infinite and not a field;
(b) if Aut(K) = 1, then for every u ∈ K the ring F_p[u] and the Frobenius orbit {u^{p^e} : e ≥ 0} are parameter-free existentially definable.

*Proof.* Goel's Theorem C(2) together with Lemma 3.1. Frobenius is a ring endomorphism, so F_p[Aut(K)·f] is closed under p-th powers, and it is Aut-invariant. It is c.e. since it is generated by finitely many computable elements. ∎

*Contrast.* Over a number field, the parameter-free existentially definable sets are the c.e. Aut-invariant sets, and ℤ is one of them. In genus ≥ 2 Frobenius closure is the only extra condition, and Frobenius-closed rings such as F_p[u] play the role of ℤ. Genus 0 and 1 behave differently. End(F_q(t)) contains every substitution t ↦ r(t), and in genus 1 every isogeny gives an endomorphism. The companion package shows that no field of characteristic p contains a parameter-free definable copy of (ℕ, +, ×). That is consistent with (b): F_p[u] is definable as a set, but the arithmetic carried by it needs u, and Frobenius moves u.

## 4. Theorem 4: smooth varieties and the Hasse principle

**Lemma 4.1.** Let Z be an integral variety over a field K. A K-rational point at which Z is regular is a smooth point. Hence, if Z is not geometrically reduced, every K-point of Z lies in the non-regular locus, which is a proper closed subset.

*Proof.* At a rational point the residue field is K, which is separable over K, and regular together with separable residue field gives smooth (EGA IV 17.15.5 / the Jacobian criterion). If Z is not geometrically reduced, its smooth locus is empty. The regular locus of an integral excellent scheme is open and dense. ∎

**Theorem 4a.** Over every global function field K, "does the smooth quasi-projective K-variety X have a K-point?" is Σ⁰₁-complete, already for X affine (possibly disconnected).

*Proof.* Membership is clear. Hardness: given an affine V, decompose V into irreducible components (factorisation over K is computable). For a geometrically reduced component Z, compute its smooth locus Z_sm by the Jacobian criterion and recurse on Z ∖ Z_sm. For a non-geometrically-reduced component, recurse on its non-regular locus. This locus is computable by the Jacobian criterion with respect to a p-basis of K (Matsumura, *Commutative Ring Theory*, §30, Jacobian criterion with derivations), and K-points of Z lie in it by Lemma 4.1. The dimension drops each time, so after finitely many steps V(K) = ⋃ S_i(K) for computable smooth locally closed S_i. Each S_i is quasi-projective, and their disjoint union is a smooth quasi-projective variety with a K-point iff V has one. Goel's Theorem C makes "V(K) ≠ ∅" Σ⁰₁-complete. ∎

**Theorem 4b.** Over every global function field K, the set of projective K-varieties satisfying the Hasse principle is in Σ⁰₁.

*Proof.* X satisfies HP iff X(K) ≠ ∅ or X(A_K) = ∅. The first is Σ⁰₁. For the second: for projective X and a place v, X(K_v) = X(O_v), and X(O_v) = lim X(O_v/𝔪^N) is empty iff some X(O_v/𝔪^N) is empty, by compactness, since each level is finite. So local insolubility at v is Σ⁰₁. Outside a computable finite set S of places, X(K_v) ≠ ∅ for geometrically integral components with good reduction (Lang–Weil and Hensel), and geometric integrality of components is decidable. So X(A_K) = ∅ is Σ⁰₁. ∎

*Remark.* Over number fields the analogous membership for Brauer–Manin sufficiency used decidability of the theories of the completions. Decidability of the theory of F_q((t)) is open, and Theorem 4b avoids it. For Brauer–Manin sufficiency over K the Σ⁰₁ upper bound is open for this reason.

**T8 (conditional hardness for smooth projective geometrically integral varieties).** The number-field constructions (SmoothProjectiveRationalPointsAndTheHassePrincipleAreManyOneCompleteInBoundedDimensionOverEveryNumberField; BrauerManinSufficiencyForTheHassePrincipleIsManyOneCompleteOverEveryNumberField) use three inputs:
1. a curve with a computable finite set of rational points (effective Mordell);
2. Poonen's Châtelet-surface bundles (JEMS 2009) and Poonen's insufficiency threefold (Annals 2010);
3. constructive resolution of singularities.
Over a global function field K the first input becomes unconditional and easier. A constant curve D over F_q of genus > g(K) has D(K) = D(F_q), because nonconstant points are nonconstant maps C → D, excluded by genus. Poonen's Annals 2010 construction is stated for every global field of characteristic ≠ 2, and we expect the JEMS 2009 fibration to transfer to characteristic ≠ 2, but we have not checked it. Resolution of singularities in characteristic p is known in dimension ≤ 3 (Cossart–Piltant) and open above. **Status:** for char K ≠ 2, K-points, the Hasse principle and Brauer–Manin sufficiency on smooth projective geometrically integral K-varieties of dimension ν + 3 are Σ⁰₁-hard, CONDITIONAL on resolution in dimension ≤ ν + 3 and on the characteristic-≠2 form of Poonen's 2009 construction. For p = 2, Châtelet surfaces y² − az² = P(x) must be replaced by norm forms of Artin–Schreier extensions, z² + zw + aw² = P(x). That this works is a CONJECTURE.
The point-count growth row (RationalPointCountsOnSmoothProjectiveRationalVarietiesHaveUndecidableGrowthExponentsOverEveryNumberField) also needs a smooth projective encoding Y, blown up in P^M. Counting points of bounded height on P^M over a global function field is classical. So that row transfers under the same resolution hypothesis.

## 5. Counts, uniformity, and computable choice

**T5.** Demeyer's theorem gives a universal Diophantine set over F_p[T] with some fixed number N_p of unknowns. With Theorem 1 (or φ_{p,g} directly in the field), H10(K) is many-one Σ⁰₁-complete with ν(p,g) ≤ (N_p + 1)(1 + m_{p,g}) unknowns, for every global function field of characteristic p and genus ≤ g. Here m_{p,g} is the witness count of φ_{p,g}. The genus g(K) is computable from a presentation of K, so K ↦ φ_{p,g(K)} is computable. *Contrast:* over number fields a computable choice K ↦ φ_K of a definition of ℤ is open (atlas row L4), and a K-independent unknown count is open (row N3). Over global function fields both hold within each (p, g). An absolute count over all genera is OPEN. The companion package shows that the formula size must grow along towers exhausting F_p(t)^sep, so the dependence on g cannot be removed for formulas. Whether the number of unknowns alone must grow is open.

**BLIN_r.** The sandwich HTP_{r−1} ≤ BLIN_r ≤ HTP_r (FewLeftUnknownsOverEveryNumberField) is characteristic-free. So BLIN_r(K) is Σ⁰₁-complete for r ≥ ν(p,g) + O(1) over every global function field. The decidability of BLIN₂ over O_{K,S} used unit equations. In characteristic p unit equations have infinitely many solutions, which fall into finitely many Frobenius orbits (Voloch). Decidability of BLIN₂(O_{K,S}) is a CONJECTURE.

## 6. Algebras and groups

**T6 (finite-dimensional algebras).** Let A be a finite-dimensional algebra over a global function field K. If A·A = 0, equations are linear and decidable. Otherwise, the Garreta–Miasnikov–Ovchinnikov interpretation (arXiv:1805.02573, Thm 3.10, stated over arbitrary fields) e-interprets a nonzero finite-dimensional commutative K-algebra Ω in A. Pick a residue field L of Ω. It is a finite extension of K, of genus g_L. Map H10 of (F_p[T], T) into D(Ω): use φ_{p,g_L}(·, u) with u ∈ K transcendental, rewriting each inequation y ≠ 0 as ∃z yz = 1.
*Soundness:* apply Ω → L. A solution maps to L, so x ∈ F_p[u] by Goel.
*Completeness:* witnesses lie in F_p(u) ⊆ K ⊆ Ω, and nonzero elements of K are units of Ω.
So D(A) is Σ⁰₁-complete. Over number fields this needed the rational-witness definition of ℤ, and here Goel's witnesses in F_p(u) play that role.

**T7 (groups and infinite-dimensional algebras).** These interpretations are characteristic-free, so the number-field rows transfer with H10(K) replaced by Goel/Theorem 2:
- DP(Aff(K)), DP(GL₂(K)), DP(SL₂(K)): scale dilation on a unipotent subgroup (UnitDilationLawOverEveryNumberField).
- DP(U_n(R)) ≡_m D(R) for n ≥ 3, and DP(B_n(R)), Heisenberg groups, Chevalley groups of rank ≥ 2 (Bunina–Miasnikov–Plotkin), for every infinite subring R of a global function field. All are Σ⁰₁-hard by Theorem 2.
- Augmented algebras (K[G] for every group G, U(g), free and Hopf algebras): D(K) ≤_m D(A) through the augmentation.
- Weyl algebras change in characteristic p. A_n(K) is finite over its centre K[x_i^p, ∂_i^p] and has p^n-dimensional representations, so the finite-dimensional-representation criterion applies directly. The number-field proof of the constant-free statement for A₁ used Amitsur's centraliser theorem, which is a characteristic-0 statement. The constant-free status in characteristic p is OPEN.
- Quaternion groups and rotation groups (D^×, SL₁(D), SO(q)). The number-field proofs use pure quaternions and −1 ≠ 1, so they transfer to char K ≠ 2 (PROVED MODULO the cited interpretation steps, not rechecked line by line). A difference: a global function field has no real places, so its u-invariant is 4 (char ≠ 2). Every quadratic form of dimension ≥ 5 is isotropic, and the "anisotropic dim ≥ 5" rows are empty. Their isotropic versions are covered by the dilation law. In characteristic 2 the quaternion algebras [a, b) exist but the orthogonality test fails (OPEN).
- Witt ring W(K), char ≠ 2: there are no orderings, I³(K) = 0 and W(K) is 2-primary torsion. This is the case of a totally imaginary number field, which the atlas marks OPEN (Hilbert-symbol systems). It stays OPEN here.
- Brauer group: Br(K) ≅ ker(⊕_v ℚ/ℤ → ℚ/ℤ) ≅ (ℚ/ℤ)^{(ℕ)}, with p-parts included. Its existential theory with constants is decidable (Szmielew).

## 7. The atlas over every global field

Codes: **C1** many-one Σ⁰₁-complete; **H1** Σ⁰₁-hard; **D** decidable; **cond.** conditional on the stated input. NF = every number field (status from H10EveryNumberFieldDecidabilityAtlas and later rounds); GFF = every global function field.

| Row | Problem | NF | GFF | Note |
|---|---|---|---|---|
| F1 | H10(K) with K-coefficients | C1 | C1 (Goel Thm C; earlier Pheidas, Videla, Shlapentokh, Eisenträger) | every global field DPRM |
| F1′ | parameter-free H10(K) (integer coefficients) | C1 (ℤ ∅-definable) | C1 (Goel Cor B; Fehm for F_q(t)) | |
| F1″ | infinite proper parameter-free ∃-definable subring, not a field | yes (ℤ) | yes for g ≥ 2 (Thm 3); g ≤ 1 OPEN | K^p is always a definable subfield |
| F2 | H10 over every subring R | H1; ≅ K_{R°} | H1 with parameter u; ≅ K_{R°} (Thm 2) | parameter-free: depends on R (decidable for F_p[t]) |
| F2′ | HTP(O_{K,S}), S arbitrary | ≅ K_{S°} | ≅ K_{S°} (Thm 2) | |
| F3 | Diophantine subsets of R | = ≤_e R° | = ≤_e R° (Thm 2) | |
| F3′ | one polynomial defining the base ring in every subring | one per field (ℤ) | one per (p, g) for F_p[u], all fields at once (Thm 1) | |
| F4 | finitely generated fields of the same characteristic | C1 | C1, parameter-free (Goel Thm A′, Cor B) | |
| F5 | base ring Diophantine in K(t) | cond. (two conjectures) | PROVED: F_p[u] in K(t) (Goel Thm A′) | char p ahead of char 0 |
| F6 | function fields over algebraically closed constants | ℤ[t] in ℂ(t): OPEN | F_p[t] ∃-definable with parameter t; H10 with ℤ[t] C1 (Goel Thm D) | parameter-free decidable (companion packages) |
| F13 | zero of degree ≤ d | C1 | c.e.; hardness OPEN (T9) | |
| L1 | n-block prenex fragments | Σ⁰_n-complete | Σ⁰_n-complete (companion package, Thm 7) | |
| L4 | computable K ↦ definition | OPEN | computable: K ↦ φ_{p,g(K)} (T5) | |
| N3 | absolute unknown count | OPEN | uniform in (p, g); absolute OPEN (T5) | |
| V1 | K-points on varieties | C1 | C1 | |
| V1′ | K-points on smooth quasi-projective varieties | C1 | C1 (Thm 4a) | |
| V2 | smooth projective geometrically integral, fixed dimension | C1 for d ≥ n_K + 2 | cond. (resolution, char ≠ 2) (T8) | gadget unconditional |
| V3 | Hasse principle, projective | C1 | in Σ⁰₁ (Thm 4b); hardness cond. (T8) | |
| V4 | Brauer–Manin sufficiency | C1, d ≥ n_K + 3 | hardness cond. (T8); membership OPEN (theory of F_q((t))) | |
| V11 | curves of genus ≥ 2 | computable (effective Mordell) | isotrivial D; non-isotrivial computable modulo effective Szpiro–Kim (CurveLayerOverGlobalFunctionFields) | Goel does not touch curves |
| V12 | rational points on curves | ≡_T genus-one layer | ≡_T rank function, modulo the same | undecidability carried by dim ≥ 2 modulo T¹ |
| V14 | Mazur-type topology | false at every place | false at every place (companion package, Thm 5) | |
| G1 | Aff, GL₂, SL₂ | C1 | C1 (T7) | |
| G3/G4 | U_n(R), B_n(R), Chevalley rank ≥ 2 over subrings | H1 | H1 (T7 + Thm 2) | |
| G8–G10 | D^×, SL₁(D), SO(q) | C1 (dim 4 non-square disc. OPEN) | char ≠ 2: same as NF; anisotropic dim ≥ 5 does not occur; char 2 OPEN | u-invariant 4 |
| A1 | finite-dimensional algebras | D iff A·A = 0, else C1 | same (T6) | |
| A2 | K[G], U(g), Weyl | H1 | H1; Weyl via p-dimensional representations | |
| A3 | Witt ring | C1 with a real place; OPEN totally imaginary | OPEN (totally-imaginary type) | |
| A4 | Brauer group | D | D | |
| M5 | BLIN_r | D for r ≤ 2; C1 for large r | C1 for r ≥ ν(p,g) + O(1); BLIN₂(O_{K,S}) cond. (Voloch orbits) | |

## 8. Earlier open entries of this repository that Goel's paper closes

1. **GlobalFunctionFieldDPRMAndBilinearFeasibility.** That package was conditional on Pasten–Vidaux and restricted to q ≡ 3 mod 4. Its open question 3 (q ≡ 1 mod 4, inseparable cases) is closed. By Goel's Theorem C its Results 1 and 2 (Σ⁰₁-completeness of QBLIN, Diophantine torsion loci of non-isotrivial abelian varieties) hold for every global function field.
2. **PlainHilbertTenthOverFiniteFieldFunctionFields.** "Plain H10(F_p(t)) for fixed p: open" is closed: it is undecidable (Fehm for F_q(t); Goel for every finitely generated field). Its open question 1 is answered negatively by its own Proposition 2.2: there is no algorithm deciding whether an affine F_p-variety without F_p-points contains a geometrically integral curve of geometric genus 0 over F_p. Its question 3 (H10(F_p(t)) ≤_m H10(F_{p^k}(t))) holds trivially, both being 1-complete. By its Proposition 2.3, plain H10 of the perfect closure of F_q(t) is undecidable.
3. **HilbertTenthOverFieldsLaws** (question 5), **HilbertTenthResidueCores** (question 6), **H10EveryNumberFieldConsequencesIndex** ("plain H10 over F_p(t)" in Still open): closed as in item 2.
4. **HilbertTenthFieldInvariantsMap:** the F_p(t) entry is closed. F_p((t)) remains open, and Goel's paper does not reach it.
5. **ParameterFreeHilbertTenthByBaseChangeAndRetraction**, row 3.1: closed in the companion package PointlessCurveRingsAndUniformityLimitsOfFunctionFieldDPRM.
6. **CurveLayerOverGlobalFunctionFields**, Corollary 3: the undecidability it places in dimension ≥ 2 holds even for integer coefficients (Goel Cor B). Its curve results are unchanged.

## 9. T9: points of bounded degree

"f ∈ K[x] has a zero in some extension of degree ≤ d" is c.e. A zero of degree e ≤ d is a solution in K[X]/(h) for some monic h of degree e, which is a K-existential condition on the coefficients of h. Hardness, as over number fields, would follow from a definition of F_p[u] that is sound in every extension of K of degree ≤ d. Goel's φ_{p,g} needs a genus bound, and the genus of degree-d extensions of K is unbounded (Artin–Schreier extensions). The companion package proves that no single formula works along F_p(t)^sep. So the number-field route fails, and hardness is OPEN. A positive answer would follow from a definition of F_p[u] in L whose soundness depends only on [L : K]. A negative answer would need a degree bound d with decidable bounded-degree solvability, which seems unlikely.

## Open questions

1. Is there an infinite proper parameter-free existentially definable subring, not a field, in F_q(t)? In genus 1? (Theorem 3 settles genus ≥ 2.)
2. Is Σ⁰₁-hardness of "zero of degree ≤ d" true over F_q(t) for d ≥ 2?
3. Integer coefficients in Theorem 2: for a fixed infinite subring R, is every Y ≤_e R° Diophantine over R with coefficients in Z? The number-field stabiliser argument needs a finite automorphism group. For genus ≥ 2, End(K) = Aut(K)·Frob^ℕ (Lemma 3.1) may make it work.
4. Resolution-free hardness of the Hasse principle for smooth projective geometrically integral varieties over F_q(t), for example in dimension ≤ 3 where Cossart–Piltant applies: is there an undecidable family of threefolds?
5. Poonen's Châtelet machinery in characteristic 2 with Artin–Schreier norm forms.
6. Decidability of BLIN₂ over rings of S-integers of global function fields, using Voloch's description of unit-equation solutions as finitely many Frobenius orbits.
7. The Witt ring of a global function field (equivalently of a totally imaginary number field): is its Diophantine problem decidable?
8. An absolute bound, independent of g, on the number of unknowns for H10 over global function fields of characteristic p.

## Credits

D. Goel, hexagon:2612.04094 (Theorems A, A′, C, D, Corollary B). A. Fehm, arXiv:2612.11560 and the companion pole-predicate repository. N. Daans, arXiv:2509.02290. J. Demeyer, Invent. Math. 170 (2007). J. Denef (1979). T. Pheidas; C. Videla; A. Shlapentokh; K. Eisenträger. H. Pasten and X. Vidaux, arXiv:2611.31218. M. Bhargava and A. Burungale, arXiv:2611.16130, arXiv:2612.08971. M. Jaswal and J. Ryan, hexagon:2612.01489, hexagon:2612.03500. L. Alpöge et al. (Dec 2026). B. Poonen (JEMS 2009; Ann. of Math. 2010). V. Cossart and O. Piltant (resolution of threefolds). A. Garreta, A. Miasnikov and D. Ovchinnikov, arXiv:1805.02573. E. Bunina, A. Miasnikov and E. Plotkin. W. Szmielew. J. F. Voloch (unit equations in characteristic p). H. Kornblum (Dirichlet's theorem for F_p[T]). H. L. Schmid; H. Stichtenoth (automorphisms of function fields). M. Greenberg (rational points over henselian rings). S. Lang and A. Weil. Myhill; Friedberg. Earlier packages in this repository: H10EveryNumberFieldDecidabilityAtlas and its round indices, HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField, DiophantineSetsOverSubringsOfNumberFieldsAreEnumerableFromTheRing, GlobalFunctionFieldDPRMAndBilinearFeasibility, CurveLayerOverGlobalFunctionFields, PlainHilbertTenthOverFiniteFieldFunctionFields, ParameterFreeHilbertTenthByBaseChangeAndRetraction, HilbertTenthOverFieldsLaws, HilbertTenthResidueCores, HilbertTenthFieldInvariantsMap, FiniteDimensionalAlgebrasOverEveryNumberFieldHaveUndecidableEquationsExactlyWhenTheProductIsNonzero, UnitDilationLawOverEveryNumberField, RotationGroupsOfEveryQuadraticFormOfDimensionThreeOrAtLeastFiveHaveUndecidableExistentialTheoryOverEveryNumberField, NormOneQuaternionGroupsAndFourDimensionalRotationGroupsHaveUndecidableExistentialTheoryOverEveryNumberField, FewLeftUnknownsOverEveryNumberField, and the companion packages PointlessCurveRingsAndUniformityLimitsOfFunctionFieldDPRM and FunctionFieldHilbertTenthFrontierAfterGoel.
