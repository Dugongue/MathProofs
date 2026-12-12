# The open problems after seven rounds: proof notes

Status: written proof of the small equivalences below, not independently audited. Every other statement in README.md is proved in the package cited there.

## 1. ℤ Diophantine in an infinite algebraic field: equivalent forms

Let L be an algebraic extension of ℚ (finite or infinite). "Diophantine in L" means positive-existentially definable over L without parameters outside ℚ.

**Proposition 1.1.** The following are equivalent:
1. ℤ is Diophantine in L;
2. ℚ is Diophantine in L;
3. some number field F ⊆ L is Diophantine in L;
4. for some number field F ⊆ L and some Diophantine subset A ⊆ L with O_F ⊆ A ⊆ F, A is Diophantine in L.

*Proof.* (1 ⇒ 2) ℚ = { x : ∃ a, b ∈ ℤ, b ≠ 0, xb = a }; the inequation b ≠ 0 is ∃c (bc = 1). (2 ⇒ 3) Take F = ℚ. (3 ⇒ 4) Take A = F. (4 ⇒ 1) By (★) there is a polynomial G over ℚ with ℤ = { t ∈ F : ∃ ȳ ∈ F^m G(t, ȳ) = 0 } (Bhargava–Burungale for F = ℚ; Alpöge et al. and 2612.08971 in general). It remains to replace "ȳ ∈ F" by a Diophantine condition in L. Every element of F has the form α/β with α, β ∈ O_F, β ≠ 0, so F = { a/b : a, b ∈ A, b ≠ 0 } is Diophantine in L. Substituting gives ℤ = { t ∈ L : t ∈ F ∧ ∃ ȳ (ȳ ∈ F^m ∧ G(t, ȳ) = 0) }, positive-existential over L. ∎

**Corollary 1.2 (route through rings).** Suppose L is infinite algebraic, ℤ is Diophantine in O_L (e.g. the totally real towers L_D of 216b1eb and 4c3e31b, or L with an abelian variety A over a number field F, A(F) infinite and A(L)/A(F) torsion, in the cases covered by Mazur–Rubin–Shlapentokh), and O_L is Diophantine in L. Then ℤ is Diophantine in L.

*Proof.* Compose the definition of ℤ in O_L with that of O_L in L. ∎

**Remark 1.3 (the tower form of the missing input).** Let L = ∪F_i be an increasing union of number fields. If one existential formula ψ satisfies ψ(F_i) = O_{F_i} for every i, then ψ(L) = ∪ψ(F_i) = O_L: an existential witness in L lies in some F_j, and ψ(F_i) ⊆ ψ(F_j) for i ≤ j. So item 5 of the ranked list reduces, on the stable towers, to a tower-uniform existential definition of rings of integers. The round-one obstruction (01f125f: no formula defining ℤ is sound along a family cofinal in a large field) does not apply, since stable towers are not large.

## 2. Consistency of the ranked list with the atlas

Each row of the ranked list was checked against the atlas and the round-five and round-six index updates. No row is labelled both decidable and hard. Round-seven changes are applied: BLIN_2 (a41a3e3), SU(D,τ) (1ca328a), the genus-one hub (efcec50, 13e1429, 0fceb19), Sylow and odd-degree rows (57e2c3a, aa242a6, 9a62de8). The rational-point rows reflect round six, because round-seven results for them were not available when this list was written.
