# How uniform can a Diophantine definition of ℤ across number fields be? Proofs

Status: written proof, not independently audited.

## 0. Setting

**(★)** For every number field K, ℤ is a Diophantine subset of K. Source: abc over every number field (Alpöge et al., Dec 2026, confirmed) and Bhargava–Burungale, arXiv 2612.08971, Corollary 1.4. The definition produced there depends on K, through auxiliary fields, prime sets and pole bounds, and possibly uses parameters from K.

A *formula* means a positive existential formula φ(x) = ∃y Φ(x, y) in the language of rings, with Φ a finite system of polynomial equations. φ is *parameter-free* if Φ has integer coefficients. For a field L, φ(L) is the set it defines. Number fields are subfields of a fixed algebraic closure ℚ̄. A family 𝒦 of number fields is *cofinal* in an algebraic field L if every K ∈ 𝒦 is contained in L and every finite subset of L lies in some K ∈ 𝒦.

## 1. Parameters can be dropped

**Proposition 1.1.** If ℤ is Diophantine in a number field K with parameters from K, it is Diophantine in K without parameters.

*Proof.* Let ℤ = φ(K; a) with a ∈ K^r. Write K = ℚ(θ), with θ a root of the irreducible h ∈ ℤ[t] and a = g(θ) for some g ∈ ℚ[t]^r. Put φ′(x) := ∃t (h(t) = 0 ∧ φ(x; g(t))), with denominators of g cleared by an inverse witness. Every root of h in K is τ(θ) for some τ ∈ Aut(K), because ℚ(τθ) = K. Then φ(K; g(τθ)) = τ(φ(K; g(θ))) = τ(ℤ) = ℤ. Hence φ′(K) = ⋃_τ τ(ℤ) = ℤ. ∎

So "uniformity" below concerns parameter-free formulas, and parameter-free definitions exist for every K.

## 2. Compactness along cofinal families

**Theorem 2.1.** Let L be an algebraic extension of ℚ, 𝒦 a cofinal family of number fields in L, and φ a parameter-free formula.
(a) If φ(K) ⊆ ℤ for every K ∈ 𝒦, then φ(L) ⊆ ℤ.
(b) If ℤ ⊆ φ(K_0) for some number field K_0 ⊆ L, then ℤ ⊆ φ(L).
(c) In particular, if φ(K) = ℤ for every K ∈ 𝒦, then φ(L) = ℤ, so ℤ is Diophantine in L.

*Proof.* (a) If x ∈ φ(L) with witnesses y, the finite set {x, y} lies in some K ∈ 𝒦, so x ∈ φ(K) ⊆ ℤ. (b) Existential formulas go up: φ(K_0) ⊆ φ(L). (c) Combine. ∎

**Corollary 2.2 (no uniform definition along large fields).** Let L be an infinite algebraic extension of ℚ that is large, for example:
- ℚ̄;
- the field ℚ^tr of totally real algebraic numbers;
- the field ℚ^{tp} of totally p-adic numbers;
- a field of totally S-adic numbers;
- any PAC, PRC or PpC algebraic field.

Then no parameter-free formula defines ℤ in every number field of a cofinal family in L. More precisely, if φ(K_0) ⊇ ℤ for one number field K_0 ⊆ L, then some number field K with K_0 ⊆ K ⊆ L has φ(K) ⊄ ℤ.

*Proof.* A large perfect field has no infinite existentially definable subset contained in a proper subfield (Fehm, Subfields of ample fields, J. Algebra 323 (2010)). ℤ is infinite and lies in the proper subfield ℚ ⊊ L, so ℤ is not Diophantine in L. If φ(K) ⊆ ℤ held for every K with K_0 ⊆ K ⊆ L, these K form a cofinal family, and Theorem 2.1 would give φ(L) = ℤ. For L = ℚ̄ there is also an elementary argument: existentially definable subsets of an algebraically closed field are constructible, hence finite or cofinite (Chevalley). Largeness of the listed fields is standard: algebraically closed, PAC, PRC and PpC fields are large, and the totally S-adic fields are PSC (Pop; Fried–Haran–Völklein). ∎

Special cases:
- *All number fields* (L = ℚ̄): no single formula defines ℤ in every number field.
- *All totally real fields* (L = ℚ^tr): this recovers Bhargava–Burungale's Remark 4.4, without the decidability theorem for ℚ^tr.
- *All number fields in which a fixed prime p splits completely* (L = ℚ^{tp}): again no uniform formula.

**Proposition 2.3 (bounded degree is not obstructed this way).** For each d, a family of number fields of degree ≤ d is cofinal in no infinite algebraic field. So Theorem 2.1 gives no obstruction to a formula defining ℤ uniformly in all number fields of degree ≤ d.

*Proof.* An infinite algebraic L contains number fields of every degree in an unbounded set, since it contains elements of unbounded degree. A finite subset of L generating a field of degree > d lies in no member of the family. ∎

**Proposition 2.4 (uniformity with parameters equals bounded shape).** Fix d. The following are equivalent.
(i) There is a formula Ψ(x; c) with parameter variables c such that every number field K of degree d has some c_K ∈ K^r with Ψ(K; c_K) = ℤ.
(ii) There are N and D such that every number field K of degree d has a Diophantine definition of ℤ, with parameters, using at most N variables and polynomials of total degree at most D.

*Proof.* (i) ⇒ (ii) is clear. For (ii) ⇒ (i), reduce first to a single equation. Over K, a system of k equations is equivalent to the single equation N(f_1, …, f_k) = 0, where N is the norm form (anisotropic) of a field extension of K of degree k; a system is equivalent to a basis of its linear span, so k is at most the number of monomials of degree ≤ D in N variables, and the resulting shape (N′ variables, degree D′) is bounded in terms of N and D. The coefficients of N lie in K and become parameters. Take Ψ(x; c) := ∃y Σ_μ c_μ μ(x, y) = 0, where μ runs over the monomials of degree ≤ D′ in N′ variables. ∎

Neither (i) nor (ii) is known for any d ≥ 2. Bhargava–Burungale (Corollary 1.1(2)) bound the number of variables by a constant N_K that depends on K.

## 3. How hard is it to recognise or find a definition?

Fix a number field K with a computable presentation, for example K = ℚ[t]/(h). Let

  Def(K) = {φ : φ(K) = ℤ},  Sound(K) = {φ : φ(K) ⊆ ℤ},

as sets of codes of parameter-free formulas.

**Theorem 3.1.** For every number field K:
(a) Sound(K) is Π⁰₁-complete;
(b) Def(K) is Π⁰₂-complete, even restricted to sound formulas: deciding whether a formula in Sound(K) defines all of ℤ is Π⁰₂-complete;
(c) a function K ↦ φ_K ∈ Def(K), defined on all number fields given by minimal polynomials, can be computed from ∅″.

*Proof.* Upper bounds. φ ∈ Sound(K) iff for all x ∈ K and all tuples y ∈ K, Φ(x, y) = 0 implies x ∈ ℤ. Equality in K and membership x ∈ ℤ are decidable from coordinates in a ℚ-basis, so this is Π⁰₁. ℤ ⊆ φ(K) iff for every n there are y with Φ(n, y) = 0, which is Π⁰₂. So Def(K) is Π⁰₂, and searching for the least φ ∈ Def(K) is computable in ∅″, uniformly in K. (★) guarantees that the search terminates.

Lower bounds. Fix, by (★) and Proposition 1.1, a parameter-free φ_ℤ with φ_ℤ(K) = ℤ. By DPRM, uniformly in an index e, there is P_e ∈ ℤ[x, z_1, …, z_k] with {x ∈ ℤ : ∃z ∈ ℤ^k P_e(x, z) = 0} = A_e := {x ∈ ℤ : |x| ∈ W_e}. Put

  φ_e(x) := ∃z ( φ_ℤ(x) ∧ φ_ℤ(z_1) ∧ … ∧ φ_ℤ(z_k) ∧ P_e(x, z) = 0 ).

Then φ_e(K) = A_e ⊆ ℤ, so φ_e ∈ Sound(K) always. Also φ_e ∈ Def(K) iff W_e = ℕ. The set {e : W_e = ℕ} is Π⁰₂-complete, which proves (b). For (a), let H be the halting set, and let χ_H(e) be a Diophantine condition over K equivalent to e ∈ H; it exists by the same device, with e substituted as an integer constant. Put ψ_e(x) := φ_ℤ(x) ∨ (2x = 1 ∧ χ_H(e)); a disjunction of systems is a product of equations. Then ψ_e ∈ Sound(K) iff e ∉ H. ∎

Whether a choice function K ↦ φ_K can be computable, or computable from ∅′, is open. A computable choice would give a many-one reduction from H10(ℤ) to H10(K) that is uniform in the presentation of K. The converse is not clear.

**Remark 3.2 (effective dependence on the discriminant).** In Corollary 1.4 of Bhargava–Burungale, the height exponent ε = 1/(4[K:ℚ]) in hypothesis (1.1) is explicit. The constant C comes from abc over K, and the auxiliary data in Theorem B are chosen by existence arguments. We found no bound on the number of variables or the degree of φ_K in terms of [K:ℚ] and disc K, and give none. Proposition 2.4 shows that any such bound for fixed degree d would yield a uniform definition with parameters.

## 4. Infinite algebraic fields: what the compactness route needs

**Lemma 4.1 (parameter removal for definitions in algebraic fields).** Let L be algebraic over ℚ. If ℤ = φ(L; a) for a formula φ and parameters a ∈ L^r, then ℤ = φ′(L) for a parameter-free φ′.

*Proof.* Let θ be a primitive element of ℚ(a), with minimal polynomial h and a = g(θ). Let R be the finite set of roots of h in L, and let ψ be the existential formula from HilbertTenthResidueCores, Proposition 1. Thus t ∈ R satisfies ψ iff t has the same parameter-free existential type as θ. Put φ′(x) := ∃t (h(t) = 0 ∧ ψ(t) ∧ φ(x; g(t))). Fix t ∈ R with ψ(t). Since the types agree, compactness gives elementary extensions L ⪯ L*, L ⪯ L** and field embeddings f: L → L*, f′: L → L** with f(θ) = t and f′(t) = θ.

Let x ∈ φ(L; g(t)). Then f′(x) ∈ φ(L**; g(θ)). The element x is algebraic over ℚ. Its minimal polynomial has the same roots in L** as in L, by elementarity, so f′(x) ∈ L. Hence f′(x) ∈ φ(L**; g(θ)) ∩ L = φ(L; g(θ)) = ℤ. Since f′ fixes ℚ and is injective, x ∈ ℤ.

Conversely, for n ∈ ℤ we have n ∈ φ(L; g(θ)), so n = f(n) ∈ φ(L*; g(t)) ∩ L = φ(L; g(t)). Thus φ(L; g(t)) = ℤ for every admissible t, and φ′(L) = ℤ. ∎

**Proposition 4.2.** For an infinite algebraic field L, ℤ is Diophantine in L iff some parameter-free φ satisfies both:
(i) φ(K) ⊆ ℤ for every number field K ⊆ L (soundness along L);
(ii) ⋃_{K ⊆ L} φ(K) = ℤ.
A sufficient condition is that (i) holds and ℤ ⊆ φ(K_0) for a single number field K_0 ⊆ L.

*Proof.* (⇐) Theorem 2.1(a) gives φ(L) ⊆ ℤ, and ⋃_K φ(K) ⊆ φ(L) gives ℤ ⊆ φ(L). (⇒) By Lemma 4.1 we may take the definition parameter-free. Then φ(K) ⊆ φ(L) = ℤ for every K ⊆ L, and every n ∈ φ(L) has its finitely many witnesses in some number field K ⊆ L. The sufficient condition is Theorem 2.1. ∎

**Consequences.** (★) gives one definition per number field, with no control over its soundness in larger fields. It therefore does not by itself produce an infinite algebraic field in which ℤ is Diophantine. What is missing is a single formula that is sound along a whole tower K_0 ⊂ K_1 ⊂ ⋯ and complete at its bottom. By Corollary 2.2 the union of such a tower cannot be large: in particular it cannot be ℚ̄, ℚ^tr, ℚ^{tp}, or any PAC, PRC or PpC field. This is the exact form of the open item "top of the interval above a non-computable degree" in AlgebraicFieldsHilbertTenthSpectrum (Result 9 and open question 2). That item needs ℤ Diophantine in an infinite algebraic field, and by Proposition 4.2 this is a statement about towers of number fields, not about individual ones.

## References

L. Alpöge et al. (Dec 2026, confirmed). M. Bhargava, A. Burungale, arXiv 2611.16130; arXiv 2612.08971 (Theorem B, Lemma 5.1, Corollary 1.1, Corollary 1.4, Remark 4.4). A. Fehm, Subfields of ample fields. Rational maps and definability, J. Algebra 323 (2010). F. Pop, Embedding problems over large fields, Ann. of Math. 144 (1996). M. Fried, D. Haran, H. Völklein, Real Hilbertianity and the field of totally real numbers (1994). M. Fried, M. Jarden, Field Arithmetic. Y. Matiyasevich; M. Davis, H. Putnam, J. Robinson (DPRM). C. Chevalley (constructible sets). Companion packages: HilbertTenthResidueCores, AlgebraicFieldsHilbertTenthSpectrum.
