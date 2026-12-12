# Proofs

Status: informal, not independently audited. "Base package": FixedObjectUniversalityForDecisionProblems. W_e^{[n]} = {m : ⟨n, m⟩ ∈ W_e}.

## 1. Counting questions on one fixed object

**Lemma 1.1 (three parameters).** There is a finite system of equations of the forms z = x + y, z = x·y, z = 1, z = E, z = N, z = M_0, each parameter symbol occurring once, which is solvable with E := e, N := n, M_0 := m iff m ∈ W_e^{[n]}.

*Proof.* The relation {(e, n, m) : ⟨n, m⟩ ∈ W_e} is c.e.; argue as in the base Lemma 1.1 with three parameters. ∎

**Theorem 1.** Let P have a pinned bilinear interface for a unimodular B (or any B with B ⊗ ℚ ≠ 0, with the status of base Theorem 1.3). There are X* and m_0, m_1, m_2, m_3 with

  Sol(e, n, m) := P(X*, m_0 + e m_1 + n m_2 + m m_3) ⟺ m ∈ W_e^{[n]}  (e, n, m ∈ ℕ).

Put
- Inf_e = {n : Sol(e, n, m) for infinitely many m},
- Fin_e = {n : Sol(e, n, m) for finitely many m},
- Cof_e = {n : Sol(e, n, m) for all but finitely many m},
- Coi_e = ℕ ∖ Cof_e.

Then {Inf_e} = all Π⁰₂ sets, {Fin_e} = all Σ⁰₂ sets, {Cof_e} = all Σ⁰₃ sets and {Coi_e} = all Π⁰₃ sets.

*Proof.* The first display is base Theorems 1.2/1.3 and 2.1 applied to Lemma 1.1; the parameters enter linearly through three right sides. Inf_e = {n : W_e^{[n]} infinite} is Π⁰₂, Fin_e is Σ⁰₂, and Cof_e is Σ⁰₃, by counting quantifiers over a c.e. relation.
Conversely let Y be Π⁰₂. Inf = {i : W_i infinite} is Π⁰₂-complete (Soare IV.3), so there is a computable h with n ∈ Y ⟺ W_{h(n)} infinite. The set {⟨n, m⟩ : m ∈ W_{h(n)}} is c.e.; let e be an index. Then W_e^{[n]} = W_{h(n)}, so Inf_e = Y. Complementing gives Σ⁰₂ for Fin_e. For Σ⁰₃ use the Σ⁰₃-completeness of Cof = {i : W_i cofinite} with a computable reduction g, and take e an index of {⟨n, m⟩ : m ∈ W_{g(n)}}. Complementing gives Π⁰₃. ∎

## 2. Index sets one level up

**Lemma 2.1 (acceptability).** The numbering e ↦ Fin_e is computably equivalent to the numbering i ↦ W_i^{∅′} of Σ⁰₂ sets: there are computable maps a, b with Fin_{a(i)} = W_i^{∅′} and W_{b(e)}^{∅′} = Fin_e. The same holds for e ↦ Cof_e and i ↦ W_i^{∅″}.

*Proof.* W_i^{∅′} is Σ⁰₂ uniformly in i (Post's theorem, uniform form), so the proof of Theorem 1 produces e = a(i) computably: the reduction to Fin is uniform. Conversely Fin_e is Σ⁰₂ uniformly in e, hence c.e. in ∅′ uniformly, giving b. The same for Σ⁰₃ and ∅″. ∎

**Theorem 2.** For every property 𝒬 of sets, {e : Fin_e ∈ 𝒬} ≡_m {i : W_i^{∅′} ∈ 𝒬}, and {e : Cof_e ∈ 𝒬} ≡_m {i : W_i^{∅″} ∈ 𝒬}. Hence, by Soare's index-set theorems relativised to A = ∅′ and A = ∅″ (the reductions built there are computable, obtained by s-m-n with the oracle used only inside the machines constructed, so they relativise with computable reductions):

| question about the section | Fin_e (Σ⁰₂ family) | Cof_e (Σ⁰₃ family) |
|---|---|---|
| empty | Π⁰₂-complete | Π⁰₃-complete |
| finite | Σ⁰₃-complete | Σ⁰₄-complete |
| infinite | Π⁰₃-complete | Π⁰₄-complete |
| all of ℕ | Π⁰₃-complete | Π⁰₄-complete |
| cofinite | Σ⁰₄-complete | Σ⁰₅-complete |
| computable from ∅′ (resp. ∅″) | Σ⁰₄-complete | Σ⁰₅-complete |
| Turing-equivalent to ∅″ (resp. ∅‴) | Σ⁰₅-complete | Σ⁰₆-complete |

*Proof.* The maps a, b of Lemma 2.1 are many-one reductions in both directions between the index sets. Relativise: Π₁^A, Σ₂^A, Π₂^A, Σ₃^A, Σ₄^A with A = ∅^{(j)} are Π⁰_{j+1}, …, Σ⁰_{j+4} (Post). ∎

For the Π-families (Inf_e, Coi_e) the table holds with sections replaced by their complements.

## 3. The Σ¹₁ object

Let 𝔘_{k,a} be the universal Witt equation of UniversalSigmaOneOneDiophantineEquations (Thm 3.2 there) and S_k = {a : 𝔘_{k,a} solvable}. By Thm 1.1 and 3.2 there, S_k = {a : R_{k,a} has an infinite chain}, every Σ¹₁ set is some S_k, and the proof of Thm 1.1 is uniform: if X ⊆ ℕ² is Σ¹₁, there is a computable f with S_{f(x)} = {a : (x, a) ∈ X}. (This is the s-m-n property of the numbering.) Write T_{k,a} for the computable tree of finite chains of R_{k,a}; then a ∉ S_k iff T_{k,a} is well-founded.

Facts used: Σ¹₁ and Π¹₁ are closed under ∧, ∨, ∃⁰ and ∀⁰ (number quantifiers), uniformly; there is a Σ¹₁ set C that is not Π¹₁ (for example a Σ¹₁-complete set).

**Theorem 3.**
(1) {k : S_k = ∅} and {k : S_k finite} are Π¹₁-complete.
(2) {k : S_k ≠ ∅}, {k : S_k infinite}, {k : S_k cofinite} and {k : S_k = ℕ} are Σ¹₁-complete.
(3) {(k, k′) : S_k ⊆ S_{k′}} and {(k, k′) : S_k = S_{k′}} are complete for 𝔇 := {sets of the form {x : ∀a (A(x, a) ∨ B(x, a))} with A ∈ Π¹₁, B ∈ Σ¹₁}. 𝔇 contains Σ¹₁ ∪ Π¹₁, and 𝔇 ⊊ Δ¹₂. In particular these sets are neither Σ¹₁ nor Π¹₁.
(4) H = {k : S_k ∈ Δ¹₁} lies in 𝔇̌ := {∃a (B ∧ A) : B ∈ Σ¹₁, A ∈ Π¹₁} and is Σ¹₁-hard and Π¹₁-hard.
(5) Cpl = {k : S_k is m-complete for Σ¹₁} lies in ∃⁰𝔇 and is Σ¹₁-hard and Π¹₁-hard.

*Proof.* Upper bounds. (1) S_k = ∅: ∀a (a ∉ S_k), Π¹₁. Finite: ∃N ∀a > N (a ∉ S_k), Π¹₁. (2) Nonempty ∃a, infinite ∀N ∃a > N, cofinite ∃N ∀a > N (a ∈ S_k), all of ℕ ∀a: all Σ¹₁. (3) Inclusion: ∀a (a ∉ S_k ∨ a ∈ S_{k′}), a 𝔇-form. Equality: a conjunction of two inclusions; ∀a C_1 ∧ ∀a C_2 = ∀(a, i) C_i, so 𝔇 is closed under ∧.
(4) By Spector–Kleene boundedness, the Π¹₁ set ℕ ∖ S_k = {a : T_{k,a} well-founded} is hyperarithmetic iff there is a notation d ∈ O such that every well-founded T_{k,a} has rank < |d|. For d ∈ O, "T_{k,a} has an order-preserving map into {d′ : d′ <_O d}" is Σ¹₁ in (k, a, d) (existence of a function) and implies well-foundedness. So
 k ∈ H ⟺ ∃d [d ∈ O ∧ ∀a (a ∈ S_k ∨ ∃ order-preserving T_{k,a} → <_O↾d)].
"d ∈ O" is Π¹₁; the bracket after it is ∀⁰ of Σ¹₁, hence Σ¹₁. This is a 𝔇̌-form.
(5) Fix a Σ¹₁-complete set C. k ∈ Cpl ⟺ ∃i [φ_i total ∧ ∀x ((x ∉ C ∨ φ_i(x) ∈ S_k) ∧ (x ∈ C ∨ φ_i(x) ∉ S_k))]: "φ_i total" is Π⁰₂ ⊆ Σ¹₁, and the rest is a 𝔇-form, so the bracket is in 𝔇 and the set in ∃⁰𝔇.

Lower bounds. Let X be Σ¹₁ and C as above. By s-m-n choose computable f_1, f_2 with S_{f_1(x)} = ℕ if x ∈ X and = ∅ otherwise, i.e. S_{f_1(x)} = {a : x ∈ X}; and S_{f_2(x)} = {a : x ∈ X ∨ a ∈ C}.
- f_1 reduces X to each set of (2) and ℕ ∖ X to each set of (1). Since X is an arbitrary Σ¹₁ set, (1) and (2) are complete.
- (4): S_{f_2(x)} = ℕ (hyperarithmetic) if x ∈ X and = C (not Δ¹₁) otherwise, so X ≤_m H: H is Σ¹₁-hard. For Π¹₁-hardness, let Y = ℕ ∖ X and S_{f_3(x)} = {a : x ∈ X ∧ a ∈ C}: it is ∅ if x ∈ Y and C otherwise, so Y ≤_m H.
- (5): S_{f_2(x)} is ℕ (not complete) if x ∈ X and C (complete) otherwise, so ℕ ∖ X ≤_m Cpl: Π¹₁-hard. S_{f_4(x)} = {a : x ∈ X ∧ a ∈ C} is C if x ∈ X and ∅ otherwise: Σ¹₁-hard.
- (3): Let Z = {x : ∀a (A(x, a) ∨ B(x, a))} ∈ 𝔇. Choose S_{g(x)} = {a : ¬A(x, a) ∨ B(x, a)} and S_{g′(x)} = {a : B(x, a)}, both uniformly Σ¹₁. Then S_{g′(x)} ⊆ S_{g(x)} always, and S_{g(x)} ⊆ S_{g′(x)} ⟺ ∀a (¬A → B) ⟺ x ∈ Z. So x ↦ (g(x), g′(x)) reduces Z to inclusion and to equality.

𝔇 versus Δ¹₂. Every set in 𝔇 is ∀a (∀f ¬α ∨ ∃g β) = ∀a ∀f ∃g (¬α ∨ β), which is Π¹₂, and its complement is ∃a (¬A ∧ ¬B) with ¬A ∈ Σ¹₁ and ¬B ∈ Π¹₁, which is Σ¹₂; so 𝔇 ⊆ Δ¹₂. Since Σ¹₁ and Π¹₁ have universal sets, so does 𝔇: U_𝔇 = {(j, x) : ∀a (A_{j₁}(x, a) ∨ B_{j₂}(x, a))}. The diagonal set {x : (x, x) ∉ U_𝔇} is in the dual class 𝔇̌ ⊆ Δ¹₂ and not in 𝔇. So 𝔇 ⊊ Δ¹₂. A 𝔇-complete set is not in Σ¹₁ (otherwise every Π¹₁ set would be Σ¹₁, as Π¹₁ ⊆ 𝔇), and not in Π¹₁, symmetrically. ∎

**Corollary 4.** Let 𝒬 be a class of Σ¹₁ sets other than ∅ and the class of all Σ¹₁ sets. Then {k : S_k ∈ 𝒬} is Σ¹₁-hard or Π¹₁-hard; in particular it is not arithmetical, and not decidable.

*Proof.* If ∅ ∉ 𝒬, pick T ∈ 𝒬. For Σ¹₁ X choose by s-m-n S_{f(x)} = {a : x ∈ X ∧ a ∈ T}, which is T if x ∈ X and ∅ otherwise. So X ≤_m {k : S_k ∈ 𝒬}, which is Σ¹₁-hard. If ∅ ∈ 𝒬, apply this to the complementary class and obtain Π¹₁-hardness. A Σ¹₁-hard (or Π¹₁-hard) set is not arithmetical, because arithmetical sets are Δ¹₁ and a Σ¹₁-complete set is not. ∎

**Remark 5 (degree spectra).** Sections of X* are exactly the c.e. sets, so their Turing degrees are exactly the c.e. degrees; sections of the Witt object are exactly the Σ¹₁ sets. These are tautological. The natural question is the degree of the full problem of a fixed object, i.e. of {c : Sol(Γ, c)} with all right sides varying. We do not settle it (README, open question 3).
