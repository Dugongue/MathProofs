# Computable definitions of the integers across number fields are equivalent to computable Pheidas predicates along one tower

Status: written proof, not independently audited. Type: EQUIVALENCE and TRANSFER theorems; the unconditional computability of K ↦ φ_K remains OPEN. This package carries the accurate statement of the result of TheBhargavaBurungaleConstructionIsUniformlyComputableInTheNumberField. That package's title says "uniformly computable", but its main result is conditional on computable Pheidas predicates. The present package sharpens the condition and gives a precise account of what is and is not known.

## 0. Definitions

A number field is given by the minimal polynomial of a primitive element. A **Pheidas predicate over F with exceptional set V** (V a finite set of finite places of F) is an existential formula ψ(c), with coefficients in F, such that:

- (Ph1) ℤ ⊆ ψ(F);
- (Ph2) no c ∈ ψ(F) has negative odd valuation at a finite place outside V.

M_K = K(ζ₃, √ℓ_K) is the auxiliary field of arXiv 2612.08971 §3.1. It is computable from K, and [M_K : K] ≤ 4.

**Input (effective Theorem B).** TheBhargavaBurungaleConstructionIsUniformlyComputableInTheNumberField, Theorem 1, constructs a partial computable 𝒟 such that 𝒟(K, ψ, V) is a parameter-free existential definition of ℤ in K whenever (ψ, V) is a Pheidas predicate over M_K. We use this as proved there.

## 1. Pheidas predicates descend

**Theorem 1 (descent).** Let F′/F be a finite extension of number fields, and (ψ′, V′) a Pheidas predicate over F′. Put

- V = {places of F below V′} ∪ {places v of F such that every place v′ | v of F′ has even ramification index e(v′|v)}.

Then V is finite and computable, and the Weil restriction ψ of ψ′ to F is a Pheidas predicate over F with exceptional set V. Moreover (ψ, V) is computable from (F, F′, ψ′, V′).

*Proof.* Let α be a primitive element of F′/F with minimal polynomial μ of degree e. Write each witness w′ ∈ F′ as Σ_{k<e} w_k α^k with w_k ∈ F, and each coefficient of ψ′ in the same basis. The equation P′(c, w′) = 0 in F′ is then equivalent to e polynomial equations over F, the coordinates of P′ after reduction modulo μ. Call the resulting formula ψ. Then ψ(F) = ψ′(F′) ∩ F.

(Ph1): ℤ ⊆ ψ′(F′) ∩ F.

(Ph2): let c ∈ F, and let v ∉ V with v(c) negative and odd. Since v ∉ V, some v′ | v has e = e(v′|v) odd, and v′ ∉ V′. Then v′(c) = e·v(c) is negative and odd, so c ∉ ψ′(F′).

V is finite because the places with all ramification indices even are ramified in F′/F. It is computable by factoring primes in F′. ∎

There is no general ascent. A Pheidas predicate over F, evaluated in a larger F′, can gain witnesses, and nothing in (Ph2) over F controls them.

## 2. One tower suffices

**Theorem 2.** The following are equivalent.

1. There is a computable map K ↦ φ_K with φ_K an existential definition of ℤ in K, for every number field K.
2. There is a computable map F ↦ (ψ_F, V_F) giving a Pheidas predicate over every number field F.
3. There is a computable sequence F₁ ⊆ F₂ ⊆ ⋯ of number fields, cofinal in the sense that every number field embeds into some F_i, with a computable sequence of Pheidas predicates (ψ_i, V_i) over F_i.

Such a sequence exists: for instance F_i is the splitting field of f₁⋯f_i, where (f_j) enumerates the irreducible polynomials in ℚ[x]. So (3) asks only for Pheidas predicates along one computable chain of Galois fields.

*Proof.* (1) ⇒ (2): take ψ_F = φ_F and V_F = ∅. (2) ⇒ (3): this is immediate. (3) ⇒ (1): given K, compute M_K. Search for i and an embedding ι : M_K → F_i. Such an i exists by cofinality, and embeddings are found by factoring the minimal polynomial of a primitive element of M_K over F_i. Apply Theorem 1 to F_i/ι(M_K) and transport along ι. This gives a Pheidas predicate (ψ, V) over M_K. Output 𝒟(K, ψ, V). ∎

**Corollary 2.1.** Pheidas predicates computable on any computable cofinal family suffice. Examples are Galois number fields, fields containing ζ₃, and fields containing any fixed finite extension. In particular it is enough to treat Galois fields M ⊇ ℚ(ζ₃).

**Corollary 2.2 (one formula).** Suppose a single existential integer formula ψ* satisfies (Ph1) over ℚ, and (Ph2) over every number field outside a computable V_F. Then (1)–(3) hold. The completeness part reduces to the single Π⁰₂ sentence "ℤ ⊆ ψ*(ℚ)", because (Ph1) over ℚ implies (Ph1) over every F ⊇ ℚ. This is Theorem 2 of the earlier package, restated.

## 3. A ∅′ choice from witness bounds

Say a Pheidas predicate ψ over F has **witness bound** B : ℕ → ℕ if every n ∈ ℤ with |n| ≤ N has a ψ-witness of logarithmic height at most B(N).

**Theorem 3.** Suppose there is a computable function (F, N) ↦ B(F, N) such that every number field F (or every F in a computable cofinal family) has a Pheidas predicate with witness bound B(F, ·). Then there is a choice K ↦ φ_K computable in ∅′.

*Proof.* For a candidate pair (ψ, V) over F, two properties are Π⁰₁:

- (Ph2): for all c and witnesses in F, if the equations hold then c has no negative odd valuation outside V. Valuations of a given algebraic number are computable.
- Bounded (Ph1): for all N and all |n| ≤ N, some witness of height at most B(F, N) exists. The search space is finite (Northcott).

∅′ decides both. Enumerate candidates, take the first that passes, and apply Theorem 2 (3) ⇒ (1), or apply 𝒟 directly. The search halts by hypothesis. ∎

**Remark 3.1.** Unconditionally the choice is ≤ ∅″ (UniformDiophantineIntegersAcrossNumberFields), and recognising a definition is Π⁰₂-complete. Theorem 3 shows that the gap between ∅″ and ∅′ is exactly a question of witness growth. Witness growth for (Ph1) concerns only rational integers. It is therefore a question about the arithmetic of the fixed curves in the predicate over ℚ, and possibly over F.

## 4. Parity-certified formulas

The published Pheidas equation is

  P(c): ∃ s, t, z  (1 − c)(s⁴ − c²)(t⁴ − c²) = z²

(Lemma 2.2 of arXiv 2611.16130). Its soundness (Ph2) is a pure valuation-parity argument, and it holds over every field (Lemma 2.1 of the earlier package). Here is the general shape.

**Proposition 4.1 (parity class).** Let G, h₁, …, h_r ∈ ℤ[c] have odd degree, and let λ₁, …, λ_r ∈ ℤ ∖ {0}. Let V be the set of places dividing the leading coefficients of G and the h_i and the λ_i. Then

  ψ(c): ∃ x, z  G(c) · ∏_i (x_i⁴ − λ_i h_i(c)²) = z²

satisfies (Ph2) with exceptional set V, over every field with a discrete valuation.

*Proof.* Let v(c) = −k with k > 0 odd, at a place outside V. Then v(G(c)) = −k·deg G is odd and v(h_i(c)) = −k·deg h_i is odd. So v(λ_i h_i(c)²) ≡ 2 (mod 4), while v(x_i⁴) ≡ 0 (mod 4). The two terms never cancel, and each factor has even valuation, finite and nonzero. The left side therefore has odd valuation and is not a square. ∎

**Proposition 4.2 (no formal completeness).** No formula satisfying (Ph2) over ℚ outside a finite V can have a rational section: there are no rational functions W(c) ∈ ℚ(c)^{m} making its equations hold identically in c. So every proof of (Ph1) for such a formula must use the arithmetic of ℤ.

*Proof.* If such W existed, then for every prime p ∉ V such that 1/p is not a pole of W (all but finitely many p), c = 1/p would satisfy the formula with witnesses W(1/p) ∈ ℚ^m. That contradicts (Ph2), since v_p(1/p) = −1. ∎

**Proposition 4.3 (what P covers).** P(ℚ) contains 0, 1, every ±m² (take s² = |c|, z = 0) and 2 (take s = 1, t = 2: (−1)(−3)(12) = 36). For an integer n ≥ 2 with n not a square, taking t = 0 shows that n ∈ P(ℚ) if the curve (n − 1)Y² = X⁴ − n² has a rational point. Whether ℤ ⊆ P(ℚ) is a Π⁰₂ statement about rational points on the genus-one fibration over the integer n-line. It is not decided by any argument in this repository. arXiv 2611.16130 proves the converse only for c with square denominator, 0 < c < 1, v₂(c) ≥ 3 and squarefree part ≡ 7 (mod 8), using Tian–Yuan–Zhang.

## 5. Status

- **Proved here:** descent of Pheidas predicates (Theorem 1); computability ⇔ computable Pheidas predicates along one computable cofinal chain (Theorem 2); a ∅′ choice from computable witness bounds (Theorem 3); field-general soundness of the whole parity class, and the impossibility of formal completeness (Propositions 4.1 and 4.2).
- **Not proved:** an unconditional computable K ↦ φ_K. The predicate of [BB26-Th, Thm. A] is cited in arXiv 2612.08971 as giving, "over every number field", a Diophantine predicate containing ℤ without negative odd valuations. That manuscript is not public. If its predicate is one integer formula in the parity class with (Ph1) proved over ℚ (its title mentions congruent number curves, the curves behind P), then Corollary 2.2 makes K ↦ φ_K computable. We could not verify this.
- **Correction of title.** The repository package TheBhargavaBurungaleConstructionIsUniformlyComputableInTheNumberField proves effectivity of every step *given* a Pheidas predicate. Its title should be read as "is uniformly computable from a Pheidas predicate". The present package supersedes it as the reference statement.

## References

- M. Bhargava, A. Burungale, arXiv 2611.16130 (Lemma 2.2 and its converse); arXiv 2612.08971 (§3.1, Lemma 3.10, Lemma A.3, Theorem B); [BB26-Th], Hilbert's tenth problem, Pheidas predicates and congruent number elliptic curves, manuscript (as cited there).
- T. Pheidas (the original equation); Y. Tian, X. Yuan, S.-W. Zhang (genus points, as used in 2611.16130).
- Repository: TheBhargavaBurungaleConstructionIsUniformlyComputableInTheNumberField; UniformDiophantineIntegersAcrossNumberFields; PheidasPredicatesFromTheRestrictedSquareDenominatorCriterion; QuadraticallyManyPredicateTestsSufficeForIntegralityInEveryNumberField.
