# Proofs: "Is the theory of the field of Laurent series over ℤ_p decidable?"

Status: written proof, not independently audited.

## 0. Typecheck of the entry

The ring ℤ_p((t)) = ℤ_p[[t]][1/t], with ℤ_p the p-adic integers, is **not a field**: p is a nonzero non-unit (Lemma 1). So "the field of Laurent series over ℤ_p" makes sense only in one of three readings:

- **(R1)** ℤ_p = ℤ/pℤ = F_p, giving the field F_p((t)). This is the classical open problem (no AKE principle in positive characteristic), and it is what the entry means.
- **(R2)** The p-adic field, giving ℚ_p((t)). Decidable, both without and with t (Theorem 3).
- **(R3)** The ring ℤ_p((t)) itself, or a field built from it: its fraction field Frac ℤ_p[[t]], or the Cohen field E, the fraction field of the p-adic completion of ℤ_p((t)). Theorems 2 and 4 show that each of the ring and E is at least as hard as reading R1, and E is exactly as hard.

So under every reading the entry is either classical (R2) or reduces to R1, and R1 stays open.

## 1. The ring R = ℤ_p((t))

**Lemma 1.** R is a principal ideal domain. Its nonzero prime ideals are:
- pR, with R/pR ≅ F_p((t));
- P(t)R, for each irreducible distinguished polynomial P ∈ ℤ_p[t] with P ≠ t, with R/PR ≅ ℚ_p(π) where π is a root of P (so 0 < |π| < 1).

In particular p is not a unit, so R is not a field.

*Proof.* Let A = ℤ_p[[t]]. It is a 2-dimensional regular local ring, hence a UFD, and R = A[1/t] is a localization, hence also a UFD.

The prime elements of A are found with Weierstrass preparation. If f ∉ pA, then f = U·P with U a unit and P distinguished. If f is irreducible and f ∈ pA, then f ~ p. So the primes are p, t and the irreducible distinguished P. In R, t is a unit.

The only height-2 prime of A is (p, t), which contains t. So every nonzero prime of R has height 1, and R is a 1-dimensional Noetherian UFD, i.e. a PID.

R/pR = (A/pA)[1/t] = F_p[[t]][1/t] = F_p((t)).

For P ≠ t, Weierstrass division gives A/PA ≅ ℤ_p[t]/(P) = ℤ_p[π]. This is a domain, finite over the complete ring ℤ_p, hence local, and it has dimension 1. Since P(0) ≠ 0, π is a nonzero element of its maximal ideal. Inverting a nonzero element of the maximal ideal of a 1-dimensional local domain gives its fraction field. So R/PR ≅ ℚ_p(π). Finally p is a non-unit of R because pR is a proper prime. ∎

**Theorem 2 (the ring R is at least as hard as F_p((t)), level by level).** Let T_R be the L_t-theory of R and T_F the L_t-theory of F_p((t)).
(a) T_F ≤_m T_R through a quotient interpretation: x ≡ y means ∃z (x − y = p·z), and the ring operations and t are inherited. The same holds for the L-theories (no t).
(b) Existential sentences go to existential sentences: a system F_i(x) = 0 over ℤ[t] is solvable in F_p((t)) iff the system F_i(x) = p·z_i is solvable in R. So H10(F_p((t)), t) ≤_m H10(R, t).
(c) For each irreducible distinguished P ≠ t with coefficients in ℤ[t], the field ℚ_p(π) is interpreted the same way modulo P(t). For example R/(t − p) ≅ ℚ_p and R/(t^n − p) ≅ ℚ_p(p^{1/n}).

*Proof.* Lemma 1 identifies the quotients. Translating a formula through a quotient interpretation replaces each atomic formula s = s' by ∃z (s − s' = p·z), or by the same with P(t) in place of p. Quantifiers are relativised to all of R, since every element of R represents a class. Existential formulas stay existential. ∎

So decidability of the ring ℤ_p((t)) would decide F_p((t)). Whether the ring itself is undecidable is not settled here; see the open questions.

## 2. Reading R2: ℚ_p((t)) is decidable, without and with t

**Theorem 3.** Th(ℚ_p((t))) and Th(ℚ_p((t)), t) are decidable. More generally, Th(k((t)), t) is decidable for every field k of characteristic 0 with decidable theory.

*Proof (classical: Ax–Kochen, Ershov; in the form of Pas's quantifier elimination).* Expand k((t)) to the three-sorted Denef–Pas structure (K, k, ℤ; v, ac), where ac is the t-adic leading coefficient, and add the field-sort constant t, so that ac(t) = 1 and v(t) = 1. Pas's theorem says that the theory of henselian valued fields of residue characteristic 0 with an angular component map eliminates valued-field quantifiers. Hence every L_t-sentence ψ is provably equivalent, effectively by proof search, to a Boolean combination of:
- residue-sort sentences about ac(f(t)), and
- value-group sentences about v(g(t)),
where f, g ∈ ℤ[t].

In k((t)) these values are computable: v(f(t)) = ord_t f, and ac(f(t)) is the lowest nonzero coefficient, an integer. So ψ reduces to a sentence of Th(k) with integer constants and a sentence of Presburger arithmetic, and both are decidable. For k = ℚ_p, Th(ℚ_p) is decidable by Ax–Kochen and Ershov (1965). The L-theory is a reduct, so it is decidable too. ∎

## 3. Reading R3: the Cohen field is exactly as hard as F_p((t))

Let O_E be the p-adic completion of ℤ_p((t)) and E = O_E[1/p]. This is the unramified complete discretely valued field of mixed characteristic with residue field F_p((t)), the "Cohen field" of F_p((t)).

**Theorem 4.** Th(E) ≡_T Th(F_p((t))).

*Proof.* (≥) The valuation ring O_E is ∅-definable in E. For p ≠ 2, x ∈ O_E ⟺ 1 + p x² is a square: if v(x) ≥ 0, Hensel's lemma applies; if v(x) < 0, then v(1 + p x²) = 1 + 2v(x) is odd. For p = 2, use cubes: 1 + 2x³ is a cube iff v(x) ≥ 0, because v(1 + 2x³) = 1 + 3v(x) is not divisible by 3 when v(x) < 0, and Hensel's lemma applies otherwise since 3 is a unit. The residue field O_E/pO_E ≅ F_p((t)) is therefore interpretable without parameters.

(≤) Anscombe–Jahnke (arXiv 1904.08297) prove relative completeness for Cohen rings, which gives an AKE principle for unramified henselian valued fields with possibly imperfect residue field. Hence the theory "unramified henselian of mixed characteristic (0, p), residue field ⊨ Th(F_p((t))), value group ≡ ℤ" is complete. It is computably enumerable relative to Th(F_p((t))), and a complete theory that is c.e. in X is computable in X. *This direction depends on the cited theorem as stated in its abstract and has not been checked against the full text here.* ∎

## 4. State of reading R1 (cited, not proved here)

- The existential L-theory of F_q((t)) is decidable (Anscombe–Fehm, arXiv 1501.04522, unconditionally).
- The existential L_t-theory, with the uniformizer, is decidable assuming resolution of singularities in characteristic p (Denef–Schoutens 2003).
- Tame variants: tame valued fields are decidable relative to residue field and value group (Kuhlmann), e.g. the tame Hahn field F_p((t^{Z[1/p]})); tame Hahn fields are decidable even with t (Lisinski, arXiv 2108.04132). Decidability of the perfect hull of F_p((t)) is, as far as we know, open (it is the base of the relative results below). ℚ_p(p^{1/p^∞}) and ℚ_p(ζ_{p^∞}) are (existentially) decidable relative to the perfect hull of F_p((t)) (Kartas, arXiv 2001.04424).
- The full theory of F_p((t)) is open.

## 5. Scope

Proved here: Lemma 1, Theorem 2, Theorem 3 (a classical result, written out) and the (≥) half of Theorem 4. The (≤) half of Theorem 4 is cited. Nothing here decides F_p((t)).
