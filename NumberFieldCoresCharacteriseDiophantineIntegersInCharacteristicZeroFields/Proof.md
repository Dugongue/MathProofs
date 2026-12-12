# Number-field cores characterise Diophantine integers in fields of characteristic 0: proofs

Status: written proof, not independently audited.

## 0. Conventions and inputs

All fields have characteristic 0. A subset X ⊆ L^k is *Diophantine in L* if X = {x ∈ L^k : ∃y ∈ L^m Φ(x, y) = 0} for a finite system Φ of polynomials with coefficients in L. If the coefficients are integers, the definition is *parameter-free*. Conjunctions are systems, a disjunction is a product, and a ≠ 0 is ∃w (aw = 1). Finite unions, finite intersections, images under polynomial maps and projections of Diophantine sets are Diophantine.

A *number field* is a finite extension of ℚ inside a fixed algebraic closure. For a field L, "K ⊆ L" for a number field K means a subfield of L.

**(★)** For every number field K, ℤ is Diophantine in K. Source: Alpöge et al. (Dec 2026, confirmed), abc over every number field, with Bhargava–Burungale, arXiv 2612.08971, Theorem B and Corollary 1.4.

**(U) Subring-uniform definition** (companion package HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField, Corollary 2.2, which uses (★)). For every number field K there are m and F_K ∈ ℤ[X, W_1, …, W_m] such that for every subring R ⊆ K containing 1 and every b ∈ R:

  b ∈ ℤ ⟺ ∃w ∈ R^m F_K(b, w) = 0,

and for b ∈ ℤ the witnesses w can be taken in ℤ^m.

## 1. The sandwich lemma

**Lemma 1.1.** Let K be a number field and D a set with ℤ ⊆ D ⊆ K. Then

  ℤ = {b ∈ D : ∃w ∈ D^m F_K(b, w) = 0}.

*Proof.* If b ∈ ℤ, then b ∈ D, and (U) applied to R = ℤ gives w ∈ ℤ^m ⊆ D^m with F_K(b, w) = 0. Conversely, if b ∈ D and w ∈ D^m with F_K(b, w) = 0, then b ∈ K and w ∈ K^m, and (U) applied to R = K gives b ∈ ℤ. ∎

The point is that D need not be a ring. Over K itself the lemma is just (★). Its use is that a Diophantine set squeezed between ℤ and a number field already carries the whole definition, whatever ambient field it sits in.

## 2. The core criterion

**Theorem 2.1.** For a field L of characteristic 0 the following are equivalent.
1. ℤ is Diophantine in L.
2. ℕ is Diophantine in L.
3. ℚ is Diophantine in L.
4. Every number field K ⊆ L is Diophantine in L.
5. Some number field K ⊆ L is Diophantine in L.
6. (*Core*) There are a number field K and a set D, Diophantine in L, with ℕ ⊆ D ⊆ K.
7. (*Dense core*) There are a number field K and a set T, Diophantine in L, with T ⊆ K and T ∩ ℕ of positive lower density.

If L is algebraic over ℚ, the definitions in 1–3 can be taken parameter-free. If the data in 6 or 7 are parameter-free, so is the resulting definition of ℤ.

*Proof.* 1 ⇒ 2: by Lagrange, ℕ = {a² + b² + c² + d² : a, b, c, d ∈ ℤ}. 2 ⇒ 1: ℤ = ℕ ∪ (−ℕ). 1 ⇒ 3: ℚ = {a/b : a, b ∈ ℤ, b ≠ 0}. 3 ⇒ 4: if ω_1, …, ω_d is a ℚ-basis of K, then K = {Σ q_i ω_i : q_i ∈ ℚ}, with parameters ω_i ∈ L. 4 ⇒ 5: take K = ℚ. 5 ⇒ 6: take D = K.

6 ⇒ 1: D′ = D ∪ (−D) is Diophantine and ℤ ⊆ D′ ⊆ K. By Lemma 1.1, b ∈ ℤ iff ∃w_1, …, w_m (b ∈ D′ ∧ w_1 ∈ D′ ∧ … ∧ w_m ∈ D′ ∧ F_K(b, w) = 0). This is Diophantine in L. F_K has integer coefficients, so no parameters are added.

6 ⇒ 7: take T = D.

7 ⇒ 6: put T′ = T ∪ {0, 1}, which is Diophantine, and S = T′ ∩ ℕ. S contains 0 and 1 and has positive lower density, so its Schnirelmann density σ(S) = inf_{k≥1} #{n ∈ S : 1 ≤ n ≤ k}/k is positive. (For k below a threshold k_0 the count is at least 1, so the ratio is at least 1/k_0; beyond k_0 it is at least half the lower density.) By Schnirelmann's theorem, S is an additive basis of finite order h: every n ∈ ℕ is a sum of h elements of S. Put D = {t_1 + ⋯ + t_h : t_i ∈ T′}. It is Diophantine, contained in K, and contains ℕ.

Parameter-freeness for algebraic L: Lemma 4.1 of the companion package UniformDiophantineIntegersAcrossNumberFields removes parameters from any definition of ℤ in an algebraic field. ∎

Criterion 7 is the form in which Garcia-Fritz and Pasten (arXiv 2208.11616, Lemma 2.3) treat ℚ inside ℚ(z). Their argument ends with "taking fractions", which only works when T ⊆ ℚ. Lemma 1.1 removes this restriction: any number field K can serve as the container. The cost is (★).

**Corollary 2.2 (every listable set).** If ℤ is Diophantine in L and K ⊆ L is a number field, then every listable subset of K^k is Diophantine in L.

*Proof.* Encode x ∈ K^k by its rational coordinates in a ℚ-basis of K. A listable subset X ⊆ K^k gives a listable set of tuples of integers (numerators and denominators of the coordinates), which is Diophantine over ℤ by DPRM. Relativise the integer variables to ℤ ⊆ L (Diophantine by hypothesis) and recover x from the coordinates with the basis elements as parameters. ∎

## 3. Going down along finite extensions

**Theorem 3.1.** Let L ⊆ L′ be fields of characteristic 0 with [L′ : L] = d finite. If ℤ is Diophantine in L′, then ℤ is Diophantine in L. The parameters of the new definition are the old parameters, written in coordinates, and the coefficients of the minimal polynomial over L of a primitive element α of L′/L.

*Proof.* Let ℤ = {x ∈ L′ : ∃y ∈ L′^m Φ(x, y) = 0}. Write y_j = Σ_{i<d} y_{ij} α^i with y_{ij} ∈ L, expand each equation of Φ(x, y) for x ∈ L, and reduce modulo the minimal polynomial μ of α over L. Each equation becomes Σ_{i<d} G_i(x, (y_{ij})) α^i = 0, where the G_i are polynomials over L, and this holds iff all G_i vanish. So for x ∈ L: x ∈ ℤ ⟺ ∃(y_{ij}) ∈ L^{dm} with all G_i(x, y_{ij}) = 0. ∎

**Corollary 3.2.**
(a) Let L be an algebraic field and L′ a finite extension of L. If ℤ is Diophantine in L′, it is Diophantine in L, parameter-free. So the class of algebraic fields with Diophantine ℤ is closed under passing to subfields of finite index.
(b) Let F be a number field and V a geometrically integral variety over F of dimension n. If ℤ is Diophantine in F(V), then ℤ is Diophantine in ℚ(t_1, …, t_n), with parameters among t_1, …, t_n.
(c) If ℤ is Diophantine in F(t) for some number field F by a parameter-free definition, then ℤ is Diophantine in ℚ(t) by a parameter-free definition.

*Proof.* (a) Theorem 3.1, then parameter removal in algebraic fields. (b) Choose a transcendence basis t_1, …, t_n of F(V) over ℚ. Then F(V) is finite over ℚ(t_1, …, t_n), and the coefficients of the relevant minimal polynomial lie in ℚ(t_1, …, t_n). (c) Let θ be a primitive element of F with minimal polynomial μ ∈ ℚ[x]. Since F and ℚ(t) are linearly disjoint over ℚ, μ stays irreducible over ℚ(t), and F(t) = ℚ(t)(θ). The proof of Theorem 3.1 uses only the coefficients of μ, which are rational. ∎

So among rational function fields over number fields, ℚ(t) is the hardest case: a parameter-free Diophantine definition of ℤ in any F(t) yields one in ℚ(t).

## 4. Where cores cannot exist, and where the question is open

**Proposition 4.1 (large fields).** If L is large (ample) and perfect and L is not itself a number field, then L has no core. In particular ℤ is not Diophantine in ℚ̄, in ℚ^tr, in any totally S-adic field, or in any PAC, PRC or PpC field of characteristic 0.

*Proof.* A large perfect field has no infinite existentially definable subset contained in a proper subfield (A. Fehm, J. Algebra 323 (2010)). A core D is infinite and lies in K ∩ L. If L is not a number field, then K ∩ L is a proper subfield of L. ∎

**Proposition 4.2 (the Northcott property does not help).** There are infinite algebraic fields with the Northcott property in which ℤ is not Diophantine.

*Proof.* Fehm (arXiv 1708.06599) constructs an algebraic field that is pseudo-algebraically closed and has the Northcott property. PAC fields are large, so Proposition 4.1 applies. ∎

So "small" in the sense of heights is not the relevant smallness. The relevant obstruction is largeness, and Theorem 2.1 says exactly what must replace it: an infinite Diophantine set of bounded degree.

**Remark 4.3 (rational function fields are not large).** For a number field F, the field F(t) is not large: a smooth projective curve C over F of genus at least 2 with an F-point has C(F(t)) = C(F), because there is no non-constant map P¹ → C, and C(F) is finite by Faltings. So Proposition 4.1 gives nothing for F(t), and indeed function fields have many infinite Diophantine subsets of bounded degree: for an elliptic curve E over F of positive rank, x(E(F(t))) = x(E(F)) is an infinite Diophantine subset of F(t) contained in F. Whether some such set contains a positive-density set of integers is exactly the question of Theorem 2.1(7). The companion package TwoEllipticSurfaceConjecturesMakeIntegersDiophantineInEveryUnirationalFunctionFieldOverANumberField follows this route.

**Remark 4.4 (non-big algebraic fields).** Mazur, Rubin and Shlapentokh (arXiv 2303.02521, Theorem 4.8 and Corollary 1.10) define ℤ in the ring of integers of every non-big algebraic field by one ∀∀∃…∃ formula. For non-big Galois fields, and for the compositum ℚ^(d) of all fields of degree at most d, the ring of integers is first-order definable in the field, so ℤ is first-order definable there. Whether ℤ is Diophantine in any of these fields is open. By Theorem 2.1, the question is whether such a field has a Diophantine core.

**Corollary 4.5 (the multiquadratic top question).** For S ⊆ ℕ let K_S be the multiquadratic field of AlgebraicFieldsHilbertTenthSpectrum, Theorem 10. That theorem gives H10(K_S) ≡_1 Root(K_S)′ once ℤ is Diophantine in K_S. By Theorem 2.1, this hypothesis holds iff some Diophantine subset of K_S that is contained in a number field meets ℕ in a set of positive lower density. By Corollary 3.2(a), it suffices to find such a set in any finite extension of K_S.

## References

L. Alpöge et al. (Dec 2026, confirmed). M. Bhargava, A. Burungale, arXiv 2612.08971. N. Garcia-Fritz, H. Pasten, A Diophantine definition of the constants in ℚ(z), arXiv 2208.11616 (Lemma 2.3). A. Fehm, Subfields of ample fields. Rational maps and definability, J. Algebra 323 (2010). A. Fehm, Three counterexamples concerning the Northcott property of fields, arXiv 1708.06599. B. Mazur, K. Rubin, A. Shlapentokh, Defining ℤ using unit groups, arXiv 2303.02521. L. G. Schnirelmann (additive bases; see M. Nathanson, Elementary Methods in Number Theory, §11.3). G. Faltings. Y. Matiyasevich; M. Davis, H. Putnam, J. Robinson (DPRM). Companion packages: HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField, UniformDiophantineIntegersAcrossNumberFields, AlgebraicFieldsHilbertTenthSpectrum.
