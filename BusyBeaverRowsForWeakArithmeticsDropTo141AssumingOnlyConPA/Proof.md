# Proof: Busy Beaver independence rows by transfer, and the equiconsistency barrier

## 0. Conventions

We follow the bbchallenge "Logical independence" page and E. Glazer's audit *Numerical Busy Beaver bounds for NF132, ZF159 and PA141* (busy-beaver repository, 11 December 2026). For a theory T and size k, the *row statement* is

R(T, k): ∀b ¬Prov_T(⌜BB(k) ≤ ḃ⌝),

where "BB(k) ≤ b" says every halting blank binary k-state machine halts within b moves. The table entry "k" for T means EFA + Con(T) ⊢ R(T, k). An entry "k assuming Con(S)" means EFA + Con(T) + Con(S) ⊢ R(T, k). R(T, k) for one k gives it for all larger k (pad with unused states and redirect the halt, as in the audit).

A *T′-machine* of size k is a blank binary machine M with

- (M1) EFA ⊢ H_M → ¬Con(T′), via an elementary construction of a T′-refutation from a halting trace, and
- (M2) T′ ⊢ ¬H_M → Con(T′),

where H_M is "M halts". The audit establishes (M1)–(M2) for (T′, k) = (NF, 132), (ZF, 159), (PA, 141) and derives R(T′, k) in EFA + Con(T′).

**Named inputs.** [G] the audit above, for PA141 and ZF159 as stated there. [Wiki] the bbchallenge page, for the facts "ZFC proves Con(NF + AxCount)", "NF + AxCount proves Con(Z)" and "NF + CS proves Con(ZFC)". Proof translations: [HP] P. Hájek and P. Pudlák, *Metamathematics of First-Order Arithmetic*, for the elementary translation of proofs in PRA, IΣ₁, EFA (with exp), SEFA and Q + IΔ₀ + Ω₁ (with ω₁) into PA-proofs via Δ₀/Σ₁ definitions of the extra function symbols; [Av] J. Avigad, *Formalizing forcing arguments in subsystems of second-order arithmetic* (APAL 1996), for the polynomial translation of WKL₀ and RCA₀ proofs of arithmetic sentences into IΣ₁-proofs, verifiable in weak arithmetic.

## 1. The inclusion transfer

**Lemma 1.1.** Let T and S be theories such that EFA proves: every T-proof of an arithmetic sentence φ yields an S-proof of φ (with the fixed translation of the language and numerals). Then

EFA + Con(S) ⊢ R(S, k) → R(T, k).

*Proof.* Work in EFA + Con(S). Suppose Prov_T(⌜BB(k) ≤ ḃ⌝) for some b. The hypothesis gives Prov_S(⌜BB(k) ≤ ḃ⌝), contradicting R(S, k). ∎

The translation has to preserve the specific numeral term ḃ up to an S-provable identity whose proof EFA can build from b. For the arithmetic theories below this is the standard identity between binary-numeral conventions, proved by an elementary induction on the length of b. The audit uses the same conventions in all rows.

**Theorem 1.2 (weak arithmetic rows).** For T ∈ {EFA, SEFA, PRA, IΣ₁, RCA₀, WKL₀, Q, IΔ₀ + Ω₁, S₂},

EFA + Con(T) + Con(PA) ⊢ R(T, 141).

So each of the rows EFA (187), SEFA (305), PRA / IΣ₁ / RCA₀ / WKL₀ (235) and Q + IΔ₀ + Ω₁ (217) gets the entry **141 assuming Con(PA)**.

*Proof.* [G] gives EFA + Con(PA) ⊢ R(PA, 141). Each listed T is contained in PA after the translation of [HP] (EFA, SEFA, PRA, IΣ₁, Q, IΔ₀ + Ω₁, S₂: their extra function symbols are Δ₀- or Σ₁-definable in PA, with fixed PA-proofs of their defining axioms and of the induction instances used). For RCA₀ and WKL₀, [Av] translates proofs of arithmetic sentences into IΣ₁-proofs, and IΣ₁ ⊆ PA. All these translations are elementary and verified in EFA. Apply Lemma 1.1 with S = PA. ∎

**Comparison.** The table lists, for these rows, the unconditional bound and "132 assuming Con(NF)". Over EFA, Con(NF) implies Con(PA): NF interprets PA in its Frege arithmetic, and an interpretation turns a PA-refutation into an NF-refutation elementarily. Con(PA) does not imply Con(NF): PA does not prove Con(PA), but NF ⊢ Con(PA), so EFA ⊬ Con(PA) → Con(NF) by Gödel's second theorem applied in NF. So (141, Con(PA)) is a new Pareto point, between (132, Con(NF)) and the unconditional entry. In the regime "EFA + Con(T) + Con(PA)" the previous best was the unconditional entry (EFA + Con(PA) ⊢ Con(T) for every listed T, so the extra hypothesis does not weaken the old entries). The improvements in that regime are 187 → 141, 305 → 141, 235 → 141 and 217 → 141.

**Theorem 1.3 (Zermelo row).** EFA + Con(Z) + Con(ZF) ⊢ R(Z, 159). So the Z row (219 unconditional, 170 assuming Con(NF + AxCount)) gets the further entry **159 assuming Con(ZF)**.

*Proof.* Z ⊆ ZF in the same language, with the same finite-ordinal arithmetic, and [G] gives EFA + Con(ZF) ⊢ R(ZF, 159). Apply Lemma 1.1. ∎

Over EFA, Con(ZF) implies Con(NF + AxCount), because ZFC (hence, for this arithmetic sentence, ZF) proves Con(NF + AxCount): if NF + AxCount were inconsistent, ZF would prove its inconsistency by Σ₁-completeness, which would make ZF inconsistent, and EFA formalises this. The converse fails by Gödel's second theorem. So (159, Con(ZF)) and (170, Con(NF + AxCount)) are incomparable Pareto points: fewer states against a stronger hypothesis.

For Z₂ and KP, Lemma 1.1 with ZF also gives "159 assuming Con(ZF)". This is dominated by the listed "132 assuming Con(NF)", since ZF ⊢ Con(NF) (Holmes–Wilshaw), so Con(ZF) implies Con(NF) over EFA.

## 2. The equiconsistency barrier for unconditional transfers

Call M a *single-machine witness for T* if

EFA + Con(T) ⊢ ¬H_M ∧ ¬Prov_T(⌜¬H_M⌝).

All entries of the table are proved this way: a witness of size k gives R(T, k), because a T-proof of BB(k) ≤ b, together with a b-step simulation that T can verify, would give a T-proof of ¬H_M.

**Proposition 2.1 (sufficient).** Let M be a T′-machine of size k. Suppose that T-proofs of arithmetic sentences translate elementarily into T′-proofs, and that EFA ⊢ Con(T) → Con(T′). Then EFA + Con(T) ⊢ R(T, k).

*Proof.* In EFA + Con(T) we have Con(T′), so [G] gives R(T′, k), and Lemma 1.1 with S = T′ gives R(T, k). ∎

**Proposition 2.2 (necessary).** Let M be a T′-machine, and let T and T′ be consistent extensions of EFA (via interpretation).

1. If T ⊢ Con(T′), then M is not a single-machine witness for T.
2. If T′ ⊢ Con(T), then M is not a single-machine witness for T.

*Proof.* (1) By (M1), EFA ⊢ Con(T′) → ¬H_M, so T ⊢ ¬H_M. The T-proof is a fixed object, so EFA ⊢ Prov_T(⌜¬H_M⌝), and the second conjunct of the witness property fails.
(2) Suppose EFA + Con(T) ⊢ ¬H_M. Then T′ ⊢ Con(T) → ¬H_M, and with T′ ⊢ Con(T) and (M2), T′ ⊢ Con(T′). This contradicts Gödel's second theorem for the consistent T′. So the first conjunct is not provable. ∎

So a machine for one theory can serve another row unconditionally only if neither theory proves the other's consistency. When one is contained in the other, this essentially means that they are EFA-provably equiconsistent. The table already merges every such group into one row: ZF/ZFC/NBG, NF/Mac/BZ/BZC, PRA/IΣ₁/RCA₀/WKL₀, Q/IΔ₀ + Ω₁.

**Corollary 2.3 (no unconditional single-machine transfer between the current rows).** For every ordered pair of distinct rows among PA, PRA, SEFA, EFA, Z₂, KP, NF, Z, NF + AxCount, ZF and NF + CS, one theory of the pair is known to prove the consistency of the other. So by Proposition 2.2 none of the 132/141/159/170/181/187/219/235/245/305/350 machines is a single-machine witness for another of these rows.

The consistency facts used, each standard or from [Wiki]: PA ⊢ Con(PRA) (indeed PA ⊢ Con(IΣ₁)); PRA ⊢ Con(SEFA) and SEFA ⊢ Con(EFA) (standard: consistency of a theory with provably total functions at a fixed Grzegorczyk level is provable one level up; see Beklemishev on EA⁺); Z₂ and KP prove Con(PA); Z₂ ⊢ Con(KP); Mac and hence NF prove Con(Z₂) (second-order arithmetic is satisfied by (ω, P(ω)), with truth defined by Δ₀ separation from parameters); NF + AxCount ⊢ Con(Z) and ZFC ⊢ Con(NF + AxCount) [Wiki]; ZF ⊢ Con(Z) (V_{ω+ω}); ZF ⊢ Con(NF) (Holmes–Wilshaw); NF + CS ⊢ Con(ZFC) [Wiki]; and transitivity through these.

**The one pair not settled this way.** Q + IΔ₀ + Ω₁ (217) against EFA (187). EFA's machine would lower the Q row to 187 if EFA ⊢ Con(S¹₂) → Con(EFA). Both theories are finitely axiomatisable and sequential, so by H. Friedman's characterisation this is equivalent to S¹₂ interpreting EFA. That is generally believed false, because exponentiation cannot be shortened onto a definable cut. We did not settle it, and we record the transfer as not available.

## 3. What is and is not claimed

- Theorems 1.2 and 1.3 are new table entries in regimes with an extra consistency hypothesis. They are honest Pareto points but not unconditional records.
- Corollary 2.3 is a no-go for the transfer method. It does not show that the unconditional entries 187, 217, 235, 305 are optimal. A dedicated smaller machine for a weak theory is not excluded.
- Everything rests on [G] for the PA141 and ZF159 rows as audited there (paper proofs, not proof-assistant certified).
