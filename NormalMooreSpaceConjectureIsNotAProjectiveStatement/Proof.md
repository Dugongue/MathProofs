# Proofs

Throughout, "L(ℝ)-statement" means a sentence of the form L(ℝ) ⊨ θ, with θ a sentence of set theory without parameters. Every projective sentence, and every sentence of second-order arithmetic, is ZFC-equivalent to such a statement, because ℝ ∈ L(ℝ) and projective truth is computed inside L(ℝ). Statements of the form "this compiled system is solvable", with a parameter definable in L(ℝ), are also of this form.

## Theorem A (CH-sensitivity barrier)

**Claim.** If ZFC + CH ⊢ φ and ZFC ⊢ φ ↔ ψ with ψ an L(ℝ)-statement, then ZFC ⊢ φ. The same holds with ¬φ.

**Proof.** Let P = Coll(ω₁, ℝ): countable partial functions from ω₁ to ℝ, ordered by reverse inclusion. ZFC proves the following.

1. P is σ-closed: a descending ω-sequence of conditions has its union as a lower bound.
2. σ-closed forcing adds no new ω-sequences of ground-model elements, so ℝ^{V[G]} = ℝ^V. (Given a name ḟ for a function ω → V and a condition, build a descending sequence deciding ḟ(0), ḟ(1), …; its lower bound decides ḟ entirely.)
3. ⊩_P CH. The union of the generic is a surjection ω₁ → ℝ^V = ℝ^{V[G]}. Also ω₁ is preserved, by 2.
4. L(ℝ)^{V[G]} = L(ℝ)^V. L(ℝ) is the constructible closure of ℝ ∪ {ℝ} along the ordinals. Both models have the same ordinals and, by 2, the same ℝ, and the construction is absolute.

Work in ZFC. By the forcing theorem and 3, ⊩_P (ZFC + CH), so ⊩_P φ. By the assumed provable equivalence, applied inside V[G], ⊩_P ψ, that is ⊩_P (L(ℝ) ⊨ θ). By 4, this holds iff L(ℝ)^V ⊨ θ, so ψ holds in V, and hence φ holds in V. This argument is a ZFC proof of φ: all of it is formalisable by Boolean-valued models.

For ¬φ, apply the same argument to the sentence ¬φ and the L(ℝ)-statement ¬ψ. ∎

*Remark.* The same proof works for any statement absolute between V and σ-closed extensions, for example any statement about H(ω₁), or about (ℝ, all sets of reals in L(ℝ)).

## Corollary B (NMSC)

Fleissner (1982) proved in ZFC + CH that there is a normal non-metrizable Moore space, so ZFC + CH ⊢ ¬NMSC.

- If NMSC is ZFC-equivalent to an L(ℝ)-statement, Theorem A applied to ¬NMSC gives ZFC ⊢ ¬NMSC.
- Conversely, if ZFC ⊢ ¬NMSC, then NMSC is equivalent to "0 = 1", which is an L(ℝ)-statement.

Nyikos (1980) showed PMEA ⇒ NMSC, with PMEA consistent relative to a strongly compact cardinal (Kunen). So under Con(ZFC + strongly compact), ZFC ⊬ ¬NMSC, and NMSC is equivalent to no L(ℝ)-statement. ∎

## Lemma C1

**Claim.** If A ⊆ ℝ is an uncountable Q-set (every subset of A is relatively G_δ in A), then 2^ℵ₀ = 2^ℵ₁.

**Proof.** Pick A′ ⊆ A with |A′| = ℵ₁. For B ⊆ A′, B = A ∩ G for some G_δ set G ⊆ ℝ, hence B = A′ ∩ G. So B ↦ (some code of G) is an injection from P(A′) into the set of G_δ codes, which has size 2^ℵ₀. Hence 2^ℵ₁ ≤ 2^ℵ₀ ≤ 2^ℵ₁. ∎

**Consequence.** Under CH, 2^ℵ₀ = ℵ₁ < 2^ℵ₁, so there is no uncountable Q-set. Heath's theorem (a separable normal non-metrizable Moore space yields an uncountable Q-set) then gives SNMSC. So ZFC + CH ⊢ SNMSC. (Jones 1937 obtained SNMSC from 2^ℵ₀ < 2^ℵ₁ directly.)

## Corollary C (SNMSC)

- ZFC + CH ⊢ SNMSC, by C1 and Heath.
- Martin–Solovay: MA_ℵ₁ implies that every set of reals of size ℵ₁ is a Q-set. Bing: an uncountable Q-set yields a separable normal non-metrizable Moore space (a tangent-disc-type space over the Q-set). So ZFC + MA + ¬CH ⊢ ¬SNMSC. ZFC + MA + ¬CH is consistent if ZFC is (Solovay–Tennenbaum). So ZFC ⊬ SNMSC.

By Theorem A, SNMSC is not ZFC-equivalent to any L(ℝ)-statement. ∎

## Placement D

By Bing and Heath, SNMSC ⇔ ∀A ⊆ ℝ [A countable ∨ ∃B ⊆ A ∀c (c is a G_δ code → B ≠ A ∩ G_c)]. "Countable" is an existential quantifier over reals, and the G_δ condition is arithmetical in the reals involved. So this is ∀(set of reals) ∃(set of reals) ∀(real), a Π²₂ sentence of third-order arithmetic.

NMSC quantifies over spaces of every cardinality, over all their closed sets and over all candidate metrics. It is Π₂ in the Lévy hierarchy. By Corollary B it is not reducible to second-order arithmetic. Whether it is equivalent to some fixed level of third-order arithmetic we did not determine. ∎

## Result E (analytic encodings are absolute)

Let S_r be a compiled system with parameter r (finitely many coefficients determined by a real r), unknowns in a Polish space W (O(ℂ²)^k or W(ℤ)^k), and a closed satisfaction set. Then "S_r is solvable" is Σ¹₁(r).

- Mostowski: Σ¹₁(r) statements are absolute between transitive models of ZF containing r.
- If r is recursive, the truth value is the same in L, in V and in every forcing extension.

Hence if ZFC ⊢ φ ↔ Solv(S_r) with r recursive, then for every forcing P, ZFC ⊢ (φ ↔ ⊩_P φ), and also ZFC ⊢ (φ ↔ φ^L).

- CH fails in some extension of L, where it holds.
- NMSC fails in L (CH holds there); it holds in a PMEA model, given large cardinals.
- SNMSC holds in L and fails after forcing MA + ¬CH.
- "Every Δ¹₂ set is Ramsey" fails in L; it holds in V when there is a proper class of Woodin cardinals, and also in suitable forcing extensions of L.

So none of these four is ZFC-equivalent to a compiled statement. A compiled sentence can still be *unprovable*, by incompleteness, but not forcing-independent. ∎

## Result F (Ramsey placement)

A ⊆ [ω]^ω is Ramsey if there is an infinite H ⊆ ω with [H]^ω ⊆ A or [H]^ω ∩ A = ∅.

"Every Σ¹_n set is Ramsey" is ∀e ∃H [∀x ∈ [H]^ω (x ∈ A_e) ∨ ∀x ∈ [H]^ω (x ∉ A_e)]. Since x ∈ A_e is Σ¹_n, the first disjunct is Π¹_{n+1} and the second is Π¹_n. So the bracket is Π¹_{n+1}, ∃H gives Σ¹_{n+2}, and ∀e gives Π¹_{n+3}.

- n = 1 (analytic sets) is a ZFC theorem (Silver). Borel sets: Galvin–Prikry.
- At level Δ¹₂: in L, the Σ¹₂-good well-ordering of the reals yields a Δ¹₂ set that is not Ramsey (classical). Under a proper class of Woodin cardinals every projective set is universally Baire, and universally Baire sets are Ramsey (Feng–Magidor–Woodin). So the statement is independent.

This is consistent with Shoenfield, since the statements are at least Π¹₄. The pasted claim "Shoenfield forbids forcing-independence of Σ¹₂/Π¹₂ statements" is correct. The Ramsey hierarchy shows where independence starts instead: at sentences of complexity ≥ Π¹₄, at the Δ¹₂ level of colourings. (Cited classical results; not re-opened here.) ∎
