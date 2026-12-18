# Laver tables, Diophantine forms and uniform reflection

## 0. Conventions and inputs

**Laver tables.** A_n is the classical Laver table on {1,…,2^n}, p_n is the least period of its first row, and σ(k) is the Σ⁰₁ sentence ∃n (p_n ≥ 2^k), with the table included in the witness as in Hu's paper. LT := ∀k σ(k). When LT holds, q(k) := min{n : p_n ≥ 2^k}.

**Monotonicity (classical; F1).** p_{n+1} ∈ {p_n, 2p_n}, because reduction mod 2^n is a homomorphism A_{n+1} → A_n (Laver 1995; Drápal 1997; Dehornoy, *Braids and Self-Distributivity*, Ch. X; reproved in Hu's Lemma "table"). The proof is finite combinatorics, so PA proves ∀n p_n ≤ p_{n+1}, and therefore PA ⊢ σ(k+1) → σ(k).

**Theories.** S is any of W⁻ = ZF + WA₀, W⁺ = ZFC + WA₀, T_H = ZFC + {∃ n-huge : n ≥ 1}. Arithmetic sentences are read through the ω-translation. Prov_S, Con(S), RFN_Δ(S) (uniform reflection for Δ-formulas, a single arithmetic sentence) and Tr_Δ (partial truth) are as in Hu §2. Th_Δ(ℕ) is the set of true Δ-sentences. Γ := Th_Π⁰₁(ℕ).

**Hu's theorems (used as stated, not reproved unless said).** Source: Roger Hu, *Classical Laver tables and the Wholeness Axiom* (AI-generated preprint, unreviewed), https://github.com/Rogerhu12/math-preprints, folder `laver-tables`.

- **(A)** PA ⊢ LT ↔ RFN_Σ⁰₁(S) ↔ RFN_Π⁰₂(S) ↔ Con(S+Γ), and the three theories have the same arithmetic provability predicate (Hu, Theorem A, i.e. Theorem "comparison:all").
- **(B)** In PA + LT: if S ⊢ "the program g is total", then for all sufficiently large k, g(k) < q(k) − 1 (Hu, Theorem B, i.e. Corollary "growth:program").

Every result below that uses (A) or (B) is labelled "assuming Hu's Theorem A/B". Where a step of Hu's argument is reproved here, this is said explicitly.

**Diophantine notation.** For R ∈ {ℕ, ℤ, ℚ} or R a subring of a number field, and P ∈ ℤ[x₁,…,x_ν], Solv_R(P) is the Σ⁰₁ sentence "P has a zero in R^ν". Elements of a number field are coded by rational coordinates in a fixed basis. The unknown count is ν, and parameters are substituted numerals. For a Σ⁰₁ set A ⊆ ℕ, a *representation of A over R with ν unknowns* is D ∈ ℤ[a, x₁,…,x_ν] with a ∈ A ⇔ Solv_R(D(a,·)) for all a ∈ ℕ.

**Inputs treated as proved.**
- [SX] Sun–Xie (Hexagon 2612.00568), Thm 1.1 / Prop 9.3: every c.e. A ⊆ ℕ has a representation over ℕ with 4 unknowns and over ℤ with 5. It is effective: from an explicit F with A = {a : ∃Z F(a,Z)=0} a fixed algorithm prints P_F and Q_F. ZF proves the theorem, which is ordinary mathematics. Whether PA proves it is open.
- [J] Jones (1982): representations over ℕ with 9 unknowns, and with 58 unknowns of degree 4.
- [BB] Bhargava–Burungale (arXiv 2611.16130): ℤ is Diophantine in ℚ. Bhargava–Burungale (2612.08971) together with the confirmed Alpöge et al. theorems (Dec 2026): ℤ is Diophantine in every number field K, and (our record) one polynomial defines ℤ in every subring of K. Hence every c.e. set has a representation over every number field K and every subring of K, with some finite number ν_K of unknowns.
- [S27] Sun (arXiv 2610.20691), through our package *HilbertTenthOverQIsManyOneCompleteWithTwentySevenUnknowns*. A computable query map (a,N) ↦ q(a,N) ∈ ℤ[x₁,…,x₂₇] with three properties: completeness (a ∈ A ⇒ Solv_ℚ(q(a,N)) for all N ≥ 1); soundness above an ineffective cutoff τ(a) (N ≥ τ(a) and Solv_ℚ(q(a,N)) ⇒ a ∈ A); and monotonicity in N.
- [T87] Our package *ManyOneHilbertTenthOverQWithEightyThreeUnknowns*, Thm 2.1, with Brox's specified 20-unknown definition of ℤ in ℚ: an explicit representation over ℚ with 87 unknowns.
- Decision procedures that ZF proves correct: a single polynomial equation of degree ≤ 2 over ℤ (Siegel 1972; Grunewald–Segal 1981) and over ℚ (Hasse–Minkowski). One-unknown equations over ℕ, ℤ, ℚ are decided in EFA (Cauchy root bound and rational root test).
- Our package *ExplicitFourUnknownEquationsIndependentOfPAZFAndNF* (the uniform Davis diagonal): for every consistent c.e. T there is an explicit P_T ∈ ℤ[w,x,y,z] with Solv_ℕ(P_T) ⇔ ¬Con(T), and ZF ⊢ Solv_ℕ(P_T) ↔ ¬Con(T).

**Two classical tools.**
- (Σ1) Formalised Σ⁰₁-completeness.
- (Löb) If T ⊢ □_T b → b, then T ⊢ b.

---

## Result 1. LT cannot be reached from any consistent Σ⁰₂ extension of S

**Theorem 1 (assuming Hu's Theorem A).** Let π be any Σ⁰₂ sentence.
1. If S + π ⊢ LT, then S ⊢ ¬π.
2. If LT is true, every Σ⁰₂ sentence π with S + π ⊢ LT is false. Hence S + Th_Σ⁰₂(ℕ) ⊬ LT, and S + Th_Σ⁰₂(ℕ) + ¬LT is consistent.

**Corollary 1.1 (assuming A and LT).**
- (a) LT is not S-provably equivalent to any Σ⁰₂ sentence. In particular it is not equivalent to a Π⁰₁ sentence, to the unsolvability of a single Diophantine equation over ℕ, ℤ, ℚ or any number field, or to any Boolean combination of Σ⁰₁ sentences.
- (b) Take ZFC together with all n-huge cardinals, add as axioms every true statement "the Diophantine equation E has no solution" (all E, all number fields), and add the entire true graph of the Busy Beaver function. The resulting theory still does not prove LT.

  Reason for (b): any proof uses finitely many such axioms. Their conjunction is a true Boolean combination of Σ⁰₁ sentences, hence Σ⁰₂.

**Proof.**

*Lemma 1.2.* PA ⊢ Con(S+Γ) → Con(S + Th_Σ⁰₂).

Work in PA. Suppose d derives ⊥ from S together with Σ⁰₂ sentences ∃x π_i(x) (i < r, each π_i Π⁰₁) with Tr_Σ⁰₂(∃x π_i(x)). By the definition of Tr_Σ⁰₂, choose n_i with Tr_Π⁰₁(π_i(n̄_i)). Choosing finitely many witnesses is done by induction on the length of the list, as in Hu §2.2. Prefix each premise with the ∃-introduction step from π_i(n̄_i). This gives a derivation of ⊥ from S + {π_i(n̄_i) : i < r}, whose premises are internally true Π⁰₁. Hence ¬Con(S+Γ). ∎

*Proof of 1.* Assume S + π ⊢ LT and argue inside S + π.
- By (A), formalised in S, LT gives Con(S+Γ), so by Lemma 1.2 it gives Con(S+Th_Σ⁰₂).
- S proves π → Tr_Σ⁰₂(⌜π⌝) for the fixed sentence π.
- So S + π ⊢ Con(S + π).

By Gödel's second incompleteness theorem (S + π is c.e. and interprets PA), S + π is inconsistent, that is, S ⊢ ¬π. ∎

*Proof of 2.* Suppose π is true and S + π ⊢ LT. By part 1, S ⊢ ¬π. Now ¬π is Π⁰₂, and RFN_Π⁰₂(S) holds by (A) and LT, so ¬π is true, which is a contradiction.

If S + Th_Σ⁰₂(ℕ) ⊢ LT, some finite conjunction π of true Σ⁰₂ sentences would satisfy S + π ⊢ LT. Since Σ⁰₂ is closed under conjunction up to PA-equivalence, this is excluded.

For the consistency claim: S + Th_Σ⁰₂(ℕ) is consistent because Lemma 1.2 and LT give Con(S+Th_Σ⁰₂). It does not prove LT, so adding ¬LT keeps it consistent. ∎

*Proof of 1.1.*
- (a) Suppose S ⊢ LT ↔ π with π ∈ Σ⁰₂. Then S + π ⊢ LT, so π is false by part 2. But LT is true, so π is true, which is a contradiction. Unsolvability over K is Π⁰₁ under the coding of K, and Boolean combinations of Σ⁰₁ sentences lie in Δ⁰₂ ⊆ Σ⁰₂.
- (b) Each "BB(m) = b" is Σ⁰₁ ∧ Π⁰₁. Apply part 2. ∎

**Corollary 1.3 (the Davis ladder; assuming A).** Let S₀ = S and S_{m+1} = S + Con(S_m). Let P_{S_m} be the explicit 4-unknown Davis–Sun–Xie equation with Solv_ℕ(P_{S_m}) ⇔ ¬Con(S_m).
- ZF + LT ⊢ ∀m ¬Solv_ℕ(P_{S_m}), and the same holds with 5 unknowns over ℤ.
- If LT is true, the true Π⁰₁ sentence ∀m ¬Solv_ℕ(P_{S_m}) does not imply LT over S.

So LT settles every rung of the explicit consistency ladder, but no amount of such Π⁰₁ information gives back LT.

*Proof.*
- First, PA + LT ⊢ ∀m Con(S_m) by induction on m (a Π⁰₁ induction). Con(S₀) follows from Con(S+Γ). If Con(S_i) holds for all i ≤ m, then each Con(S_i) is an internally true Π⁰₁ sentence, so S_{m+1} ⊆ S+Γ and Con(S_{m+1}) follows from Con(S+Γ).
- The index of P_{S_m} is primitive recursive in m. ZF proves the diagonal equivalence of our Davis package uniformly in m: its Proposition 4.1 uses only [SX] inside ZF.
- The last clause is Theorem 1(2) applied to a Π⁰₁ sentence. ∎

**Status:** proved, assuming Hu's Theorem A. Part 1 needs only the implication LT → Con(S+Γ).
**Credit:** Hu, Theorem A (https://github.com/Rogerhu12/math-preprints, `laver-tables`). Our Davis/Sun–Xie four-unknown package. The Busy Beaver graph as in E. Glazer's busy-beaver repository (https://github.com/elliotglazer/busy-beaver). Gödel; Kreisel–Lévy for the reflection/1-consistency background.

---

## Result 2. Which "Γ-variants" of Con(S+Γ) are equivalent to LT

**Theorem 2 (assuming Hu's Theorem A).** Write C(Δ) := Con(S + Th_Δ(ℕ)), formalised with Tr_Δ. Over PA:
1. C(Δ⁰₀) ↔ C(Σ⁰₁) ↔ Con(S). These are strictly weaker than LT, provided PA + Con(S) is consistent.
2. C(Π⁰₁) ↔ C(B(Σ⁰₁)) ↔ C(Σ⁰₂) ↔ LT. Here B(Σ⁰₁) is the class of Boolean combinations of Σ⁰₁ sentences.
3. LT → C(Π⁰₂) is not provable in PA, provided S + LT is consistent. For S = T_H this holds if ZFC + I3 is consistent, by Laver's theorem and the classical fact that I3 implies n-hugeness for all n. It transfers to W± by the arithmetic equivalence in (A).
4. Diophantine variants. Let Γ_R^ν be the set of true sentences ¬Solv_R(P) with P in ν unknowns. Then ZF proves C(Γ_ℕ^4) ↔ C(Γ_ℤ^5) ↔ C(Γ_ℚ^27) ↔ C(Γ_K^{ν_K}) ↔ LT, for every number field K and every subring of K.

So the variants split into three levels. Σ⁰₁ information gives only Con(S). Everything from Π⁰₁ up to Σ⁰₂ gives exactly LT. Π⁰₂ information gives something strictly stronger, namely 2-consistency.

**Proof.**

*1.* A true Σ⁰₁ sentence is provable in S by (Σ1), formalised. So a contradiction from S + true Σ⁰₁ sentences is a contradiction from S alone, and the converse is trivial. Strictness is Hu's own remark: PA + Con(S) ⊬ LT. That argument is checked in §9.

*2.* C(Σ⁰₂) → C(B(Σ⁰₁)) → C(Π⁰₁) holds by inclusion. C(Π⁰₁) ↔ LT is (A). C(Π⁰₁) → C(Σ⁰₂) is Lemma 1.2. ∎

*3.* Suppose PA ⊢ LT → C(Π⁰₂). Inside S + LT:
- LT is an internally true Π⁰₂ sentence;
- so C(Π⁰₂) gives Con(S + LT);
- so S + LT ⊢ Con(S + LT).

Gödel's second theorem then contradicts the consistency of S + LT. ∎

*4.* Each Γ_R^ν ⊆ Γ, so C(Γ) → C(Γ_R^ν). For the converse, let π be a true Π⁰₁ sentence, π ≡ ¬τ with τ Σ⁰₁. Let U₁ be the c.e. set of codes of true Σ⁰₁ sentences, and let D be its representation over R from [SX], [BB] or [S27]. ZF proves the representation, so S ⊢ ¬Solv_R(D(⌜τ⌝,·)) → π, since S ⊢ τ → ⌜τ⌝ ∈ U₁ → Solv_R(D(⌜τ⌝,·)).
- For R = ℕ, ℤ, K: ¬Solv_R(D(⌜τ⌝,·)) is true because τ is false.
- For ℚ with 27 unknowns, use q(⌜τ⌝, N*) with N* ≥ τ(⌜τ⌝). It exists although it is ineffective, and it is unsolvable by soundness. It S-implies π by completeness.

In each case replace each premise π_i of a contradiction derivation by its Diophantine surrogate. This shows C(Γ_R^ν) → C(Γ), and the transformation is carried out inside ZF. ∎

**Status:** proved, assuming A. Part 3 also needs Con(S+LT); part 4 is ZF-provable rather than PA-provable.
**Credit:** Hu Theorem A; [SX], [BB], [S27]; our Diophantine records; Laver (1995) for I3 ⊢ LT.

---

## Result 3. Diophantine reflection: the ladder from Con(S) to LT, with exact unknown and degree counts

For a ring R and a class 𝒞 of polynomials, put

DRFN_R^𝒞(S) := ∀P ∈ 𝒞 (Prov_S(Solv_R(P)) → Solv_R(P)),

a single Π⁰₂ sentence. 𝒞 = ν means ν unknowns; 𝒞 = deg ≤ d means total degree ≤ d.

**Theorem 3 (assuming Hu's Theorem A).**
1. PA ⊢ DRFN_ℕ^1(S) ↔ DRFN_ℤ^1(S) ↔ DRFN_ℚ^1(S) ↔ Con(S).
2. ZF ⊢ DRFN_ℤ^{deg≤2}(S) ↔ DRFN_ℚ^{deg≤2}(S) ↔ Con(S).
3. ZF ⊢ LT ↔ DRFN_ℕ^4(S) ↔ DRFN_ℤ^5(S) ↔ DRFN_ℚ^27(S) ↔ DRFN_ℚ^87(S) ↔ DRFN_K^{ν_K}(S) ↔ DRFN_ℕ^{58, deg≤4}(S), for every number field K and every subring of K.
   - The same holds with a single universal family: LT ↔ ∀a (Prov_S(Solv_ℕ(P_U(a,·))) → Solv_ℕ(P_U(a,·))), where P_U is the explicit 4-unknown Sun–Xie representation of the true Σ⁰₁ sentences.
   - Over PA instead of ZF, all of part 3 holds after adding the single true Π⁰₂ axiom "Solv_ℕ(P_U(a,·)) → a ∈ U₁" (the soundness half of [SX]).
4. Consequently, if PA + Con(S) is consistent, the reflection thresholds
   - ν*_ℕ := min{ν : DRFN_ℕ^ν(S) ↔ LT} ∈ {2,3,4},
   - ν*_ℤ ∈ {2,3,4,5},
   - ν*_ℚ ∈ {2,…,27},
   - d*_ℤ := min{d : DRFN_ℤ^{deg≤d}(S) is not ZF-equivalent to Con(S)} ∈ {3,4}

   are well defined, and every DRFN_ℕ^ν(S) with 1 < ν < 4 lies between Con(S) and LT.

**Proof.**

*1.* (←) Assume Con(S), and let S ⊢ Solv_ℕ(P) with P in one unknown.
- If P ≡ 0 there is nothing to prove.
- Otherwise every natural root satisfies x ≤ B(P), the sum of the absolute values of the coefficients. PA proves this.
- So ¬Solv_ℕ(P) is equivalent to a true Δ⁰₀ sentence. By (Σ1), S proves it, so S is inconsistent, which is a contradiction.

  The case ℤ is identical. For ℚ use the rational root theorem: denominators divide the leading coefficient and numerators divide the constant term, which again gives a Δ⁰₀ bound.

  (→) If ¬Con(S), then S ⊢ Solv_ℕ(x+1), which is false. ∎

*2.* (→) is as in 1, using 2x − 1. (←) Let Alg be the Siegel–Grunewald–Segal algorithm (over ℤ) or the Hasse–Minkowski algorithm (over ℚ), with ZF ⊢ "Alg is total and correct". Suppose S ⊢ Solv(P) with deg P ≤ 2 and ¬Solv(P).
- Then Alg(P) = no, a true Σ⁰₁ fact, which S proves.
- S ⊇ ZF proves that Alg is correct.
- Hence S ⊢ ¬Solv(P), and S is inconsistent.

All steps are carried out in ZF. ∎

*3.* (LT → DRFN) Each Solv_R(P) is Σ⁰₁, so RFN_Σ⁰₁(S) gives every DRFN, and (A) gives RFN_Σ⁰₁(S) from LT.

(DRFN_ℕ^4 → LT) Let S ⊢ τ with τ Σ⁰₁.
- S ⊢ τ → Tr_Σ⁰₁(⌜τ⌝).
- S ⊢ [SX] for U₁.
- So S ⊢ Solv_ℕ(P_U(⌜τ⌝,·)), and the S-proof is primitive recursive in the proof of τ.
- DRFN_ℕ^4 gives Solv_ℕ(P_U(⌜τ⌝,·)). The soundness half of [SX] gives ⌜τ⌝ ∈ U₁, that is, τ is true.

This proves RFN_Σ⁰₁(S), and (A) gives LT. The ℤ, K and 58-unknown cases are the same with [SX]-ℤ, [BB] and [J].

For ℚ with 27 unknowns: S ⊢ Solv_ℚ(q(⌜τ⌝,N)) for every N, by completeness proved in ZF. DRFN_ℚ^27 makes all of them true, in particular those with N ≥ τ(⌜τ⌝), and soundness gives τ. The ineffectivity of τ(·) is harmless here, because the reflection principle quantifies over all N. ∎

*4.* DRFN^ν is monotone in ν. Part 1 places ν = 1 at Con(S) and part 3 places ν = 4 at LT. Con(S) < LT strictly, by Hu's remark (checked in §9). The degree statement follows from parts 2 and 3 (Jones' degree-4 family). ∎

**Status:** proved. Parts 3 and 4 assume Hu's Theorem A; parts 1 and 2 are unconditional. The thresholds are open inside the stated ranges.
**Credit:** Hu Theorem A. Sun–Xie [SX], Jones [J], Bhargava–Burungale, Alpöge et al., Sun [S27]. Siegel, Grunewald–Segal, Hasse–Minkowski. Our 4/5/27/87-unknown records.

---

## Result 4. LT as an explicit ∀∃-Diophantine sentence, and a lower bound on such forms

**Theorem 4 (normal forms).** Let L = {k : σ(k)}. By F1, L is an initial segment of ℕ, so LT ⇔ "L is infinite". There are explicit polynomials with the following properties, and ZF proves each "for all k" equivalence:

| Domain | Form of LT | Source |
|---|---|---|
| ℕ | ∀k ∈ ℕ Solv_ℕ(P_L(k,·)), with 4 unknowns | [SX] |
| ℕ | ∀k ∈ ℕ Solv_ℕ(J_L(k,·)), with 58 unknowns and degree 4 | [J] |
| ℤ | ∀k ∈ ℕ Solv_ℤ(Q_L(k,·)), with 5 unknowns | [SX] |
| ℚ | ∀k ∈ ℕ Solv_ℚ(G_L(k,·)), with 87 unknowns, fully explicit | [T87] |
| ℚ | ∀k ∀N Solv_ℚ(q(k,N)), with 27 unknowns, two parameters, computable query map | [S27] |
| every number field K | ∀k Solv_K(D_{L,K}(k,·)), with ν_K unknowns | [BB] |

The explicit P_L is obtained by applying the effective [SX] Prop 9.3 to an MRDP representation of the Σ⁰₁ formula σ(k).

**Theorem 4′ (no low-complexity normal form; assuming Hu's Theorem A and LT).** Let 𝒞 be a class of polynomials over a ring R for which S proves that some algorithm decides Solv_R on 𝒞. Then there is no D(k,x) with D(k,·) ∈ 𝒞 for all k and S ⊢ LT ↔ ∀k Solv_R(D(k,·)).

This applies to:
- R ∈ {ℕ, ℤ, ℚ} with one unknown;
- R ∈ {ℤ, ℚ} with degree ≤ 2 in the unknowns, where the parameter k may enter with any degree.

Hence the ∀∃-Diophantine unknown count of LT over ℕ lies in {2,3,4}, over ℤ in {2,…,5}, and over ℚ in {2,…,27}. Its degree over ℤ lies in {3,4}.

**Proof.**

*Theorem 4.* The table rows follow from the cited representation theorems applied to the c.e. set L. ZF proves them, and LT ⇔ L = ℕ.

*Theorem 4′.* Suppose such a D exists, and let Alg be the decision algorithm, with S ⊢ "Alg is total and correct on 𝒞". Then S ⊢ LT ↔ π, where π := ∀k ∀t (Alg halts on D(k,·) within t steps → it answers yes). This π is Π⁰₁, which contradicts Corollary 1.1(a). The interval bounds follow from Theorem 4 and from Theorem 4′ applied to these classes. ∎

**Status:** Theorem 4 is proved (ZF-provable equivalences). Theorem 4′ is proved, assuming A and LT.
**Credit:** Hu (the statement LT and Theorem A); [SX], [J], [BB], [S27], [T87]; MRDP; Siegel and Grunewald–Segal; Hasse–Minkowski.

---

## Result 5. The smallest solutions of the Laver Diophantine families outgrow every function provably total in ZFC with all n-huge cardinals

Let D(k,x) be any representation of L over R (ℕ, ℤ, ℚ, a number field K, or a subring of K) such that S proves both directions: S ⊢ ∀k (σ(k) ↔ Solv_R(D(k,·))). Every row of Theorem 4 qualifies, because ZF proves the representation theorems. Write ‖x‖ for the naive height: the maximum absolute value of the numerators and denominators of the coordinates. Under LT define h_D(k) := min{‖x‖ : D(k,x) = 0}.

**Proposition 5.1 (mutual bounds; no use of Theorem B).** There are S-provably total, nondecreasing functions V and W such that, for every k ∈ L,

q(k) ≤ W(max(k, h_D(k)))  and  h_D(k) ≤ V(max(k, q(k))).

**Theorem 5.2 (assuming Hu's Theorem B and LT).** For every S-provably total function G, h_D(k) > G(k) for all sufficiently large k. This holds in particular for:
- the explicit 4-unknown family P_L over ℕ;
- the 5-unknown family Q_L over ℤ;
- the 87-unknown family G_L over ℚ;
- the families over every number field.

These are natural Diophantine families, not diagonal constructions. Each member is solvable (if LT holds), yet the size of the smallest solution eventually exceeds every function that ZFC plus all n-huge cardinals (equivalently, by (A), ZF + WA₀) proves total.

**Proof.**

*5.1.* From S ⊢ ∀k ∀x (D(k,x) = 0 → σ(k)), finite collection in ZF and F1, S proves

∀m ∃n ∀k ≤ m ∀x with ‖x‖ ≤ m (D(k,x) = 0 → p_n ≥ 2^k).

Taking the maximum of finitely many n's suffices because p is nondecreasing. Let W(m) be the least such n. Then W is S-provably total. It is nondecreasing, because the condition at m′ ≥ m implies the condition at m.

For k ∈ L, put m = max(k, h_D(k)) and let x be a minimal solution. Then p_{W(m)} ≥ 2^k, so q(k) ≤ W(m).

Symmetrically, S proves ∀m ∃h ∀k ≤ m ∀n ≤ m (p_n ≥ 2^k → ∃x with ‖x‖ ≤ h and D(k,x) = 0). Let V(m) be the least such h. At m = max(k, q(k)) take n = q(k). ∎

*5.2.* Let G be S-provably total and put g(k) := W(max(k, G(k))). Then g is S-provably total, being a composition of S-provably total programs. By (B) there is k₀ with g(k) < q(k) − 1 for all k ≥ k₀.

If h_D(k) ≤ G(k) for some k ≥ k₀, then by 5.1 and the monotonicity of W,

q(k) ≤ W(max(k, h_D(k))) ≤ W(max(k, G(k))) = g(k) < q(k),

which is absurd. ∎

**Remark 5.3.** By 5.1, h_D and q have the same growth up to composition with S-provably total functions, whatever the ring, the unknown count and the representation. The "Laver growth rate" is therefore an invariant of the Diophantine family rather than of the coding.

**Status:** 5.1 is proved (it needs only that S proves the representation). 5.2 is proved, assuming Hu's Theorem B and LT.
**Credit:** Hu Theorem B; Dougherty (fast growth of q, e.g. q(5) > A(9, A(8, A(8,254)))); [SX], [BB], [T87].

---

## Result 6. S + ¬LT is a natural theory that is Π⁰₂-sound but Σ⁰₂-unsound, and its ω-inconsistency is Diophantine

**Lemma 6.1 (Hu's display "neg", reproved in general form).** Let T be c.e. and interpret PA, and let φ be a sentence such that T ⊢ φ → (□_T b → b) for every Π⁰₂ sentence b. Then T + ¬φ is Π⁰₂-conservative over T.

*Proof.* Suppose T + ¬φ ⊢ b. Then T ⊢ φ ∨ b. Combined with T ⊢ φ → (□_T b → b), this gives T ⊢ □_T b → b, and Löb's theorem gives T ⊢ b. ∎

By (A) formalised in S, Lemma 6.1 applies with T = S and φ = LT. Hu proves this case in his display "neg". The argument above is a shorter route through the usual form of Löb's theorem; Hu instead verifies the derivability conditions by hand.

**Theorem 6 (assuming Hu's Theorem A, Con(S) and LT).**
1. S + ¬LT is consistent and has exactly the same Π⁰₂ theorems as S, all of which are true. In particular it is Σ⁰₁-sound, every Diophantine solvability statement it proves is true, and so is every ∀∃-Diophantine statement it proves.
2. S + ¬LT proves the false Σ⁰₂ sentence "some member of the explicit 4-unknown family P_L(k,·) has no zero in ℕ⁴". The same holds for the 5-unknown family over ℤ and the 87-unknown family over ℚ.
3. For every numeral k, S + ¬LT ⊢ Solv_ℕ(P_L(k̄,·)). So S + ¬LT is ω-inconsistent, with a natural Diophantine witness.
4. Let E_T := {k : T ⊢ σ(k)}. For every consistent T ⊇ PA this set is an initial segment of ℕ, hence decidable. Moreover E_{S+¬LT} = E_S = ℕ.

**Proof.**
1. Consistency: S ⊬ LT by Theorem 1(1) with π := (0 = 0). Hu also states this. Conservativity is Lemma 6.1. Truth: RFN_Π⁰₂(S) holds by (A) and LT.
2. ¬LT is S-provably equivalent to ∃k ¬Solv_ℕ(P_L(k,·)), because S ⊇ ZF proves the representation.
3. σ(k) is a true Σ⁰₁ sentence, so (Σ1) gives S ⊢ σ(k̄), and the representation gives Solv_ℕ(P_L(k̄,·)).
4. Initial segment: PA ⊢ σ(k+1) → σ(k) by F1. The equality E_{S+¬LT} = E_S is conservativity. E_S = ℕ by (Σ1) under LT. ∎

**Status:** proved, assuming A, Con(S) and LT. Lemma 6.1 is unconditional. The abstract phenomenon is classical: T + ¬RFN_Σ⁰₁(T) is Π⁰₂-conservative over T. The new point is a natural combinatorial and Diophantine witness for it.
**Credit:** Hu (display "neg" and Theorem A); Löb; Kreisel–Lévy; [SX].

---

## Result 7. Finitely axiomatised fragments: LT is exactly the reflection limit of the n-huge levels

Let H_n := ZFC + ∃ n-huge cardinal.

**Theorem 7 (assuming Hu's Theorem A).**
1. PA ⊢ LT ↔ ∀n RFN_Σ⁰₁(H_n) ↔ ∀n DRFN_ℕ^4(H_n). The second equivalence is ZF-provable, as in Theorem 3.
2. For each n, ZFC + ∃(n+1)-huge ⊢ RFN_Σ⁰₁(H_n). So each finitely axiomatised fragment of T_H is reflected inside T_H, and T_H ⊢ RFN_Σ⁰₁(F) for every finite F ⊆ T_H.
3. Assume Con(T_H). Then for no finite F ⊆ T_H does PA ⊢ RFN_Σ⁰₁(F) → LT. Hence LT lies strictly above the 1-consistency of every finite fragment, and equals the 1-consistency of their union.
4. Diophantine form: for each n there is an explicit 4-unknown family E_n(a,·) with RFN_Σ⁰₁(H_n) ⇔ ∀a (H_n ⊢ Solv(E_n(a,·)) → Solv(E_n(a,·))), and LT ⇔ ∀n of these statements.

**Proof.**

*1.* A T_H-proof uses finitely many axioms, and (n+1)-huge implies n-huge, so Prov_{T_H}(τ) ↔ ∃n Prov_{H_n}(τ), provably in PA. Hence RFN_Σ⁰₁(T_H) ↔ ∀n RFN_Σ⁰₁(H_n). Apply (A).

*2.* (Classical; see Kanamori, *The Higher Infinite*, §24.) Let j : V → M witness the (n+1)-hugeness of κ, with M^{j^{n+1}(κ)} ⊆ M, and put λ_i = j^i(κ).
- κ is n-huge, with targets λ₁ < … < λ_n.
- The witnessing ultrafilter on a subset of P(λ_n) belongs to V_{λ_{n+1}}.
- θ := λ_{n+1} is inaccessible.

So V_θ ⊨ H_n. Since V_θ is a transitive set model with the true ω, every arithmetic sentence H_n proves holds in V_θ, hence holds. Finite fragments of ZFC are covered by the reflection theorem.

*3.* By part 2, T_H ⊢ RFN_Σ⁰₁(F). If PA ⊢ RFN_Σ⁰₁(F) → LT, then T_H ⊢ LT, hence T_H ⊢ RFN_Σ⁰₁(T_H) by (A), hence T_H ⊢ Con(T_H). This contradicts Con(T_H).

*4.* As in Theorem 3, with H_n in place of S. ∎

**Status:** proved, assuming A. Part 2 is a classical large-cardinal fact, and I give the standard argument only in outline.
**Credit:** Hu Theorem A; Kanamori (n-huge hierarchy); [SX].

---

## Result 8. LT sits above the classical combinatorial independence ladder

**Theorem 8 (assuming Hu's Theorem A; part 3 also assumes B and LT).**
1. For every Π⁰₂ sentence φ with T_H ⊢ φ, PA ⊢ LT → φ. This includes the finite forms of:
   - Goodstein's theorem, Paris–Harrington and the Kirby–Paris hydra, which are equivalent to 1-Con(PA);
   - Friedman's finite Kruskal theorem, totality of TREE and SCG, and the finite graph-minor theorem, all provable in Π¹₁-CA₀;
   - Friedman's Boolean-relation-theory principle, equivalent to 1-Con(SMAH) over ACA′ and provable in T_H, since a single measurable cardinal gives a transitive model of SMAH⁺.
2. None of these statements implies LT over PA, provided T_H + ¬LT is consistent. That holds if Con(T_H), by Theorem 6(1).
3. Under B and LT, q eventually dominates the Goodstein function, the Paris–Harrington function, TREE, SCG, Friedman's BRT functions, and every other T_H-provably total function.

**Proof.**
1. Prov_{T_H}(⌜φ⌝) is a true Σ⁰₁ sentence, so PA proves it. RFN_Π⁰₂(T_H) then gives φ, and (A) gives RFN_Π⁰₂(T_H) from LT.
2. T_H + ¬LT is consistent and proves φ, so φ ∧ ¬LT is consistent with PA.
3. This is Corollary B applied to each program. ∎

**Status:** proved, assuming A (and B for part 3). The individual calibrations cited in part 1 are classical.
**Credit:** Hu Theorems A and B; Goodstein, Kirby–Paris, Paris–Harrington, Friedman (finite Kruskal, BRT), Robertson–Seymour and Friedman–Robertson–Seymour, Rathjen–Weiermann.

---

## Result 9. Checks of the source paper

The paper is Hu, *Classical Laver tables and the Wholeness Axiom*, English version (lt-n-huge-en.tex).

1. **There are no Lean files.** The repository contains only TeX and PDF sources. There are no `.lean` files and no Lean mention in the paper. This contradicts the announcement's description.
2. **Display "neg" (Π⁰₂-conservativity of ¬LT): correct.** I checked the logical skeleton. From S + ¬LT ⊢ b, S ⊢ LT ∨ b. From (A) inside S, S ⊢ LT → (□b → b). Hence S ⊢ □b → b, and Löb gives S ⊢ b. Lemma 6.1 above gives a two-line general form. The hand verification of the derivability conditions (the proof of □t → □□t through computation certificates) is standard.
3. **"PA + Con(S) ⊬ LT" (§"Consequences and limits"): correct.** The chain is: LT ⊢ Con(S); Con(S) is a true Π⁰₁ sentence, so it lies in Γ; then Con(S + Con(S)); then Con(PA + Con(S)) via the ω-interpretation. If PA + Con(S) ⊢ LT, then PA + Con(S) ⊢ Con(PA + Con(S)), which contradicts Gödel's second theorem. The step that places Con(S) in Γ is valid internally, because (A) is proved in PA.
4. **Proof of Theorem A, the step Con(S+Γ) ⇒ RFN_Σ⁰₁: correct.** It uses the true Π⁰₁ negation of a false proved Σ⁰₁ instance. The converse step (discharge the finitely many true premises and pad with zeros) is also correct. Lemma 1.2 above extends it from Π⁰₁ to Σ⁰₂ premises, a direction the paper does not consider.
5. **Small example: correct.** The first row of A₂ is 2,0,2,0 in the paper's convention (0 = 4), so p₂ = 2. Lemma "table" (p_{n+1} ∈ {p_n, 2p_n}) is correct and classical.
6. **Not checkable here; flagged.** The arithmetic equivalence of W⁺ = ZFC + WA₀ with T_H (no arithmetic gain from WA₀ beyond "all n-huge") is the deepest part of (A), and I did not audit it. The place to cross-check is Corazza's analysis of the strength of WA₀ (Corazza 2000; also his later "spectrum of elementary embeddings" work). If WA₀ were known to prove Con(T_H), that would refute (A). I found no statement to that effect in the cited literature, but did not verify it.
7. **Theorem B gives no effective search bound for single equations.** Its threshold k₀ depends non-effectively on the proof (Hu says "the threshold may depend on all the given data"). So it does not yield a bound "S ⊢ Solv(P) via proof d ⇒ P has a solution below q(f(d))" with f computable. Whether such an f exists is left open (Q3 below). It is not refuted.

**Status:** items 2–5 verified; item 1 factual; item 6 unverified and flagged.
**Credit:** Hu's preprint; precursor work by hzyhhzy, "Classical Laver tables and arithmetic of all finite orders" and "Zermelo set theory cannot prove unboundedness of first-row periods" (https://github.com/hzyhhzy/laver-table-results), as cited by Hu.

---

## Ranking

| Rank | Result | Status |
|---|---|---|
| 1 | Theorem 1 + Cor 1.1/1.3: no consistent Σ⁰₂ extension of S proves LT. Even all true Diophantine unsolvability facts plus the full Busy Beaver graph do not help. LT settles the whole explicit 4-unknown consistency ladder, but not conversely. | proved, assuming A (with LT for part 2) |
| 2 | Theorem 5.2 + Prop 5.1: smallest solutions of the explicit Laver families (4 unknowns over ℕ, 5 over ℤ, 87 over ℚ, every number field) outgrow every function provably total in ZFC + all n-huge. Mutual bounds h_D ≍ q. | 5.1 proved; 5.2 assumes B and LT |
| 3 | Theorem 3: Diophantine reflection ladder. 1 unknown or degree ≤ 2 gives only Con(S); 4/5/27/87/ν_K unknowns or degree 4 give exactly LT. Thresholds ν*_ℕ ∈ {2,3,4}, d* ∈ {3,4}. | proved, assuming A (parts 1–2 unconditional) |
| 4 | Theorem 2: Γ-variant classification. Σ⁰₁ gives Con(S); Π⁰₁ through Σ⁰₂ give LT; Π⁰₂ is strictly stronger; Diophantine Γ over ℕ⁴, ℤ⁵, ℚ²⁷ and every K gives LT. | proved, assuming A (part 3 needs Con(S+LT)) |
| 5 | Theorem 4/4′: explicit ∀∃-Diophantine normal forms of LT, and no S-provably decidable normal form. Unknown count of LT in {2,3,4} over ℕ, {2..5} over ℤ; degree in {3,4}. | proved (4′ assumes A and LT) |
| 6 | Theorem 6: S + ¬LT is consistent and Π⁰₂-sound but proves a false "some member of an explicit 4-unknown family is unsolvable" (natural Diophantine ω-inconsistency). | proved, assuming A, Con(S) and LT |
| 7 | Theorem 7: LT ↔ ∀n RFN_Σ⁰₁(ZFC + ∃ n-huge); strictly above every finite fragment. | proved, assuming A |
| 8 | Theorem 8: LT implies every T_H-provable Π⁰₂ combinatorial principle (Goodstein, PH, finite Kruskal/TREE, GMT, BRT) and implies none of them back; q dominates TREE etc. | proved, assuming A and B |
| 9 | Source checks: no Lean files; Löb conservativity and PA + Con(S) ⊬ LT verified; the WA₀ ≡ T_H arithmetic step flagged as unaudited. | factual / verified |

## Open questions

- Q1. Is DRFN_ℕ^2(S) (plane curves) equivalent to Con(S)? Equivalently, does ZF prove that S refutes every unsolvable two-unknown equation over ℕ whenever S is consistent? This is the exact reflection threshold ν*_ℕ.
- Q2. Is DRFN_ℤ^{deg 3}(S) equivalent to Con(S) or to LT? Is the cubic threshold d* equal to 3 or 4?
- Q3. Is there a computable f such that, under LT, every equation that S proves solvable with an S-proof of length ≤ m has a solution of height < q(f(m))? This would be an effective Diophantine version of Theorem B.
- Q4. Can the equivalences in Theorem 3(3) and Theorem 4 be made PA-provable at 4 unknowns? This needs PA ⊢ [SX], an open formalisation question (Cao–Huang strong approximation). At 9 unknowns it needs the Jones–Matiyasevich proof inside PA.
- Q5. What is the least n with a ∀∃-Diophantine form of LT over ℚ in n unknowns and a single parameter? The current value is 87; 27 is available only with the second parameter N.

