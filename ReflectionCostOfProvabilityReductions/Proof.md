# The reflection cost of provability reductions, base theories, and consistency ranks: proofs

Status: written proof, not independently audited.

## 0. Conventions

EA = IΔ₀ + exp. Theories are c.e., sound and contain EA. σ(F) := ∃y F(y) = 0 (integer unknowns) for an integer polynomial F, and Pr_T is the standard Σ₁ provability predicate. H10_T is the problem with the same instances and the definition τ_T(G) := Pr_T(⌜σ(G)⌝). RFN_Σ₁(T) is uniform Σ₁-reflection: ∀φ ∈ Σ₁-Sent (Pr_T(φ) → True_Σ₁(φ)).

From the earlier package ProvableReductionsBetweenUndecidableProblems: H10 and H10_T are the same set; H10_T ≤ H10 provably in EA; if S ⊢ ∀F (σ(F) ↔ τ_T(f(F))) for some elementary f, then S ⊢ Con(T); and the identity is S-provably such a reduction iff S ⊢ RFN_Σ₁(T). The question left open was whether a cleverer f lowers the cost below RFN_Σ₁(T).

Standard ingredient (formalised MRDP, Gaifman–Dimitracopoulos 1982). There is an elementary φ ↦ F_φ on Σ₁ sentences such that EA ⊢ ∀φ ∈ Σ₁-Sent (True_Σ₁(φ) ↔ σ(F_φ)), and EA ⊢ ∀φ ∈ Σ₁-Sent Pr_EA(⌜φ ↔ σ(F_φ)⌝). The second statement says that the uniform construction of the equivalence proofs is verified in EA. It is the formalised form of the uniformity of the MRDP proof and is used in the same way in the earlier package.

## 1. The cost of reducing H10 to "T proves solvable"

**Definition 1.1.** An elementary f is an *S-correct* reduction H10 → H10_T if S ⊢ ∀F (σ(F) ↔ Pr_T(⌜σ(f(F))⌝)). It is *S-faithful* if moreover S ⊢ ∀F Pr_T(⌜σ(F) → σ(f(F))⌝), i.e. S knows that T sees the forward implication instance by instance. If T ⊢ ∀F (σ(F) → σ(f(F))), then f is EA-faithful, by formalised ∀-elimination.

Every reduction met in practice is faithful. Examples: the identity; any f for which EA proves "a solution of F yields a solution of f(F)" (straight-line transformations, sums of squares, Lagrange substitutions, Horner chains).

**Theorem 1.2.** For a sound S ⊇ EA the following are equivalent:
(i) there is an S-correct, S-faithful reduction H10 → H10_T;
(ii) the identity is an S-correct reduction;
(iii) S ⊢ RFN_Σ₁(T).

*Proof.* (ii) ⇔ (iii) is the earlier Theorem 5(d), and the identity is faithful, so (ii) ⇒ (i).
(i) ⇒ (iii). Work in S. Let φ be a Σ₁ sentence and assume Pr_T(φ). By the standard ingredient and T ⊇ EA, Pr_T(⌜φ → σ(F_φ)⌝), hence Pr_T(⌜σ(F_φ)⌝). By faithfulness, Pr_T(⌜σ(F_φ) → σ(f(F_φ))⌝), hence Pr_T(⌜σ(f(F_φ))⌝). By the backward half of correctness, σ(F_φ). By the standard ingredient, True_Σ₁(φ). So S ⊢ ∀φ (Pr_T(φ) → True_Σ₁(φ)). ∎

So a cleverer reduction can beat uniform Σ₁-reflection only by being unfaithful: T must be unable to see, even instance by instance, that solvability of F implies solvability of f(F), although this implication is true. Any such f would have to be exotic. Its target sentences σ(f(F)) are true exactly when σ(F) is (T is sound), yet T may fail to prove σ(F) → σ(f(F)).

**Proposition 1.3 (what every correct reduction costs).** Let f be S-correct.
(a) S ⊢ Con(T). (Earlier package.)
(b) For every Π₁ sentence π, S ⊢ π → Con(T + ¬σ(f(F_{¬π}))), where F_{¬π} represents the Σ₁ sentence ¬π. So S proves that T is consistent with each member of a family of true Π₁ sentences {¬σ(f(F_{¬π})) : π true Π₁} that is in one-one correspondence with the true Π₁ sentences.
(c) RFN_Σ₁(T) is equivalent over EA to ∀π ∈ Π₁ (True(π) → Con(T + π)). So S ⊢ RFN_Σ₁(T) iff, in (b), the family can be replaced by the true Π₁ sentences themselves. Faithfulness is exactly what effects this replacement: it gives T ⊢ π → ¬σ(f(F_{¬π})) instance by instance, provably in S.

*Proof.* (b) Backward half for F = F_{¬π}: S ⊢ ¬σ(F_{¬π}) → ¬Pr_T(σ(f(F_{¬π}))), and ¬σ(F_{¬π}) ↔ π by the standard ingredient. (c) The equivalence is standard: if T proves a false Σ₁ sentence ψ, then ¬ψ is a true Π₁ sentence inconsistent with T, and conversely. Faithfulness gives Pr_T(σ(F_{¬π}) → σ(f(F_{¬π}))), i.e. Pr_T(¬σ(f(F_{¬π})) → π). So Con(T + ¬σ(f(F_{¬π}))) implies Con(T + π). ∎

**Status of the general question.** OPEN: is there a sound S with S ⊢ Con(T), S ⊬ RFN_Σ₁(T), and an S-correct (necessarily unfaithful) reduction? Theorem 1.2 reduces this to the existence of an unfaithful correct reduction. Proposition 1.3(b) gives the exact obstruction: S would have to prove consistency of T with a "shadow" family of true Π₁ sentences, one for each true Π₁ sentence, without proving it for the sentences themselves.

## 2. Base theories of the main reductions

Witness-growth criterion (earlier package, Proposition 7): if a reduction is provable in IΔ₀ (with a Δ₀-definable, IΔ₀-provably total f), the least witnesses of corresponding yes-instances are polynomially related in value. With EA, they are elementarily related.

| reduction | forward half | backward half | least base theory |
|---|---|---|---|
| systems → one equation (sum of squares) | IΔ₀ | IΔ₀ | IΔ₀ |
| H10(Z) → H10(N) (y = u − v) | IΔ₀ | IΔ₀ | IΔ₀ |
| H10(N) → H10(Z) (four squares) | Lagrange's theorem: IΔ₀ + a weak Δ₀ pigeonhole principle (Berarducci–Intrigila 1991); reported provable in IΔ₀ + Ω₁ (cited by Bovenzi–D'Aquino), not checked | IΔ₀ | ≤ IΔ₀ + Ω₁ (as cited) |
| straight-line form H10 → H_n (one fresh unknown per product) | IΔ₀ | IΔ₀ | IΔ₀ |
| Horner chain (bits of the input into a value, companion package ResourceBoundedIsomorphismOfDiophantineProblems) | IΔ₀ (the chain values are ≤ the encoded number) | IΔ₀ | IΔ₀ |
| halting set → H10 (MRDP, hence the constant-term form R(z) = val(1w)) | EA (Gaifman–Dimitracopoulos) | EA | EA; IΔ₀ open, and IΔ₀ ⊢ MRDP would give NP = co-NP (Wilkie) |
| H10 → Pell-torus systems over polynomial rings | EA | EA | exactly EA: not provable in IΔ₀ by the witness criterion (earlier package, Proposition 8) |

*Proofs of the IΔ₀ rows.* In each case the target witness is a polynomial (in value) function of the source witness and the instance, given by a Δ₀ formula. Both halves are ∀∀(Δ₀ → ∃ bounded Δ₀) statements whose verification is polynomial identity checking. For the Horner chain, x_i is the value of the first i + 1 bits of 1w, so all chain values are ≤ val(1w), and the identity x_i = 2x_{i−1} + b_i is checked by Δ₀ induction on i. ∎

So below EA the collapse of the companion package splits. The "encoding layer" (systems, single equations, fixed shapes, product fragments, bits into constant terms) is IΔ₀-provable, while the one universal step (MRDP for the halting set) is exactly where provability in weak arithmetic is open. A project package (BoundedArithmeticNPEqualsD, unaudited) argues that S¹₂ proves NP = D, so that for bounded theories T ⊇ S¹₂, T ⊢ MRDP iff T ⊢ NP = co-NP. We cite this as an unaudited input and do not use it.

## 3. Consistency ranks beyond ε₀

Fix an elementary linear ordering (≺, field D) with an EA-elementary notation for each α ∈ D, and the progression EA_0 = EA, EA_α = EA + {Con(EA_β) : β ≺ α} (fixed point in EA). For an EA-provably complete problem (P, σ) and a no-instance x put ρ(x) := min{α : EA_α ⊢ ¬σ(x)} (∞ if none).

**Hypothesis H(T, λ).** (H1) EA proves that ≺ is a linear order and, for β ≺ α, EA_β ⊆ EA_α. (H2) T ≡_{Π₁} ⋃_{α ≺ λ} EA_α: T and the union prove the same Π₁ sentences.

**Theorem 3.1.** Assume H(T, λ), and that every EA_α (α ≺ λ) is sound, which holds when ≺ restricted to λ is a well-ordering. Then:
(a) ρ(x) ≺ λ iff T ⊢ ¬σ(x);
(b) the values of ρ on T-refutable instances are exactly 0 and the successors α + 1 ≺ λ; no limit is a value, and λ is the supremum but not a value;
(c) ρ is invariant under reductions whose two halves are EA-provable.

*Proof.* As for PA in the earlier package (InstanceProfilesOfUndecidableProblems, Theorem 13), with (H2) replacing the Schmerl–Beklemishev formula. (a) ¬σ(x) is Π₁. (b) For α + 1 ≺ λ, the instance x_α := f(γ_α), with EA ⊢ ¬σ(x_α) ↔ Con(EA_α), has ρ = α + 1. It is refuted in EA_{α+1}, and in no EA_β with β ⪯ α by (H1) and Gödel's second theorem for the sound EA_α. Limits: a proof uses finitely many axioms Con(EA_{β_i}). (c) EA-provable equivalence of the Π₁ sentences ¬σ(x) and ¬σ(g(x)). ∎

**Known instances of (H2).** T = PA (and ACA₀, which is Π₁-conservative over PA): λ = ε₀ (Schmerl 1979; Beklemishev, Arch. Math. Logic 42, 2003). T = IΣ_n: λ = ω_{n+1} (Beklemishev's Π₁-ordinals, Provability algebras and proof-theoretic ordinals I, Ann. Pure Appl. Logic 128, 2004; recalled, statement not re-read). For stronger theories (ATR₀ with ordinal Γ₀, Π¹₁-CA₀, KP and further) the analogous Π₁-conservation statements are expected to follow from their ordinal analyses by Schmerl-type arguments. We did not check them, so Theorem 3.1 is CONDITIONAL for them. Pakhomov–Walsh (Reflection ranks and ordinal analysis, J. Symb. Logic 2021) give a notation-free Π¹₁-reflection rank equal to the proof-theoretic ordinal for Π¹₁-sound extensions of ACA₀⁺. That is a Π¹₁ analogue, not the Π₁ statement (H2).

**ZFC.** No natural notation system is known for which H(ZFC, λ) holds. Without a fixed notation the rank collapses (Turing 1939, Feferman 1962: every true Π₁ sentence is provable at a stage of height ω + 1 of a suitable progression; earlier package, Remark 14). So for ZFC the instance rank exists only relative to a notation system, and its height is the open question of the Π₁-ordinal of ZFC. OPEN.

**Uniform statement.** For every theory T for which some notation satisfies H(T, λ), the T-refutable instances of every EA-provably complete Diophantine problem carry the rank function ρ with value set {0} ∪ {α + 1 : α + 1 ≺ λ}, the same for all such problems. The rank height is the Π₁-ordinal λ of T, and it is an invariant of T, not of the problem.

## 4. Weakest steps

- Theorem 1.2 uses the uniform formalised MRDP (standard ingredient). It is the same input as the earlier package's Theorem 5(d).
- The Lagrange row of §2 is cited at second hand. The IΔ₀ claims for the other rows are routine but not written out formally.
- Theorem 3.1 beyond PA and IΣ_n is conditional on (H2).
