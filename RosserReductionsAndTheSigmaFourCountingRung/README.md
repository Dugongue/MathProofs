# Rosser reductions close the consistency/reflection gap, and the Σ₄ rung of solution counting

Status line: Informal, for review.

**Summary.** Three results. (A) For sound c.e. theories U, T ⊇ EA, a sound S ⊇ EA proves some elementary many-one reduction from "U proves that F has an integer zero" to "T proves that G has an integer zero" correct **if and only if S ⊢ Con(U) → Con(T)**. With U = truth this settles the open question left by the packages ProvableReductionsBetweenUndecidableProblems (Question 6) and ReflectionCostOfProvabilityReductions (Question 1.4). Those packages placed the cost of S-provably reducing H10 to H10_T somewhere between Con(T) and RFN_Σ₁(T). The exact cost is Con(T). The reduction is a Rosser-type self-referential polynomial, so it is necessarily unfaithful; faithful reductions still cost RFN_Σ₁(T). Consequently the S-provable m-degrees of the provability versions of H10 are ordered exactly by consistency strength over S. (B) "Only finitely many fibres are infinite" is Σ₄-complete as an index set of polynomials with a parameter. This holds unconditionally over every polynomial ring D[T] (D a computable domain of characteristic 0), and over ℕ and ℤ conditionally on finite-fold representations. It fills the missing Σ₄ rung of the solution-count ladder in SolutionCountLevelsUnderSingleFoldRepresentations, Open problem 2. The same transfer gives the exact level of every fibre-infinitude property. (C) For every complete computable-measure prefix code, Ω(H10) ≤_tt H10. For one complete code, H10 ≡₁ Ω(H10) digitwise. Whether H10 ≤_tt Ω(H10) for size-based codes stays open.

## Results

| # | Statement | Status |
|---|---|---|
| A1 | Rosser reduction: there is an elementary F ↦ H_F with EA + (Con(U) → Con(T)) ⊢ ∀F (Pr_U σ(F) ↔ Pr_T σ(H_F)); for U = truth, EA + Con(T) ⊢ ∀F (σ(F) ↔ Pr_T σ(H_F)) | PROVED (modulo the standard uniform formalised MRDP and diagonal lemma in EA) |
| A2 | For sound S ⊇ EA: an S-correct elementary reduction H10_U → H10_T exists iff S ⊢ Con(U) → Con(T). With U = truth: iff S ⊢ Con(T) | PROVED |
| A3 | EA + Con(T) ⊬ RFN_Σ₁(T), so the Con/RFN gap is real and the least cost is Con(T). Any reduction correct in a theory that does not prove RFN_Σ₁(T) is unfaithful, and the Rosser reduction is one | PROVED |
| A4 | EA alone proves H10_U ≤_m H10_T correct whenever EA ⊢ Con(U) → Con(T). Example: "ZFC proves F solvable" reduces EA-provably to "EA proves G solvable" | PROVED |
| B1 | {P(a; y) : only finitely many parameters a have an infinite fibre} is Σ₄-complete over every D[T] | PROVED modulo Miller–Shlapentokh Thm 4.9 and Prop. 3.1 |
| B2 | The same over ℕ and ℤ | CONDITIONAL on FF (finite-fold representations over ℕ) |
| B3 | The parameter set with infinite fibre, I(P), realises every Π₂ set uniformly. Hence: infinitely many infinite fibres is Π₄-complete; all ℕ-fibres infinite is Π₂-complete; I(P) ∩ ℕ cofinite is Σ₃-complete | PROVED over D[T] (same modulo); CONDITIONAL on FF over ℕ, ℤ |
| C1 | Ω(H10) ≤_tt H10 for every complete prefix code of computable measure | PROVED (from the earlier wtt result) |
| C2 | For the enumeration-order code (i-th instance coded by 1^i 0), the binary digits of Ω(H10) are χ_{H10}, so H10 ≡₁ Ω(H10) | PROVED (elementary) |

## Conventions

EA = IΔ₀ + exp. All theories are c.e., sound, and contain EA. σ(F) := ∃y F(y) = 0 with integer unknowns. Pr_U is the standard Σ₁ provability predicate and Prf_U the proof relation. H10_U is the set of F with U ⊢ σ(F). H10_Tr := H10, and we put Con(Tr) := ⊤ and Pr_Tr σ(F) := σ(F). An elementary f is an *S-correct* reduction H10_U → H10_T if S ⊢ ∀F (Pr_U σ(F) ↔ Pr_T σ(f(F))). This is Definition 1.1 of ReflectionCostOfProvabilityReductions, generalised from U = Tr.

Standard ingredients, used exactly as in the earlier packages:
1. Uniform formalised MRDP (Gaifman–Dimitracopoulos 1982). There is an elementary φ ↦ F_φ on Σ₁ sentences with EA ⊢ ∀φ (True_Σ₁(φ) ↔ σ(F_φ)) and EA ⊢ ∀φ Pr_EA(φ ↔ σ(F_φ)).
2. Formalised Σ₁-completeness in EA: EA ⊢ ∀φ ∈ Σ₁ (True_Σ₁(φ) → Pr_EA(φ)). In particular EA ⊢ σ(G) → Pr_T σ(G) for all G, and EA proves that every true bounded (Δ₀(exp)) sentence is T-provable.
3. Uniform diagonal lemma in EA.

## A. The cost of provability reductions is consistency

**Construction.** Let θ_U(F) := Pr_U σ(F), written ∃p Prf_U(p, ⌜σ(F)⌝). For U = Tr let θ_Tr(F) := σ(F) = ∃p F(p) = 0, with p coding a tuple of integers. In both cases write θ_U(F) = ∃p δ_U(F, p) with δ_U elementary. By the uniform diagonal lemma, composed with ingredient 1, there is an elementary F ↦ H_F such that, uniformly in F,

  (FP) EA ⊢ σ(H_F) ↔ ∃p [δ_U(F, p) ∧ ∀q < p ¬Prf_T(q, ⌜σ(H_F)⌝)],

and EA ⊢ ∀F Pr_EA(⌜(FP) for F⌝). So the fixed-point equivalence is verified instance by instance inside T. In words, σ(H_F) says: "there is a U-proof of σ(F) (a zero of F, when U = Tr) that comes before every T-proof of me."

**Theorem A1.** (i) EA ⊢ ∀F (Pr_U σ(F) → Pr_T σ(H_F)). (ii) EA + Con(T) ⊢ ∀F (Pr_T σ(H_F) → Pr_U σ(F)). (iii) Hence EA + (Con(U) → Con(T)) proves that F ↦ H_F is a correct reduction H10_U → H10_T. For U = Tr this is EA + Con(T).

*Proof.* (i) Work in EA. Let p₀ satisfy δ_U(F, p₀). If some q < p₀ satisfies Prf_T(q, ⌜σ(H_F)⌝), then Pr_T σ(H_F) holds. Otherwise the right side of (FP) holds with p = p₀, so σ(H_F) holds, and ingredient 2 gives Pr_T σ(H_F).

(ii) Work in EA + Con(T). Let r satisfy Prf_T(r, ⌜σ(H_F)⌝), and suppose for contradiction that no p ≤ r satisfies δ_U(F, p). This is a true bounded sentence, so by ingredient 2:
- T ⊢ ∀p ≤ r̄ ¬δ_U(F̄, p);
- T ⊢ Prf_T(r̄, ⌜σ(H_F)⌝), since it is a true bounded sentence;
- T ⊢ (FP) for F.
Inside T: suppose σ(H_F), and take p as in (FP). If p > r̄, then q := r̄ < p is a T-proof of σ(H_F), which contradicts the second conjunct. So p ≤ r̄, which contradicts the first item. Hence T ⊢ ¬σ(H_F). Also T ⊢ σ(H_F), witnessed by r. So T is inconsistent, contradicting Con(T). Therefore some p ≤ r satisfies δ_U(F, p), i.e. Pr_U σ(F). (For U = Tr this says that F has a zero coded below r.)

(iii) The forward half is (i). For the backward half, argue by cases in EA + (Con(U) → Con(T)). If Con(T), use (ii). If ¬Con(T), then ¬Con(U), so U proves everything, and Pr_U σ(F) holds outright. For U = Tr the hypothesis is Con(T). ∎

*Correctness in ℕ* follows, as it must, from soundness. If U ⊢ σ(F), then by (i) T ⊢ σ(H_F). If T ⊢ σ(H_F), then σ(H_F) is true, so there is a U-proof of σ(F).

**Theorem A2.** For sound S ⊇ EA, the following are equivalent: (a) some elementary reduction H10_U → H10_T is S-correct; (b) the Rosser reduction F ↦ H_F is S-correct; (c) S ⊢ Con(U) → Con(T).

*Proof.* (c) ⇒ (b) is A1(iii), and (b) ⇒ (a) is trivial. For (a) ⇒ (c), let f be S-correct and apply correctness to the constant polynomial F = 1, which EA proves has no zero. Work in S and assume ¬Con(T). Then T proves everything, so Pr_T σ(f(1)). By correctness Pr_U σ(1). U proves the EA-refutable sentence σ(1), so ¬Con(U). For U = Tr, correctness gives σ(1), which is EA-refutable, so ¬Con(T) is refuted and S ⊢ Con(T). This last case is Theorem 5(c) of ProvableReductionsBetweenUndecidableProblems. ∎

**Theorem A3.** EA + Con(T) ⊬ RFN_Σ₁(T). So, by ReflectionCostOfProvabilityReductions Theorem 1.2, the Rosser reduction is not EA + Con(T)-faithful. In general, every reduction that is correct in a theory not proving RFN_Σ₁(T) is unfaithful.

*Proof.* RFN_Σ₁(T) ⊢ Con(T) (reflection on ⊥). By the equivalence RFN_Σ₁(T) ↔ ∀π ∈ Π₁ (True(π) → Con(T + π)), quoted there as Proposition 1.3(c), RFN_Σ₁(T) ⊢ Con(T + Con(T)). The theory T + Con(T) is sound, hence consistent, and contains EA + Con(T). By Gödel's second theorem it does not prove Con(T + Con(T)), so neither does EA + Con(T). ∎

So the question "is there a sound S with S ⊢ Con(T), S ⊬ RFN_Σ₁(T), and an S-correct reduction?" has the answer **yes**, with S = EA + Con(T). The answer is also as sharp as possible, since Con(T) is necessary. In terms of the earlier Proposition 1.3(b), the Rosser reduction's "shadow family" consists of the sentences ¬σ(H_{F_{¬π}}). Each says "every witness of ¬π is preceded by a T-proof of ¬σ(H)". Their consistency with T follows from π and Con(T) alone. This is the shadow family that is weaker than the true Π₁ sentences themselves.

**Corollary A4 (consistency strength orders the provable m-degrees).** Over a fixed sound S ⊇ EA, put U ≼_S T iff H10_U ≤_m H10_T S-correctly. Then U ≼_S T iff S ⊢ Con(U) → Con(T). In particular:
- if EA ⊢ "U extends T", then H10_U ≼_EA H10_T. For example, EA proves that F ↦ H_F turns "ZFC ⊢ σ(F)" into "EA ⊢ σ(H_F)";
- H10 ≼_S H10_T iff S ⊢ Con(T);
- H10_T ≼_EA H10 always, via F ↦ F_{Pr_T σ(F)} (ingredient 1). This is the earlier package's EA-provable direction, and it is the case T := Tr of the criterion, since Con(Tr) = ⊤.

All these problems are the same Σ₁-complete set up to m-equivalence in ℕ. A sound base theory "sees" the reductions exactly as far as it sees the corresponding implications between consistency statements.

*Remark (witness extraction).* Theorem A1(ii) also says that in EA + Con(T), any T-proof r of σ(H_F) bounds a zero of F: the zero has code ≤ r. This is a Con(T)-provable instance of proof-to-witness extraction. Uniformly in arbitrary Σ₁ sentences, extraction would need RFN_Σ₁(T), and the self-reference is what makes the bound available.

*Literature.* The construction is Rosser's trick (Rosser 1936). That the reflection principle for Rosser-type sentences is weaker than full Σ₁-reflection is in the spirit of the literature on Rosser provability predicates (Kurahashi, *Rosser provability and the second incompleteness theorem*, arXiv 1902.06863; Lindström, *Aspects of Incompleteness*, Thm 4.3, a Rosser-type argument for local reflection). We did not find the reduction-cost statements A2–A4 in the literature.

## B. The Σ₄ rung of solution counting

Setting as in SolutionCountLevelsUnderSingleFoldRepresentations. P(a; y) has one parameter a and unknowns y over R ∈ {ℕ, ℤ, D[T]}, where D is a computable integral domain of characteristic 0. The fibre over a is {y : P(a; y) = 0}. Put I(P) := {a ∈ R : fibre(a) infinite}.

**Lemma B0 (computability).** (a) The set {e : only finitely many columns W_e^{[a]} = {x : ⟨a, x⟩ ∈ W_e} are infinite} is Σ₄-complete. (b) More generally, let B_e := {a : W_{g(e,a)} infinite} for a fixed computable g that is universal for uniformly Π₂ families. For every class 𝒞 ⊆ 2^ℕ, {e : {a : W_e^{[a]} infinite} ∈ 𝒞} ≡_m {e : B_e ∈ 𝒞}.

*Proof.* (b) Inf = {i : W_i infinite} is Π₂-complete, uniformly. Every Π₂ set has the form {a : W_{g(e,a)} infinite}, and conversely {a : W_e^{[a]} infinite} is Π₂ uniformly in e, with an index computable from e. Both maps between indices are computable, which gives the m-equivalence. (a) Upper bound: ∃b ∀a > b [column a finite], i.e. ∃∀Σ₂ = Σ₄. Hardness: the Π₂ sets are exactly the Π₁^{∅′} sets, uniformly. Cof^{∅′} = {e : W_e^{∅′} cofinite} is Σ₃^{∅′} = Σ₄-complete, by relativising the Σ₃-completeness of Cof. Its complement sets ℕ ∖ W_e^{∅′} are uniformly Π₁^{∅′} = Π₂, and "complement finite" is the property in question. By (b) we transfer to columns. ∎

**Theorem B1.** Over every D[T] the set {P : I(P) is finite} is Σ₄-complete.

*Proof.* Upper bound: the parameters range over the countable computable ring D[T]. "I(P) finite" is ∃(finite set B) ∀a [a ∈ B ∨ fibre(a) finite], which is Σ₄. Fibre finiteness is Σ₂, because the zero set is c.e. Hardness: let V_e := {π(a, x) : ⟨a, x⟩ ∈ W_e} ⊆ ℕ, with π the Cantor polynomial. Miller–Shlapentokh (Ann. Pure Appl. Logic 2021, arXiv 1706.03302), Theorem 4.9, gives single-fold Diophantine definitions over D[T] of V_e (uniformly in e, via the universal c.e. relation) and of ℕ. Their Prop. 3.1 (the fraction field is not algebraically closed) conjoins equations into one. Put

  P_e(a; x, y_a, y_x, y) : f_ℕ(a, y_a) = 0 ∧ f_ℕ(x, y_x) = 0 ∧ f_V(e, π(a, x), y) = 0.

For a ∉ ℕ the fibre is empty, because f_ℕ(a, ·) has no zero. For a ∈ ℕ, the fibre is in bijection with column a of W_e: the x are exactly the members of the column, each with unique y_a, y_x, y. So I(P_e) = {a : W_e^{[a]} infinite}, and Lemma B0(a) finishes the proof. ∎

The point that made 4.1(c) of the earlier package fail over general D[T] does not arise here. There, parameters outside ℕ had empty fibres, which wrongly falsified "all but finitely many fibres infinite". Here empty fibres are finite, which is harmless for "only finitely many fibres infinite".

**Theorem B2 (ℕ, ℤ; conditional on FF).** The same holds over ℕ and over ℤ, assuming FF: every c.e. subset of ℕⁿ has a finite-fold Diophantine representation. That hypothesis is claimed proved in single-fold form by the OpenAI preprint *Single-fold Diophantine representations* (24 Sep 2026), with a simplified proof by Cantone–Omodeo (arXiv 2611.38234). We keep it as a named hypothesis, as the earlier packages do.

*Proof.* Over ℕ, use the FF representation F(e, a, x, w) of {(e, a, x) : ⟨a, x⟩ ∈ W_e}. The fibre over a is {(x, w)}, finite iff column a is finite. Over ℤ, replace each natural unknown by four integer squares, and add a = s₁² + … + s₄². Each ℕ-solution becomes finitely many (≥ 1, by Lagrange) integer solutions, and negative a get empty fibres. So I(P_e) ∩ ℕ = {a : column a infinite} and I(P_e) ∖ ℕ = ∅. ∎

**Theorem B3 (other fibre-infinitude properties).** Over D[T] unconditionally, and over ℕ and ℤ under FF, the polynomials P_e realise I(P_e) ∩ ℕ = {a : W_e^{[a]} infinite} and I(P_e) ∖ ℕ = ∅. So by Lemma B0(b), for every 𝒞 the family question {e : I(P_e) ∈ 𝒞} is ≡_m {e : B_e ∈ 𝒞}. This gives these exact levels for the full index sets of polynomials:
- "infinitely many infinite fibres": Π₄-complete (the complement of B1);
- "every fibre over an ℕ-parameter infinite" (I(P) ⊇ ℕ): Π₂-complete;
- "I(P) ∩ ℕ cofinite": Σ₃-complete (Fin^{∅′} for the Σ₂ complement). This is the ℕ-parameter form of 4.1(c), already in the earlier package.

*Proof of the first three.* Upper bounds are by counting quantifiers. Hardness follows from Lemma B0(b) and the realisation I(P_e) ∩ ℕ = column-infinitude set, together with the standard completeness facts: {e : B_e infinite} is Π₄ (the complement of B1); {e : B_e = ℕ} is Π₂-complete (∀a of Π₂); {e : B_e cofinite} = {e : the Σ₂ complement is finite} = Fin^{∅′}, which is Σ₃-complete. Parameters outside ℕ have empty fibres in every construction. They therefore do not affect "finitely many infinite", "infinitely many infinite" or "I ⊇ ℕ". For the cofinite property only the ℕ-part is claimed. ∎

So the counting ladder now has a natural single-polynomial rung at Σ₄ (and Π₄), unconditionally over ℤ[T]. This answers Open problem 2 of SolutionCountLevelsUnderSingleFoldRepresentations, and item 19 of the fine-grained-undecidability report on finite-fold representations.

## C. Strong reducibility between H10 and its solvability probability

Setting of SolvabilityProbabilitiesAreNotRandom and SolvabilityProbabilitiesAndStrongReducibilities: Ω(A) = Σ_{x∈A} 2^{−|code(x)|} for a complete prefix code of computable measure.

**Theorem C1.** Ω(H10) ≤_tt H10 for every such code.

*Proof.* H10 is wtt-complete (it is 1-complete, by MRDP). So Ω(H10) ≡_wtt H10 by the earlier package SolvabilityProbabilitiesAndStrongReducibilities, and hence Ω(H10) ≤_wtt ∅′. Every X ≤_wtt ∅′ satisfies X ≤_tt ∅′. Let Φ have computable use bound u. For each σ ∈ 2^{u(x)}, the question "Φ^σ(x)↓ = 1" is Σ₁, so it is m-reducible to ∅′ via a query q_σ. Then X(x) = ⋁_σ [∅′↾u(x) = σ ∧ q_σ ∈ ∅′], a total truth table. Finally ∅′ ≡₁ H10. ∎

**Theorem C2.** Let the i-th instance x_i (in a fixed computable enumeration of all polynomials) have codeword 1^i 0. This prefix code is complete and has computable measure Σ 2^{−(i+1)} = 1. Then Ω(H10) = Σ_{i: x_i ∈ H10} 2^{−(i+1)}. H10 is coinfinite, so this binary expansion is the unique one, and bit i + 1 of Ω(H10) equals χ_{H10}(x_i). Hence H10 ≡₁ Ω(H10) as sets of digits. ∎

So the earlier open question "is H10 ≤_tt Ω(H10)?" has a positive answer for some complete computable-measure codes. Theorem C1 gives the converse direction for all codes. The question remains open for size-based (self-delimiting coefficient-list) codes. Whether a complete computable-measure code with H10 ≰_tt Ω(H10) exists is also open; it would show that the answer depends on the code.

## Earlier packages affected

- ProvableReductionsBetweenUndecidableProblems, Question 6 ("least S with H10 ≤^S H10_T, between Con(T) and RFN_Σ₁(T)"): SETTLED. The answer is Con(T) (A2), with the gap strict (A3).
- ReflectionCostOfProvabilityReductions, Question 1.4 ("is there an unfaithful correct reduction provable in some S ⊬ RFN_Σ₁(T)?"): SETTLED, yes: the Rosser reduction in EA + Con(T). Its Theorem 1.2 (faithful ⇔ RFN) stands. The remark there that any such f "would have to be exotic" is answered by a one-line self-referential construction.
- SolutionCountLevelsUnderSingleFoldRepresentations, Open problem 2 (Σ₄-completeness of "only finitely many infinite fibres"): SETTLED, PROVED over D[T] and conditional on FF over ℕ, ℤ. Its ladder §5 gains Σ₄/Π₄ rungs realised by a single polynomial.
- SolvabilityProbabilitiesAndStrongReducibilities and TiersOfUndecidability ("whether H10 ≤_tt Ω(H10) is open"): the direction Ω ≤_tt H10 is PROVED for all codes, and H10 ≤_tt Ω is PROVED for one complete code. Size-based codes stay open.

## Still open

1. Inf(ℤ) not c.e. without finite-fold representations. The obstruction in SolutionCountLevelsUnderSingleFoldRepresentations, Remark 2.4, stands: unconditional gadgets switch only between counts c and ω on Σ₁ events. A natural route ("solutions indexed by steps before halting") needs a finite-fold Diophantine relation of exponential growth, i.e. Matiyasevich's 2010 condition, i.e. FF.
2. Inf over O_K, ℚ and F_q[t]: these still reduce to finite-fold Diophantine models of ℕ in those rings. It is not known whether the Alpöge et al., Bhargava–Burungale (arXiv 2611.16130) or Demeyer / Goel (arXiv 2612.04094) definitions are finite-fold.
3. Ex_k over ℤ (d.c.e.-completeness): still needs a single-fold, or constant-fold, Diophantine definition of ℕ in ℤ.
4. Theorem 4.1(c) of SolutionCountLevelsUnderSingleFoldRepresentations over a general D[T] (all but finitely many fibres infinite, with parameters ranging over all of D[T]): open. It needs fibres over non-ℕ parameters to be made infinite, and for domains with large automorphism groups any such construction must respect orbits.
5. FD_fg over ℤ (decidable-or-1-complete fragments): untouched.
6. H10 ≤_tt Ω(H10) for size-based codes. The exact level of "I(P) ∩ ℕ computable", i.e. the index set of computable Π₂ sets.

## Credits

Rosser (1936); Gödel's second incompleteness theorem; Gaifman–Dimitracopoulos (formalised MRDP in EA, 1982); Kurahashi (arXiv 1902.06863) and Lindström (*Aspects of Incompleteness*) on Rosser provability; Miller–Shlapentokh (arXiv 1706.03302, Thm 4.9, Prop. 3.1); Matiyasevich (finite-fold problem, 1974, 2010); OpenAI preprint *Single-fold Diophantine representations* (2026) and Cantone–Omodeo (arXiv 2611.38234), used only as a named hypothesis; Davis (1972); Lagrange's four-square theorem; earlier packages cited by name above.

Authored by AI; not verified by humans.
