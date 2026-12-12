# Number-field residue fields force undecidable Hilbert's tenth problem: proofs

Status: written proof, not independently audited.

## 0. Conventions and inputs

All fields have characteristic 0 unless stated. For a field L, **H10(L)** is the set of finite systems of polynomial equations with integer coefficients (no parameters) that have a solution in L. Since a ≠ 0 ⇔ ∃w (aw = 1), H10(L) is many-one equivalent to the existential theory Th∃(L). Reductions are many-one (≤_m) unless written ≤_T. "Σ⁰₁-hard" means every computably enumerable set many-one reduces to it; "Σ⁰₁-complete" means Σ⁰₁-hard and computably enumerable. A valuation may be trivial. Lv is the residue field of (L, v), O_v the valuation ring, 𝔪_v its maximal ideal.

**(★)** For every number field K, ℤ is a Diophantine subset of K; hence H10(K) is Σ⁰₁-complete. Source: abc over every number field (Alpöge et al., Dec 2026, confirmed) with Bhargava–Burungale arXiv 2612.08971, Corollary 1.4 (Theorem B with Lemma 5.1). The Σ⁰₁-completeness follows from DPRM: a Diophantine equation over ℤ is solvable in ℤ iff the system obtained by adding the defining formula of ℤ for each unknown is solvable in K.

**Poonen's theorem** (B. Poonen, *Existence of rational points on smooth projective varieties*, J. Eur. Math. Soc. 11 (2009), Theorem 1.3; statement read at source). Let k be a number field, X a projective k-variety and U ⊆ X an open subvariety. There are a regular projective k-variety Y and a morphism π: Y → X with π(Y(k)) = U(k). Moreover there is an algorithm constructing (Y, π) from (k, X, U). (Effectivity is §8 of that paper; it uses Parshin's effective bound on the number of points in Faltings' theorem, not the points themselves.)

**Parameter removal** (HilbertTenthResidueCores, Proposition 1; proof recalled in §1). For any field L and a tuple a of elements of L algebraic over ℚ, Th∃(L, a) ≤_m Th∃(L).

**Going down** (HilbertTenthResidueCores, Proposition 2(b)). If L′ = L(α) with α algebraic over ℚ, then H10(L′) ≤_m H10(L) (Weil restriction along the minimal polynomial of α over L, whose coefficients are algebraic over ℚ, followed by parameter removal).

## 1. Parameter removal (recalled)

Let θ ∈ L be algebraic over ℚ with minimal polynomial h, and let R be the (finite) set of roots of h in L. For r ∈ R let tp(r) be the set of parameter-free existential formulas true of r in L. *Antichain lemma:* if tp(θ) ⊆ tp(θ′) for θ, θ′ ∈ R then tp(θ) = tp(θ′) (compactness gives an elementary extension L* ⪰ L and an embedding f: L → L* with f(θ) = θ′; f permutes R, and following the cycle through θ gives equality). Let θ_1, …, θ_s be the roots with tp(θ_j) ≠ tp(θ), choose existential ψ_j ∈ tp(θ) ∖ tp(θ_j) and put ψ = ∧ψ_j. If a = g(θ) with g ∈ ℚ[x], then for existential φ: L ⊨ φ(g(θ)) ⇔ L ⊨ ∃x (h(x) = 0 ∧ ψ(x) ∧ φ(g(x))). The formula ψ depends on L but not on φ, so the map φ ↦ ∃x(…) is computable.

## 2. The projective transfer

**Theorem 2.1.** Let F be a number field, L ⊇ F a field and v a valuation on L such that the residue map restricts to an isomorphism F → Lv (that is, O_v ⊇ F and O_v = F ⊕ 𝔪_v). Then H10(F) ≤_m H10(L). If constants from F are allowed, the reduction H10(F) → Th∃(L, F) is the same computable map for all such (L, v).

*Proof.* Let S be a system over ℤ, and let U_S ⊆ 𝔸^n_F be the affine F-variety it defines; let X_S be its projective closure in ℙ^n_F (computable, e.g. by a Gröbner basis of the homogenisation of the ideal). By Poonen's theorem compute a projective F-variety Y_S ⊆ ℙ^N_F and π: Y_S → X_S with π(Y_S(F)) = U_S(F). Let σ_S be the existential sentence with constants from F expressing "Y_S has a point": the disjunction, over the standard affine charts of ℙ^N, of the dehomogenised equations of Y_S. It is computable from S.

Claim: S has a solution in F ⇔ L ⊨ σ_S.

(⇒) If S has an F-solution then U_S(F) ≠ ∅, so Y_S(F) ≠ ∅, and Y_S(F) ⊆ Y_S(L).

(⇐) Let y ∈ Y_S(L). The valuation is trivial on F (F is algebraic over ℚ and the residue characteristic is 0), so O_v is an F-algebra. Y_S is proper over F, so by the valuative criterion of properness (which holds for arbitrary valuation rings) the point Spec L → Y_S extends to Spec O_v → Y_S. Composing with Spec(O_v/𝔪_v) → Spec O_v and the F-isomorphism O_v/𝔪_v ≅ F gives an F-point of Y_S. Then π of that point lies in U_S(F), so S has an F-solution.

The constants from F in σ_S are algebraic over ℚ, so §1 converts σ_S into a parameter-free existential sentence, computably in S (the formula ψ of §1 is fixed once L is fixed). ∎

*Remark 2.2.* Theorem 2.1 is the many-one form of HilbertTenthResidueCores Proposition 8.2, which used only the Turing reduction stated in Theorem 1.1 of Poonen's paper. Using Theorem 1.3 directly (projective Y with π(Y(k)) = U(k)) removes both the Turing step and any need for the Anscombe–Fehm "no embedded residue" property. In particular it covers totally imaginary F unconditionally, which was the conditional clause of HilbertTenthResidueCores Theorem 9.

## 3. Number-field residue fields

**Theorem 3.1.** Let L be a field (of any characteristic) with a valuation v whose residue field Lv is a number field E. Then H10(E) ≤_m H10(L). With (★), H10(L) is Σ⁰₁-hard, and Σ⁰₁-complete whenever L has a computable presentation (more generally, whenever H10(L) is computably enumerable).

*Proof.* Lv has characteristic 0, so L has characteristic 0 and v is trivial on ℚ. Let A be the relative algebraic closure of ℚ in L. Every a ∈ A∖{0} satisfies an equation over ℚ, on which v is trivial, so v(a) = 0; hence the residue map embeds A into E, and A is a number field. Write Ā for its image and choose γ ∈ E with E = Ā(γ). Let g ∈ A[x] be the monic polynomial whose image in Ā[x] is the minimal polynomial of γ over Ā. Then g is irreducible over A and γ is a simple root of the reduction ḡ.

Let (L^h, v^h) be a henselization; it is an immediate extension, so L^h v^h = E. By Hensel's lemma g has a root γ̃ ∈ L^h with residue γ. Put L_1 = L(γ̃) ⊆ L^h and F = A(γ̃) ⊆ L_1. The residue field of v^h restricted to L_1 lies between Lv = E and L^h v^h = E, so it is E. The residue map F → E is a field homomorphism, hence injective, and its image contains Ā and γ, so it is an isomorphism F → E = L_1 v. Theorem 2.1 gives H10(F) ≤_m H10(L_1), and going down gives H10(L_1) ≤_m H10(L) because γ̃ is algebraic over ℚ. Finally H10(F) = H10(E) since F ≅ E.

With (★), H10(E) is Σ⁰₁-complete, so H10(L) is Σ⁰₁-hard. If L is computably presented, H10(L) is computably enumerable, hence Σ⁰₁-complete. ∎

Let 𝒩 be the class of fields of characteristic 0 admitting a valuation whose residue field is a number field (the trivial valuation is allowed, so 𝒩 contains every number field).

**Proposition 3.2 (closure properties of 𝒩).**
(a) If L ∈ 𝒩 and L′ ⊆ L is a subfield, then L′ ∈ 𝒩.
(b) If L ∈ 𝒩 and L′/L is finitely generated, then L′ ∈ 𝒩. More generally if L′ = L(T) for any set T of independent transcendentals, or L′/L is finite, or a composite of these.
(c) If L carries a valuation w whose residue field Lw lies in 𝒩, then L ∈ 𝒩.
(d) Consequently: every finitely generated field of characteristic 0; every field between a number field F and F((t)), the iterated Laurent series F((t_1))…((t_n)), a Hahn field F((t^Γ)) or the Puiseux series over F; every henselian field of residue characteristic 0 with residue field in 𝒩; F(t_i : i ∈ I) for any index set I; all lie in 𝒩.

*Proof.* (a) The restriction of v to L′ has residue field contained in Lv, and a subfield of a number field is a number field.
(c) The composite valuation (v on Lw composed with w) has residue field (Lw)v, a number field.
(b) For L′ = L(t), the Gauss extension w of v (w(Σa_i t^i) = min v(a_i)) has residue field Lv(t̄); compose with the t̄-adic valuation on Lv(t̄), whose residue field is Lv, and use (c). Induct for finitely many variables. For an arbitrary set T, well-order it and embed L(T) into the Hahn field L((t^Γ)) with Γ = ⊕_T ℤ ordered lexicographically, by t ↦ t^{e_t}; the t-adic valuation has residue field L, compose with v by (c). For L′/L finite, any extension of v to L′ has residue field finite over Lv, a number field. A finitely generated extension is a finite extension of a purely transcendental one.
(d) A finitely generated K of characteristic 0 is a finite extension of ℚ(t_1, …, t_n) ∈ 𝒩 by (b). The Laurent, Hahn and Puiseux fields over F carry the t-adic valuation with residue field F, and intermediate fields follow from (a). Henselian fields: by (c). ∎

**Corollary 3.3 (finitely generated fields).** Every finitely generated field of characteristic 0 has Σ⁰₁-complete H10.

*Proof.* Proposition 3.2(d), Theorem 3.1, and computable presentability of finitely generated fields. ∎

A more geometric description of the reduction, for K = F(V) with V a smooth geometrically integral variety over a number field F: for any closed point P ∈ V with residue field κ(P), the completed local ring is κ(P)[[x_1, …, x_n]] (Cohen), K embeds into κ(P)((x_1))…((x_n)), and the restricted rank-n valuation has residue field κ(P). So H10(κ(P)) ≤_m H10(K) for every closed point P: **residue-core going down holds from every number field over which V has a point**, with no condition on real places.

**Corollary 3.4 (examples).** (i) The function field K_0 of x² + y² + 1 = 0 over ℚ (HilbertTenthResidueCores Example 12): H10(K_0) is Σ⁰₁-complete. (ii) For every number field F: F(t_1, …, t_n), F((t)), F(t)^h, iterated Laurent, Hahn and Puiseux series over F, and every field between F and one of these, have Σ⁰₁-hard H10, Σ⁰₁-complete for those with computably enumerable H10 (F((t)) included, since Th∃(F((t))) = Th∃(F(t)^h) by Ax–Kochen–Ershov). (iii) The function field of every curve over every number field, including curves of genus ≥ 2 with no rational point over their field of constants.

*Proof.* (i) The point (i, 0) has residue field ℚ(i). The rest is Theorem 3.1 with Proposition 3.2. For (ii) the c.e. claim for F((t)): the relative algebraic closure F(t)^h of F(t) in F((t)) is an elementary substructure (Ax–Kochen–Ershov) and has a computable presentation. ∎

**Corollary 3.5 (henselian equality).** Let (K, v) be a henselian field of equal characteristic 0 whose residue field is a number field E. Then H10(K) ≡_T H10(E) ≡_T ∅′.

*Proof.* ≥ by Theorem 3.1. ≤ by Anscombe–Fehm (Algebra & Number Theory 10 (2016), Theorem 6.5, Corollary 7.4): the existential theory of K is computably enumerable relative to Th∃(E). ∎

## 4. Where the class 𝒩 stops

**Proposition 4.1.** (a) If L ∈ 𝒩 then the relative algebraic closure of ℚ in L is a number field. (b) The converse fails: for every number field F there is a field L of characteristic 0 whose relative algebraic closure of ℚ is F and whose H10 is decidable; such L is not in 𝒩. (c) Membership in 𝒩 is sufficient but not necessary for Σ⁰₁-completeness: for a computably enumerable non-computable set S of primes, L_S = ℚ(√p : p ∈ S) is an algebraic field outside 𝒩 with Σ⁰₁-complete H10.

*Proof.* (a) was shown in the proof of Theorem 3.1. (b) Every field has a regular extension that is pseudo-algebraically closed (Fried–Jarden, *Field Arithmetic*, the existence theorem for regular PAC extensions). Let L be such an extension of F. For PAC fields H10(L) ≡_tt Root(L) (TameFieldsHilbertTenthTransfer, Result 1), and Root(L) = Root(F) because L/F is regular; Root(F) is computable. If L were in 𝒩, Theorem 3.1 would make H10(L) Σ⁰₁-hard. (c) L_S is algebraic and infinite, so by (a) it is not in 𝒩. It has a computable presentation (enumerate S and adjoin square roots; Root(L_S) is c.e.), so H10(L_S) is c.e. (HilbertTenthFieldInvariantsMap, Result H). By Kummer theory a prime p is a square in L_S iff p ∈ S, so S ≤_m H10(L_S). Choose S of degree ∅′ among c.e. sets that are m-complete, e.g. the set of primes p_n with n in the halting set. ∎

So among fields of characteristic 0, the undecidability coming from (★) is exactly inherited along number-field residue places. Fields without such a place behave differently: algebraic fields (all residue places trivial) and fields with infinite algebraic constant field (ℚ^ab(t), ℚ^tr(t), ℂ(t), ℝ(t)) fall outside, and for them (★) gives nothing directly. See the companion package on infinite algebraic extensions.

## 5. What (★) does not give here

- Positive characteristic: H10 of 𝔽_p(t) is untouched; Theorem 2.1 needs a number-field residue.
- A single reduction formula uniform in L (as in Anscombe–Fehm's θ_F) for totally imaginary F: our reduction is uniform in L only when constants from F are allowed.
- Whether ℤ is Diophantine in F(V): for F((t)) it is not (Fehm: ℚ((t)) and F((t)) are large and perfect, so they have no infinite existentially definable subset inside a proper subfield). For F(t) and F(V) it remains open; Corollary 3.3 does not need it.

## References

L. Alpöge et al. (Dec 2026, confirmed). M. Bhargava, A. Burungale, arXiv 2611.16130 and arXiv 2612.08971 (Theorem B, Lemma 5.1, Corollary 1.4). B. Poonen, Existence of rational points on smooth projective varieties, J. Eur. Math. Soc. 11 (2009), Theorem 1.3 and §8. S. Anscombe, A. Fehm, Algebra & Number Theory 10 (2016). A. Fehm, Subfields of ample fields, J. Algebra 323 (2010). M. Fried, M. Jarden, Field Arithmetic. J. Ax, S. Kochen, Yu. Ershov (AKE). I. S. Cohen (structure of complete local rings). P. Koymans, C. Pagano; L. Alpöge, M. Bhargava, W. Ho, A. Shnidman (rings of integers). Companion packages: HilbertTenthResidueCores, HilbertTenthOverFieldsLaws, TameFieldsHilbertTenthTransfer, HilbertTenthFieldInvariantsMap.
