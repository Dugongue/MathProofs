# Erdős Problem 501: cardinal-invariant map — definitions, statements, proofs

## 0. Definitions

λ is Lebesgue measure, λ* Lebesgue outer measure, 𝔠 = 2^ℵ₀. A *family* is A = (A_y)_{y∈ℝ} with A_y ⊆ ℝ. A set X ⊆ ℝ is *independent* (free) for A if x ∉ A_y for all distinct x, y ∈ X.

For a class 𝒞 of subsets of ℝ write

> **P(𝒞)**: every family of bounded sets A_y ∈ 𝒞 has an infinite independent set.

Instances:
- **P** = P(λ* < 1) is the first question of Erdős Problem 501 (Erdős 1961, Problem II.9; Erdős–Hajnal 1971, Problem 38).
- **P_null** = P(null sets).
- **P_{≤μ}** = P(sets of cardinality ≤ μ), μ an infinite cardinal. P_{≤ℵ₀} is P for countable sets.

Since null sets and sets of size < non(𝒩) have outer measure 0 < 1: P ⇒ P_null, and P_{≤μ} is an instance of P_null whenever μ < non(𝒩).

Cardinal invariants of the null ideal 𝒩: add(𝒩), cov(𝒩), non(𝒩), as in Bartoszyński–Judah, *Set Theory: On the Structure of the Real Line* (1995). cov(ℳ) is the covering number of the meagre ideal; 𝔭 the pseudo-intersection number.

**Chain hypotheses.**
- **H_{<1}**: there are an ordinal θ and sets (N_α)_{α<θ} with N_α ⊆ N_β for α ≤ β, ⋃_α N_α = ℝ, and λ*(N_α) < 1 for every α.
- **H_𝒩**: the same with every N_α null.

H_𝒩 ⇒ H_{<1} trivially.

## 1. The chain theorem (generalising Hechler's CH counterexample)

**Theorem 1.** Let 𝒞 be a class of subsets of ℝ closed under subsets. Suppose ℝ = ⋃_{α<θ} N_α for an increasing chain of sets N_α ∈ 𝒞. Then there is a family of bounded sets A_y ∈ 𝒞 with no infinite independent set. In particular H_{<1} ⇒ ¬P and H_𝒩 ⇒ ¬P_null.

*Proof.* For y ∈ ℝ let ρ(y) be the least α with y ∈ N_α. Fix any well-order ≺₀ of ℝ and define the well-order ◁ by x ◁ y iff ρ(x) < ρ(y), or ρ(x) = ρ(y) and x ≺₀ y. If x ◁ y then ρ(x) ≤ ρ(y), so x ∈ N_{ρ(x)} ⊆ N_{ρ(y)}. Put

  A_y = { x : x ◁ y and |x| ≤ |y| + 1 }.

A_y ⊆ [−|y|−1, |y|+1] is bounded, and A_y ⊆ N_{ρ(y)}, so A_y ∈ 𝒞.

Let X be infinite and independent. Since ◁ well-orders X and X is infinite, its first ω elements x₀ ◁ x₁ ◁ x₂ ◁ ⋯ are distinct elements of X. For each j ≥ 1, x_{j−1} ◁ x_j and x_{j−1} ∉ A_{x_j} (independence), so |x_{j−1}| > |x_j| + 1. By induction |x₀| > |x_j| + j ≥ j for every j, which is impossible. ∎

(Hechler's CH construction, as formalised in E. Glazer's erdos501 repository, is the case N_α = {r_β : β ≤ α} for an enumeration of ℝ in type ω₁.)

**Lemma 2 (sufficient conditions for H_𝒩).**
(a) If non(𝒩) = 𝔠 then H_𝒩.
(b) If add(𝒩) = cov(𝒩) then H_𝒩.

*Proof.* (a) Enumerate ℝ = {r_ξ : ξ < 𝔠} and put N_α = {r_ξ : ξ ≤ α}. Then |N_α| < 𝔠 = non(𝒩), so N_α is null. (b) Let κ = add(𝒩) = cov(𝒩) and choose null Z_β (β < κ) covering ℝ. Put N_α = ⋃_{β≤α} Z_β for α < κ. This is a union of |α| + 1 < κ = add(𝒩) null sets, so it is null. The chain increases and its union is ℝ. ∎

**Lemma 3 (what H_𝒩 costs).** If H_𝒩 holds then cov(𝒩) ≤ non(𝒩). If H_{<1} holds via a chain of regular length θ (replace a chain by a cofinal subchain of length cf θ, which still covers ℝ), then every set of size < θ is null.

*Proof.* We may take θ regular, as indicated. Under H_𝒩, ℝ is a union of θ null sets, so cov(𝒩) ≤ θ. Let Y have |Y| < θ. Under H_{<1}, the set Y′ = ⋃_{n≥1} nY also has size < θ. By regularity, sup_{y∈Y′} ρ(y) < θ, so Y′ ⊆ N_α for some α and λ*(nY) < 1 for every n. Hence λ*(Y) < 1/n for all n, and Y is null. So non(𝒩) ≥ θ ≥ cov(𝒩) in the H_𝒩 case. ∎

**Corollary 4.** P implies all of the following:
1. non(𝒩) < 𝔠;
2. add(𝒩) < cov(𝒩), so cov(𝒩) ≥ ℵ₂;
3. cov(ℳ) < 𝔠 and 𝔭 < 𝔠, so MA(σ-centred) fails, and so does MA;
4. ¬CH.

*Proof.* Items 1 and 2 are Theorem 1 with Lemma 2. For 3, Rothberger's inequality cov(ℳ) ≤ non(𝒩) (Bartoszyński–Judah 2.4) gives cov(ℳ) < 𝔠, and 𝔭 ≤ add(ℳ) ≤ cov(ℳ). MA(σ-centred) is equivalent to 𝔭 = 𝔠 (Bell). Item 4 follows from 1, since CH gives non(𝒩) = ℵ₁ = 𝔠. ∎

**Corollary 5 (models of ¬P).** ¬P, and even ¬P_null, holds in:
- every model of MA (cov(ℳ) = 𝔠 ≤ non(𝒩)), for any value of 𝔠;
- the Cohen model, adding ℵ₂ or more Cohen reals to any model (cov(ℳ) = 𝔠);
- the Hechler (dominating-real) model (cov(ℳ) = 𝔠);
- the Sacks, Laver and Mathias models. These iterations have the Laver property, add no random reals, and so have cov(𝒩) = ℵ₁ = add(𝒩).

**Corollary 6.** P is independent of ZFC + 𝔠 = ℵ₂, and of ZFC + ¬CH.

*Proof.* The ℵ₂-random-real extension of a CH model has 𝔠 = ℵ₂ and satisfies P (Glazer–Sol, Theorem 1.1, a named input). The ℵ₂-Cohen extension of a CH model has 𝔠 = ℵ₂ and satisfies ¬P (Corollary 5). ∎

In the random model add(𝒩) = non(𝒩) = ℵ₁ < cov(𝒩) = 𝔠 = ℵ₂, consistent with Corollary 4.

## 2. The cardinality version: P for countable sets is exactly ¬CH

**Theorem 7.** For every infinite cardinal μ, P_{≤μ} ⟺ μ⁺ < 𝔠. In particular **P for countable sets ⟺ ¬CH**. Moreover, when μ⁺ < 𝔠, the independent set can have size μ⁺⁺, and boundedness is not needed.

*Proof.* (⇐ fails when μ⁺ ≥ 𝔠.) If μ ≥ 𝔠, take N_α = ℝ in Theorem 1, so the family consists of all bounded sets and has no infinite independent set. If μ⁺ = 𝔠, take N_α = {r_ξ : ξ ≤ α} (α < 𝔠) for an enumeration of ℝ in type 𝔠. Then |N_α| ≤ μ, and Theorem 1 with 𝒞 = sets of size ≤ μ gives a counterexample.

(⇒ holds when μ⁺ < 𝔠.) Let κ = μ⁺⁺ ≤ 𝔠, a regular cardinal. Fix S ⊆ ℝ with |S| = κ and identify S with κ. For a family A with |A_y| ≤ μ define f(β) = (A_β ∩ S) ∖ {β} for β < κ. A set T ⊆ κ is independent for A iff it is *free* for f, meaning α ∉ f(β) for all distinct α, β ∈ T. We find a free set of size κ.

1. C = {α < κ : f(β) ⊆ α for every β < α} is club in κ. Closure is immediate. For unboundedness, given α₀ let α_{n+1} = sup ⋃_{β<α_n} (f(β) ∪ {α_n}) + 1. This is < κ because the union has size ≤ |α_n| · μ < κ and κ is regular. Then sup_n α_n ∈ C.
2. E = {α < κ : cf α = μ⁺} is stationary in κ = μ⁺⁺ (a standard fact).
3. For α ∈ C ∩ E, |f(α) ∩ α| ≤ μ < cf α, so g(α) := sup(f(α) ∩ α) + 1 < α. Since g is regressive on the stationary set C ∩ E, Fodor's lemma gives a stationary T ⊆ C ∩ E and γ with g ≡ γ on T.
4. T is free. Let α < β both lie in T. First, β ∉ f(α), because β ∈ C and α < β give f(α) ⊆ β. Second, α ∉ f(β): otherwise α ∈ f(β) ∩ β, so α < g(β) = γ = g(α) < α, a contradiction.

|T| = κ = μ⁺⁺. Boundedness of A_y was never used. ∎

(For μ⁺ < 𝔠, Hajnal's free set theorem, Fund. Math. 50 (1961/62), gives a free set of size 𝔠. The argument above is the classical Fodor-lemma proof, written out to keep the proof self-contained.)

**Corollary 8 (shape of counterexamples).** Assume ¬CH. In any family A witnessing ¬P (or any family with no infinite independent set at all), |{y : A_y is countable}| ≤ ℵ₁. More generally, |{y : |A_y| ≤ μ}| ≤ μ⁺ whenever μ⁺ < 𝔠.

*Proof.* If S = {y : |A_y| ≤ μ} had size ≥ μ⁺⁺, the proof of Theorem 7 applied inside S would give an independent set of size μ⁺⁺. ∎

So Erdős's measure hypothesis only does work beyond the countable level: under ¬CH every counterexample must assign uncountable sets to all but ℵ₁ many points. Under CH the countable sets already suffice (Hechler).

## 3. Logical status: no arithmetical or projective content

**Theorem 9.** If ZFC is consistent, there is no Σ¹₂ or Π¹₂ sentence σ (in particular, no arithmetical sentence) with ZFC ⊢ P ↔ σ. Hence no Turing machine M has ZFC ⊢ (P ↔ M halts), and no Diophantine equation E has ZFC ⊢ (P ↔ E is solvable) over ℕ, ℤ or ℚ.

*Proof.* Suppose ZFC ⊢ P ↔ σ with σ Σ¹₂ (the Π¹₂ case follows by negating). Work in ZFC + V = L, which proves CH and so ¬P (Hechler; Theorem 1), and hence proves ¬σ. ZFC + CH proves that the measure algebra adding ℵ₂ random reals forces P (Glazer–Sol, Theorem 1.1, used here as a named input). So ZFC + V = L proves "1 ⊩ σ". By Shoenfield absoluteness, ZFC proves that a Σ¹₂ sentence forced by 1 is true in the ground model. So ZFC + V = L ⊢ σ ∧ ¬σ, contradicting Con(ZFC + V = L), which follows from Con(ZFC). Turing-machine halting and Diophantine solvability are Σ⁰₁, hence Σ¹₂. ∎

**Theorem 10 (large cardinals do not decide P).** Let Φ be "there is a proper class of measurable (or Woodin, or supercompact) cardinals". If ZFC + Φ is consistent, so are ZFC + Φ + P and ZFC + Φ + ¬P.

*Proof.* Collapsing 𝔠 to ℵ₁ forces CH and hence ¬P. Adding ℵ₂ random reals to that model forces P (Glazer–Sol). Both forcings have size < some fixed cardinal, and by Lévy–Solovay all large cardinals above that size of these kinds survive small forcing. A proper class therefore survives. ∎

(P is Π²₁: "for every set A ⊆ ℝ × ℝ coding a family with λ*(A_y) < 1, there is a countable independent set". So ¬P is Σ²₁ and is implied by CH, in line with Woodin's Σ²₁ absoluteness for CH.)

**Remark 11 (equiconsistency, Busy Beaver row).** The forcing arguments above are finitary relative-consistency proofs, so PRA proves Con(ZF) → Con(ZFC + P) and Con(ZF) → Con(ZFC + ¬P), together with the trivial converses. Hence any Turing machine that halts iff ZF is inconsistent, provably in PRA, also halts iff ZFC + P is inconsistent, and likewise for ZFC + ¬P. The ZF row of the bbchallenge "Results by Theory" table (159 states in E. Glazer's busy-beaver repository, a named input) therefore also serves ZFC + P and ZFC + ¬P. By Theorem 9, P itself admits no Busy Beaver or Diophantine row.

## 4. Open questions

1. Does ¬H_{<1} imply P? Does ¬H_𝒩? Equivalently, is the chain counterexample the only obstruction?
2. Does P imply cov(𝒩) > non(𝒩)? Lemma 3 gives H_𝒩 ⇒ cov(𝒩) ≤ non(𝒩), but the converse is unknown.
3. Is H_{<1} equivalent to H_𝒩?
4. Is P_null equivalent to P?
5. Can P hold together with add(𝒩) = ℵ₁ < non(𝒩) < 𝔠, or with 𝔠 ≥ ℵ₃ (for example after adding ℵ₃ random reals to a CH model)?

## References

- P. Erdős, A. Hajnal, Some remarks on set theory VIII, Michigan Math. J. 7 (1960).
- S. H. Hechler, On two problems in combinatorial set theory, Bull. Acad. Polon. Sci. 20 (1972), 429–431.
- L. Newelski, J. Pawlikowski, W. Seredyński, Proc. AMS 100 (1987), 335–339.
- E. Glazer and Sol (GPT-5.6), *Erdős Problem 501 after adding ω₂ random reals* (2026), in github.com/elliotglazer/erdos501 (docs/paper, rev10). Lean formalisation in the same repository.
- S. Lee, Relative independence of Erdős problem 501 (2026), from a real-valued measurable cardinal.
- A. Hajnal, Proof of a conjecture of S. Ruziewicz, Fund. Math. 50 (1961/62), 123–128.
- T. Bartoszyński, H. Judah, *Set Theory: On the Structure of the Real Line*, A K Peters 1995.
- A. Lévy, R. M. Solovay, Measurable cardinals and the continuum hypothesis, Israel J. Math. 5 (1967).
- J. R. Shoenfield, The problem of predicativity (1961), Σ¹₂ absoluteness.
