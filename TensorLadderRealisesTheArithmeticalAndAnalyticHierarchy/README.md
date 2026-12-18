# The Tensor Ladder: Rank Questions Realise the Arithmetical and Analytical Hierarchy Level by Level, and Why the Ladder Belongs to the Field

Status: Informal, for review.

## Summary

We test the hierarchy half of the definability conjecture ("higher tensor-native questions climb the arithmetical and analytic hierarchy one level at a time"). **Verdict: PROVED in a precise form, with a clearly identified limit.** (A) For every field K and every n ≥ 1, the *tensor-prenex sentences* of level n over K, i.e. n − 1 alternating parameter quantifiers in front of one rank condition "rank_K T(c) ≤ r" or "rank_K T(c) > r", are inter-translatable, by computable maps independent of K, with the prenex Σ_n-sentences of the field K. Over ℚ and every number field they are therefore Σ⁰_n-complete for every n, and the same holds with the parameters ranging over ℕ. (B) A Rice-type transfer: for every property 𝒫 of c.e. sets, "the rational rank chart of T has 𝒫" is many-one equivalent to the index set of 𝒫. This gives natural, tensor-phrased complete problems at every level: empty chart (Π⁰₁), finite chart = liminf of the rank sequence above r (Σ⁰₂), infinite or total chart, and "the ℚ-rank equals the ℝ-rank throughout the family" (Π⁰₂), cofinite chart = limsup at most r, convergence of the rank sequence, decidable chart (Σ⁰₃), Turing-complete chart (Σ⁰₄), and low_n / high_n charts (Σ⁰_{n+3} / Σ⁰_{n+4}) for all n. (C) The analytic level: "there is an infinite chain c₀, c₁, … with rank_ℚ T(c_i, c_{i+1}) ≤ r for all i" is Σ¹₁-complete already for one fixed single-occurrence family; "the low-rank step relation is well-founded" is Π¹₁-complete; some solvable instances have no hyperarithmetical chain. (D) The limit. The ladder is a transfer theorem: its only tensor input is that 3-tensor rank charts are exactly the ℤ-Diophantine sets (one ∃-block). Whether the ladder climbs is a property of the field (it collapses over ℝ, ℂ, ℚ_p, 𝔽_q), and the same ladder exists for any Σ⁰₁-universal parameter compiler. The tensor-intrinsic asymptotic invariant does not see the arithmetic of ℚ at all: asymptotic rank over ℚ equals asymptotic rank over ℂ. So the "universal equivalence" that holds is *definability*: tensor questions = first-order questions over K, block for block. Tensors do not add or locate levels.

## Results

| # | Result | Status |
|---|--------|--------|
| 0.1 | Gadget: for every ℤ-Diophantine A a single-occurrence family T with rank_K T(θ) = r iff θ ∈ A(K), else r + 1, for every field K | PROVED MODULO RankChartsAreDiophantineChartsAndTheArrayRankOfPhaseDiagrams Thm 1.3 (itself modulo D. Ganz, Hexagon 2612.03193). Field-by-field form: Shitov, arXiv 1611.01559 (recall) |
| A | Tensor-prenex sentences of level n over K ≡ prenex Σ_n-sentences of K, by K-independent computable maps, every field K, every n | PROVED MODULO 0.1 |
| A.1 | Over ℚ and every number field: level n tensor-prenex truth is Σ⁰_n-complete (Π⁰_n dually), every n | PROVED MODULO 0.1 and PrenexFragmentsOfEveryNumberFieldRealiseTheArithmeticalHierarchy (Bhargava–Burungale; Koenigsmann) |
| A.2 | Same with parameters quantified over ℕ instead of ℚ | PROVED (same inputs) |
| A.3 | Over ℝ, ℂ, real closed, algebraically closed, ℚ_p, 𝔽_q: every level decidable (ladder collapses) | PROVED (Tarski, Ax–Kochen–Ershov, finiteness) |
| B | Rice transfer: chart property 𝒫 ≡_m index set of 𝒫, hardness on one universal family | PROVED MODULO 0.1, Bhargava–Burungale, MRDP |
| B.1 | Complete problems: empty chart Π⁰₁; finite chart (liminf rank > r) Σ⁰₂; infinite / total chart Π⁰₂; cofinite (limsup ≤ r), decidable chart Σ⁰₃; Turing-complete chart Σ⁰₄ | PROVED (B + classical index-set theorems) |
| B.2 | low_n chart Σ⁰_{n+3}-complete, high_n chart Σ⁰_{n+4}-complete, every n | PROVED MODULO the classical index-set theorem for low_n/high_n (recall: Soare 1987, Ch. XII) |
| B.3 | Convergence of the rank sequence c ↦ rank_ℚ T(c) is Σ⁰₃-complete | PROVED |
| B.4 | "rank_ℚ T(c) = rank_ℝ T(c) for all c ∈ ℕ" is Π⁰₂-complete (single c: Σ⁰₁-complete, already known) | PROVED; single-c case ALREADY KNOWN (TensorHasseDefectAndAsymptoticInvariants) |
| B.5 | Uniform families: "rank_ℚ T_n ≤ f(n) for all n" Π⁰₂-complete | PROVED |
| C | Low-rank chain problem Σ¹₁-complete for one fixed family; well-foundedness Π¹₁-complete | PROVED MODULO 0.1, Bhargava–Burungale; chain normal form classical (Kleene) |
| C.1 | Solvable instances with no hyperarithmetical chain; Gandy basis for chains | PROVED (transfer of Kleene, Gandy) |
| D.1 | Asymptotic rank over ℚ = asymptotic rank over ℂ for every rational tensor | PROVED; ALREADY KNOWN in substance (Schönhage: ω depends only on the characteristic; asymptotic local–global in TensorHasseDefectAndAsymptoticInvariants) |
| D.2 | Placement: R̃(T) < q is Σ⁰₁, R̃(T) ≤ q is Π⁰₂; algebraic border rank over ℚ ≤ r is Σ⁰₁. Hardness and decidability | placement PROVED; hardness OPEN |
| D.3 | Vacuity: A–C hold verbatim for any problem class with a Σ⁰₁-universal parameter compiler | PROVED |

---

## 0. Setting and the gadget

A **ℤ-family** is a tensor T(θ) of fixed format a × b × c whose entries are integer polynomials in parameters θ = (θ₁, …, θ_p). Its **rank chart** over a field (or ring) K at threshold r is R_K(T, r) = {θ ∈ K^p : rank_K T(θ) ≤ r}. A set A ⊆ K^p is **ℤ-Diophantine** if A = {θ : ∃y ∈ K^q, F(θ, y) = 0} for a system F with integer coefficients; we write A(K) when the same system is read over K.

**Theorem 0.1 (gadget).** From a ℤ-system F(θ, y) one computes a ℤ-family T (entries 0, 1 or a single parameter, each parameter once) and r such that for **every** field K and every θ ∈ K^p: rank_K T(θ) = r if θ ∈ A(K), and rank_K T(θ) = r + 1 otherwise. Conversely every rank chart of a ℤ-family is ℤ-Diophantine, uniformly in K.

*Source.* RankChartsAreDiophantineChartsAndTheArrayRankOfPhaseDiagrams, Theorem 1.3, which adds parameter "pins" to the construction of D. Ganz, Hexagon 2612.03193 ("Four entries per slice"). The converse is immediate: rank ≤ r iff ∃ u_i, v_i, w_i with Σ_{i≤r} u_i ⊗ v_i ⊗ w_i = T(θ). Independently of Ganz, Shitov (arXiv 1611.01559) proves that for each field the rank of a tensor encodes solvability of a polynomial system with the coefficients entering as entries (recall); we use only the uniform, two-valued form above, and every result below is PROVED MODULO 0.1.

**Lemma 0.2 (quantifier-free → Diophantine, uniformly).** Over every field, every existential formula φ(θ) in the language of rings (constants 0, 1) defines a ℤ-Diophantine set, by a system computed from φ alone. *Proof.* Put φ in disjunctive normal form under the ∃. Replace s ≠ t by ∃z (s − t)z = 1. A conjunction is a concatenated system; a disjunction of two systems F = 0, G = 0 (fresh witnesses) is the system of all products F_i G_j = 0. In a field a product vanishes iff a factor does. ∎

So 0.1 + 0.2: every existential formula over K is, uniformly in K, a single rank condition "rank_K T(θ) ≤ r", and its negation is "rank_K T(θ) > r" (the rank is then exactly r + 1).

## A. The tensor-prenex ladder equals the field's prenex ladder

**Definition.** A *tensor-prenex Σ_n-sentence* over K is

  ∃c₁ ∀c₂ ∃c₃ … Q_{n−1} c_{n−1} · M,

with c_j blocks of parameters ranging over K, T a ℤ-family in (c₁, …, c_{n−1}), and the matrix M equal to [rank_K T(c) ≤ r] when n is odd and [rank_K T(c) > r] when n is even. (So the last parameter quantifier and the hidden quantifier of M always alternate: for n odd Q_{n−1} = ∀ and "≤ r" opens an ∃-block; for n even Q_{n−1} = ∃ and "> r" opens a ∀-block.) n = 1 is a bare "rank_K T ≤ r" for a constant tensor. Tensor-prenex Π_n-sentences are the negations.

**Theorem A.** There are computable maps τ (prenex Σ_n-sentences of rings → tensor-prenex Σ_n-sentences) and σ (back), not depending on K, such that for every field K, φ is true in K iff τ(φ) is, and ψ is true iff σ(ψ) is. The same for Π_n.

*Proof.* σ: replace "rank T(c) ≤ r" by ∃(u, v, w) [Σ_{i≤r} u_i⊗v_i⊗w_i = T(c)] and "rank > r" by its negation ∀(u, v, w)[the equations fail]. The added block has the quantifier opposite to Q_{n−1}, so the result is prenex with n blocks, starting with ∃.

τ: let φ = ∃x₁ ∀x₂ … Q_n x_n ψ(x) with ψ quantifier-free. If Q_n = ∃ (n odd), the formula ∃x_n ψ(x₁, …, x_n) is existential in the free variables (x₁, …, x_{n−1}); by Lemma 0.2 and Theorem 0.1 there are T, r with, for every K, K ⊨ ∃x_n ψ(c, x_n) ⟺ rank_K T(c) ≤ r. Substitute. If Q_n = ∀ (n even), ∀x_n ψ ⟺ ¬∃x_n ¬ψ, and ¬ψ is again quantifier-free, so this is ⟺ rank_K T′(c) > r′. Both T and r depend only on ψ. ∎

**Corollary A.1 (ℚ and number fields).** For K = ℚ or any number field, the true tensor-prenex Σ_n-sentences over K form a Σ⁰_n-complete set and the Π_n ones a Π⁰_n-complete set, for every n ≥ 1, already with every entry in {0, 1, one parameter}.
*Proof.* Theorem A and PrenexFragmentsOfEveryNumberFieldRealiseTheArithmeticalHierarchy, Thm 2.1 (Σ_n(K) is Σ⁰_n-complete, parameter-free), which rests on ℤ being Diophantine in K (Bhargava–Burungale 2611.16130 for ℚ; Koymans–Pagano, Alpöge et al. for number fields) and on K ∖ ℕ being Diophantine (Koenigsmann for ℚ). Upper bound: σ followed by the standard placement of Σ_n(K). ∎

**Corollary A.2 (ℕ-valued parameters).** Over ℚ, the same holds when each c_j ranges over ℕ^{p_j}.
*Proof.* Both ℕ and ℚ ∖ ℕ are Diophantine in ℚ (op. cit., Lemma 3.2). Relativise each quantifier: ∃c ∈ ℕ Ψ ⟺ ∃c ∈ ℚ (c ∈ ℕ ∧ Ψ) and ∀c ∈ ℕ Ψ ⟺ ∀c ∈ ℚ (c ∉ ℕ ∨ Ψ). Since c is free in the matrix, the conjuncts and disjuncts move inside to the matrix. If the matrix is existential (rank ≤ r), "c ∈ ℕ" and "c ∉ ℕ" are existential, and the new matrix is existential, hence one rank condition by 0.1 + 0.2. If the matrix is universal (rank > r), "c ∈ ℕ" ⟺ ¬(c ∈ ℚ∖ℕ) and "c ∉ ℕ" are universal, and the new matrix is the negation of an existential formula, hence "rank > r" of one family. The block pattern is unchanged. Conversely an ℕ-quantified sentence is arithmetical with the same pattern, giving the upper bound. ∎

**Corollary A.3 (collapse).** Over real closed, algebraically closed, p-adically closed fields and finite fields, every tensor-prenex level is decidable, by Theorem A and decidability of the theories (Tarski; Tarski/Chevalley; Ax–Kochen and Ershov; finite search). Over ℤ and every O_K the ladder climbs as over ℚ, by the ring form of 0.1 (op. cit., Thm 1.5, modulo Ganz's retraction theorem) and the classical Σ_n-completeness of Th(ℤ)-fragments.

So "the ladder climbs" is a statement about K.

## B. Rank-chart index sets: a Rice transfer

Fix one parameter. For a ℤ-family T(x) and r let Ch(T, r) = {x ∈ ℕ : rank_ℚ T(x) ≤ r}.

**Theorem B.** For every class 𝒫 of c.e. subsets of ℕ, {(T, r) : Ch(T, r) ∈ 𝒫} ≡_m I_𝒫 = {e : W_e ∈ 𝒫}. Hardness holds already on the single family x ↦ T_U(e, x).
*Proof.* (≤) From (T, r) compute an index of the c.e. set Ch(T, r): enumerate x ∈ ℕ and rational decompositions of length r. (≥) RankChartsAreDiophantineCharts…, Thm 2.1: one fixed-format T_U(e, x) and r_U with rank_ℚ T_U(e, x) = r_U if x ∈ W_e and r_U + 1 otherwise (MRDP, Lagrange, Bhargava–Burungale, then 0.1). The map e ↦ (T_U(e, ·), r_U) is computable and Ch = W_e. ∎

Classical index sets (Rogers; Soare 1987, Ch. IV and XII) now give:

**Corollary B.1.** The following are complete for the stated class:
- Ch(T, r) = ∅ ("the family never reaches rank r over ℚ"): Π⁰₁.
- Ch finite, equivalently liminf_{x→∞} rank_ℚ T(x) > r: Σ⁰₂ (Fin).
- Ch infinite (liminf ≤ r): Π⁰₂ (Inf). Ch = ℕ: Π⁰₂ (Tot).
- Ch cofinite, equivalently limsup_x rank_ℚ T(x) ≤ r: Σ⁰₃ (Cof). Ch decidable: Σ⁰₃ (Rec).
- Ch ≡_T ∅′: Σ⁰₄ (Comp).
(liminf and limsup exist because the values lie in a finite set; liminf ≤ r iff infinitely many x have rank ≤ r; limsup ≤ r iff all but finitely many do.)

**Corollary B.2 (uniform in n).** "Ch(T, r) is low_n" is Σ⁰_{n+3}-complete and "Ch(T, r) is high_n" is Σ⁰_{n+4}-complete, for every n ≥ 0 (low₀ = computable, high₀ = complete). *Status:* PROVED MODULO the classical theorem that {e : W_e ∈ L_n} and {e : W_e ∈ H_n} have these exact complexities (recall, Soare 1987, Ch. XII; we did not re-open the reference). This is a second ladder, of *natural* questions about one rank chart, climbing every level from 3 on.

**Proposition B.3 (convergence of the rank sequence).** {(T, r) : lim_{x→∞} rank_ℚ T(x) exists} is Σ⁰₃-complete.
*Proof.* Upper: ∃N ∃v ∀x > N (rank_ℚ T(x) = v); "rank = v" is Σ⁰₁ ∧ Π⁰₁, so the whole is Σ⁰₃. Hardness from Cof: given e, compute e′ with W_{e′} = {2x} ∪ {2x + 1 : x ∈ W_e}. The rank sequence of T_U(e′, ·) takes values r_U (all even x and odd x from W_e) and r_U + 1. It has infinitely many values r_U, so it converges iff it is eventually r_U iff W_e is cofinite. ∎

**Proposition B.4 (field-dependence throughout a family).** {T : rank_ℚ T(x) = rank_ℝ T(x) for all x ∈ ℕ} is Π⁰₂-complete.
*Proof.* Upper: rank_ℝ T(x) is computable (Tarski), and rank_ℚ ≥ rank_ℝ, so equality at x is "∃ rational decomposition of length rank_ℝ T(x)", Σ⁰₁; the ∀x makes it Π⁰₂. Hardness from Tot: let F_e(x, y) = 0 be the ℤ-system (a single equation, sum of squares) with x ∈ W_e ⟺ ∃y ∈ ℚ^q F_e(x, y) = 0 for x ∈ ℕ (the system behind T_U). Apply 0.1 to G_e(x, y, z) = F_e(x, y)·(z² − 2) = 0. Over ℝ, z = √2 solves it for every x, so rank_ℝ T(x) = r. Over ℚ, z² ≠ 2, so the rank is r iff x ∈ W_e. Hence equality for all x ⟺ W_e = ℕ. ∎
For one x this is the Σ⁰₁-complete Hasse defect of TensorHasseDefectAndAsymptoticInvariants (ALREADY KNOWN); the z² − 2 factor is the one-line version of that construction for ℝ.

**Proposition B.5 (uniform families).** For a polynomial-time uniform sequence of rational tensors T_n and computable f, "rank_ℚ T_n ≤ f(n) for all n" is Π⁰₂, and Π⁰₂-complete already for T_n = T_U(e, n), f ≡ r_U (Tot). ∎

## C. The analytic level: low-rank chains

**Definition.** For a ℤ-family T(x, y) with x, y ∈ K^p and r, the *low-rank chain problem* asks whether there are c₀, c₁, c₂, … ∈ K^p with rank_K T(c_i, c_{i+1}) ≤ r for all i. Think of an infinite one-dimensional array of local tensors sharing bond parameters.

**Theorem C.** Over ℚ the low-rank chain problem is Σ¹₁, and there are one fixed single-occurrence family T_*(k, a, x, y) (entries 0, 1, k, a, x, y) and r_* such that for a fixed k₀ the set {a ∈ ℕ : T_*(k₀, a, ·, ·) has a low-rank chain} is Σ¹₁-complete. Its complement ("the low-rank step relation is well-founded") is Π¹₁-complete.

*Proof.* Upper bound: a sequence of rationals is coded by f ∈ ℕ^ℕ, and ∀i ∃(decomposition) is arithmetical in f.

Chain normal form (Kleene; repackaged in UniversalSigmaOneOneDiophantineEquations, Thm 1.1): every Σ¹₁ set is {a : R_{k,a} has an infinite chain} for some k, with R_{k,a} = {(x, y) ∈ ℕ² : π₃(a, x, y) ∈ W_k}. Proof sketch: a Σ¹₁ set is {a : the computable tree Tr_a has an infinite branch}; let x R y iff x codes a node of Tr_a and y codes a one-step extension in Tr_a. A chain from any node gives an infinite branch (prepend the node's initial segments, which lie in the tree), and a branch gives a chain. This relation is decidable uniformly in a, hence of the stated form.

The set A = {(k, a, x, y) ∈ ℕ⁴ : π₃(a, x, y) ∈ W_k} is c.e., hence ℤ-Diophantine over ℤ (MRDP); replacing each variable by a sum of four squares of integers and defining ℤ inside ℚ (Bhargava–Burungale) makes A, as a subset of ℚ⁴, ℤ-Diophantine over ℚ. Theorem 0.1 gives T_*, r_* with rank_ℚ T_*(k, a, x, y) ≤ r_* iff (k, a, x, y) ∈ A. A low-rank chain of rationals therefore lies in ℕ and is an R_{k,a}-chain, and conversely. Take k₀ with {a : R_{k₀,a} has a chain} Σ¹₁-complete. ∎

**Corollary C.1.** Chains and sequences of decompositions are computably interconvertible: drop the decompositions, or, given a chain, search each step for a decomposition (one exists). Hence, by Kleene's theorem (a computable tree with branches but no hyperarithmetical branch), there are instances with low-rank chains none of which is hyperarithmetical, and by Gandy's basis theorem every solvable instance has a chain of hyperdegree below 𝒪. ∎

Over ℝ or ℂ we do not know the level of the chain problem (OPEN); the proof above uses that ℕ is definable.

## D. What does not climb, and the vacuity

**Proposition D.1.** For every rational tensor T, the asymptotic rank R̃_K(T) = lim_n R_K(T^{⊗n})^{1/n} is the same for K = ℚ, every number field, ℚ̄ and ℂ.
*Proof.* Rank is submultiplicative under ⊗, so by Fekete R̃_K = inf_n R_K(T^{⊗n})^{1/n}. (i) L/ℚ of degree d with basis ω_α. If T = Σ_{i≤s} u_i ⊗ v_i ⊗ w_i over L, apply Tr_{L/ℚ} entrywise: d·T = Σ_i Tr(u_i ⊗ v_i ⊗ w_i). Writing u_i = Σ_α ω_α u_{iα} with u_{iα} rational, and likewise v, w, one gets Tr(u_i⊗v_i⊗w_i) = (U_i ⊗ V_i ⊗ W_i)(t), where t_{αβγ} = Tr(ω_α ω_β ω_γ) and U_i e_α = u_{iα}. So R_ℚ(T) ≤ c_L R_L(T) with c_L = R_ℚ(t). Applied to T^{⊗n}, R̃_ℚ ≤ R̃_L ≤ R̃_ℚ. (ii) An optimal ℚ̄-decomposition of T^{⊗n} lives over a finite L_n, so R̃_ℚ(T) = R̃_{L_n}(T) ≤ R_{ℚ̄}(T^{⊗n})^{1/n}; take inf over n. (iii) Rank over ℂ of a ℚ̄-tensor is attained over ℚ̄: the decompositions of length s form a variety over ℚ̄, which has a ℚ̄-point if it has a ℂ-point. ∎
*Status:* ALREADY KNOWN in substance (Schönhage's theorem that ω depends only on the characteristic uses the same trace argument; TensorHasseDefectAndAsymptoticInvariants records the asymptotic local–global principle). Consequence for the ladder: no question about asymptotic rank of rational tensors can carry H10(ℚ) or any arithmetic of ℚ. Placement: R̃(T) < q iff ∃n R_ℂ(T^{⊗n}) < q^n (Σ⁰₁, each test decidable); R̃(T) ≤ q is Π⁰₂. Whether either is decidable is OPEN (it contains the computability of ω).

**Border rank over ℚ** (algebraic definition, ε-degenerations over ℚ[ε]) "≤ r" is Σ⁰₁: ∃h and polynomial vectors with Σ u_i(ε)⊗v_i(ε)⊗w_i(ε) = ε^h T + O(ε^{h+1}). Decidability is OPEN (as recorded in TensorHasseDefectAndAsymptoticInvariants).

**Proposition D.3 (vacuity).** Let 𝒬 be any problem class with a computable, parameter-preserving map turning every ℤ-Diophantine system into an instance family with the same solvability set over K, uniformly in K (rank-3 matrix completion, incidence realisability with point-degree 3, H10 itself). Then Theorems A, B, C hold with 𝒬 in place of tensor rank, with the same proofs. ∎

So the hierarchy theorem says: tensors are a complete language for existential definability over K, and logic does the rest. Tensors neither add levels nor locate boundaries between them.

## What is false or already known

- **Already known.** Σ⁰₁-completeness of fixed-format rank over ℚ (FixedFormatRationalTensorRankIsUndecidable; structural idea Shitov 1611.01559; ∃K-completeness of rank for each field: Schaefer–Štefankovič, arXiv 1612.04338). Σ⁰₁-completeness of the single-tensor Hasse defect (TensorHasseDefectAndAsymptoticInvariants). Field invariance of asymptotic rank (Schönhage, in substance). The level-by-level completeness of prenex fragments of number fields (PrenexFragmentsOfEveryNumberFieldRealiseTheArithmeticalHierarchy). Index-set complexities of Fin, Inf, Tot, Cof, Rec, Comp, low_n, high_n (classical). The chain normal form and Σ¹₁-completeness of ill-founded trees (Kleene). Fixed-object index-set complexities for other universal problems (the fixed-object universality package for decision problems in this repository).
- **New here (no literature found placing tensor rank questions above Σ⁰₁; searches December 2026):** the tensor-prenex ladder with field-independent translations (A), its ℕ-parameter form, the rank-chart Rice transfer and its natural complete problems (B, B.3–B.5), the Σ¹₁/Π¹₁ low-rank chain problem (C). All are short once Theorem 0.1 is available.
- **False as a strong reading of the conjecture.** "Tensor-native questions climb the hierarchy" is false for tensor-intrinsic asymptotic questions over ℚ (D.1: they are field-blind) and false over ℝ, ℂ, ℚ_p, 𝔽_q (A.3). The climbing comes from parameter quantifiers and from the field.

## Open questions

1. Parameter-free, intrinsic questions: is "rank_ℚ(T^{⊗n}) ≤ f(n) for all n" or "T is a restriction of S^{⊗n} over ℚ for some n" Σ⁰₁/Π⁰₂-hard for single explicit tensors? Is fixed-format border rank over ℚ decidable?
2. Which functions ℕ → ℕ are rank functions x ↦ rank_ℚ T(x)? Each sublevel set is c.e.; the converse needs control of the rank of direct sums of gadgets, which fails in general (Shitov's counterexample to Strassen's additivity conjecture).
3. Levels over 𝔽_q(t) and ℂ(t): H10(𝔽_q(t)) is undecidable (Pheidas, Videla), so level 1 is Σ⁰₁-complete; are higher tensor-prenex levels over 𝔽_q(t) Σ⁰_n-complete? Over ℂ(t), even level 1 is open.
4. The level of the low-rank chain problem over ℝ and ℂ.
5. A tensor-native Σ¹₂ question (quantifying over sets of chains) that is not a rephrasing of a second-order formula.

## Credits

Y. Shitov (arXiv 1611.01559); M. Schaefer and D. Štefankovič (arXiv 1612.04338); D. Ganz, Hexagon 2612.03193 (gadget behind 0.1); M. Bhargava and A. Burungale (arXiv 2611.16130); J. Koenigsmann (definition of ℤ in ℚ by a universal formula); P. Koymans and C. Pagano; L. Alpöge et al.; Y. Matiyasevich, M. Davis, H. Putnam, J. Robinson; S. C. Kleene; R. O. Gandy; H. Rogers; R. I. Soare; A. Tarski; J. Ax, S. Kochen, Yu. Ershov; A. Schönhage; V. Strassen; T. Pheidas; C. Videla. Related packages: RankChartsAreDiophantineChartsAndTheArrayRankOfPhaseDiagrams, FixedFormatRationalTensorRankIsUndecidable, TensorHasseDefectAndAsymptoticInvariants, PrenexFragmentsOfEveryNumberFieldRealiseTheArithmeticalHierarchy, UniversalSigmaOneOneDiophantineEquations, MazurFinitenessIsSigmaThreeComplete.
