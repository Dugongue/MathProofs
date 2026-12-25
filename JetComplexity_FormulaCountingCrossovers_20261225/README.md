# Formula-Counting Crossovers: Many Quantifier Blocks and Gate-Treewidth Closure

**Status:** informal, for review. Every result here is **conditional on** the deterministic counting theorems of the AI-generated manuscript *Deterministic #SAT for Boolean Formulas of Superpolynomial Size and Near-Linear-Width Branching Programs* (JetBrains Research, Algorithms and Complexity Theory Lab, December 2026; [source](https://github.com/jet-complexity/ai-complexity-notes/tree/main/papers/02-exact-formula-counting), Hexagon 2612.07895). Its authors say it has not been checked by humans. The reductions below are elementary and were checked by hand; the black boxes they rest on are not.

Cited as **[EFC]** throughout. Theorem numbers refer to the `main.tex` of that folder.

## Results

| # | Statement | Depends on |
|---|---|---|
| A | QBF with any number of alternations and a formula matrix is decided in time 2^{n-s}poly(n), with s = n^{1-o(1)}, whenever the innermost block that is not expanded has at least s variables. Trailing blocks with b ≤ (γF(n)−k−1)·log n variables in total may be expanded first. This settles [EFC] open problem 3 in that regime. | [EFC] Thm 3.1(C), Lemma 7.1 |
| B | The class of circuits of gate treewidth ≤ k, with gate graphs that omit raw inputs, is closed under projections, under combining r circuits by one r-input gate (treewidth k+1) and under OR/AND chains over many copies (treewidth k+2). | elementary |
| C | For circuits of gate treewidth α·log n + O(1) and size n^{ξcF(n)}, the following run in time 2^{n−n^{1−o(1)}}: equivalence, #(C⊕D), every Fourier coefficient, every influence, and a satisfying assignment. | B + [EFC] Thm 4.6 |
| D | ∃a∀z C(a,z), and more generally Theorem A, for log-treewidth matrices with an inner block of z ≥ n^θ variables, θ > α, run in time 2^{n − z^{1−o(1)}}. | B + [EFC] Thm 4.6 |

Notation from [EFC]: ℓ = ⌈log n⌉ and F(n) = (log log n)/(log log log n). γ ∈ (0, 1/12) is fixed. The size class is S(n) = n^{γF(n)}, or S(n) = n^k for a fixed k.

---

## 1. Black boxes from [EFC]

**(EFC-C)** [EFC, Thm 3.1(C) and §7]. One deterministic machine E′ does the following. Given an n-variable formula Φ with S leaves, either it runs exhaustive search, or it selects parameters (h,t), T = 2^t, s_Φ = ⌊n/(2^{23}T^6)⌋. For **every** prescribed set Z of s_Φ variables it then outputs the whole table N_Φ^Z(a) = #{z : Φ(a,z) = 1}, a ∈ {0,1}^{[n]∖Z}, in time 2^{n−s_Φ}poly(n). For S ≤ n^{γF(n)} and n large the selection succeeds with s_Φ ≥ n·2^{−(log n)^{2/3+4γ+o(1)}}. For S ≤ n^k the bound is s_Φ ≥ n·2^{−7(log n)^{2/3}(log log n)^{4k+16}}.

Note that T ≥ 2 always gives **s_Φ ≤ n/2^{29}**.

**(EFC-L)** [EFC, Lemma 7.1(i)]. If |Z| = z ≥ s_Φ, the table N_Φ^Z is obtained in time 2^{n−s_Φ}poly(n). Pick Z₁ ⊆ Z with |Z₁| = s_Φ and sum out Z∖Z₁.

**(EFC-T)** [EFC, Thm 4.6]. Fix α, β, γ′ ≥ 0, C₁ ≥ 1 with ξ = 1 − max(α+β, γ′) > 0, and c < 1/12. Let C be a single-output circuit of truth-table gates. Suppose its gate treewidth is at most α log n + C₁, each gate has at most C₁n^β gate inputs and at most C₁n^{γ′} raw reads, and C has at most n^{ξcF(n)} gates. Then #C is computed in time 2^{n−n·2^{−(log n)^{2/3+4c+o(1)}}} + poly(|C|)·2^{2m}, where m = 2^{⌊ℓ(1−1/P)⌋} = n^{1−o(1)}. The gate graph is the simple undirected graph on gates alone, with raw input vertices omitted.

---

## 2. Theorem A: many alternations

**Setting.** Let Ψ = Q₁B₁ Q₂B₂ ⋯ Q_qB_q Φ, where B₁,…,B_q partition the n variables, the Q_i ∈ {∃,∀} alternate and Φ is a formula with S leaves. Fix an index j ≤ q and put b = Σ_{i>j}|B_i| and n′ = n − b.

**Theorem A.** Let G be the formula obtained by expanding the trailing blocks (defined in step 1). Suppose 2^b·S ≤ S(n′) for the size class of (EFC-C), the selection of E′ on G succeeds with value s_G, and |B_j| ≥ s_G. Then the truth of Ψ is decided deterministically in time 2^{n′−s_G}poly(n) + poly(2^b S). Within the same time we also get:
- the number of assignments to B₁ for which Q₂B₂⋯Q_qB_qΦ holds;
- if j = 2, the vector (N(a))_a of inner witness counts.

In particular:
- If b = 0 and |B_q| ≥ n/2^{29}, Ψ is decided in time 2^{n−n^{1−o(1)}} for every formula of size n^{γF(n)}.
- If S ≤ n^k and b ≤ (γF(n′) − k − 1)·log n′, the same holds after expanding the last q−j blocks.

**Proof.**
1. *Expansion.* Define G_q = Φ. For i = q, q−1, …, j+1 let G_{i−1} be the formula obtained by applying Q_i to the variables of B_i in G_i, one variable at a time. ∃x H becomes H|_{x=0} ∨ H|_{x=1}, and ∀x H becomes H|_{x=0} ∧ H|_{x=1}. Each step doubles the number of leaves and never increases it otherwise, since substituting a constant and propagating it does not add leaves. So G = G_j has at most 2^b·S leaves, and its variables are B₁ ∪ ⋯ ∪ B_j, n′ in all. By construction, for every assignment c to B₁,…,B_j we have G(c) = [Q_{j+1}B_{j+1}⋯Q_qB_qΦ](c). Building G takes poly(2^bS) time.
2. *Inner table.* Apply (EFC-L) to G with Z = B_j. This uses |B_j| ≥ s_G and size(G) ≤ S(n′). It returns N(a) = #{z ∈ {0,1}^{B_j} : G(a,z) = 1} for all a ∈ {0,1}^{B₁∪⋯∪B_{j−1}}, in time 2^{n′−s_G}poly(n).
3. *Inner quantifier.* Put V(a) = [N(a) > 0] if Q_j = ∃, and V(a) = [N(a) = 2^{|B_j|}] if Q_j = ∀. Then V(a) is the truth of Q_jB_j⋯Q_qB_qΦ at a.
4. *Outer prefix.* Evaluate Q₁B₁⋯Q_{j−1}B_{j−1}V by the usual bottom-up game-tree evaluation over the 2^{n′−|B_j|} table entries. This takes linear time in the table on a multitape machine: sort by address once, then do ⌈n′−|B_j|⌉ passes of pairwise AND or OR. The same passes, with "count" in place of the last quantifier, give the number of good B₁-assignments. ∎

**Remark (on [EFC] open problem 3).** [EFC] asks whether exact counting extends to three or more blocks, "where inner restricted counts of one block no longer determine the outer quantified formula". Theorem A shows the restricted-count table does determine the whole formula whenever it is indexed by **all** outer variables. Theorem 3.1(C) of [EFC] gives such a table for every prescribed Z of size s_Φ. So the only open regime is when:
- the innermost block has fewer than s_Φ = n^{1−o(1)} variables, and
- the trailing small blocks are too large to expand, roughly more than γF(n)·log n variables.

For CNF matrices, Santhanam–Williams (2015) save Ω(n^{1/(q+1)}) with no block-size condition. Theorem A trades that condition for formula matrices of superpolynomial size and a saving of n^{1−o(1)}.

**Corollary A′ (counting outer witnesses for ∃∀∃).** For Ψ = ∃a ∀b ∃c Φ with |b| ≥ n/2^{29} and |c| ≤ (γF(n)−k−1)log n, Φ of size n^k: the number of a with ∀b∃c Φ is computed in time 2^{n−n^{1−o(1)}}. This is Theorem A with j = 2.

---

## 3. Theorem B: closure of gate treewidth

Use the circuit model of [EFC, §2.1]. Gates are truth tables. For a gate α, d_α is its number of gate inputs and r_α its number of raw reads. The gate graph omits raw inputs. Write tw(C) for the treewidth of the gate graph.

**Lemma B1 (projection).** Replace raw inputs by literals or constants, that is, x_i ↦ x_j, ¬x_j, 0 or 1, and fold the negations and constants into the reading gates' truth tables. The gate graph, every d_α, and every r_α are unchanged or decrease. Hence tw does not increase.

*Proof.* Raw inputs are not vertices of the gate graph. A gate reading a constant gets a restricted truth table with r_α one smaller, and a gate reading a renamed literal keeps r_α. No gate-to-gate wire changes. ∎

**Lemma B2 (one combining gate).** Let C₁,…,C_r be circuits with tw(C_i) ≤ k, made vertex-disjoint by copying gates even when they compute the same function. Let g: {0,1}^r → {0,1}. The circuit g(C₁,…,C_r), with one new gate v, has tw ≤ k+1, d_v = r, r_v = 0, and all other d_α, r_α unchanged.

*Proof.* Take tree decompositions (𝒯_i, {X_t}) of width ≤ k. Add v to every bag of every 𝒯_i. Join the 𝒯_i by a new bag {v} adjacent to one bag of each 𝒯_i. The edge {v, o_i}, with o_i the output of C_i, lies in any bag of 𝒯_i containing o_i. The bags containing v form the whole tree, which is connected. Old vertices keep connected bag sets because the 𝒯_i are disjoint. Width ≤ k+1. ∎

**Lemma B3 (chains over many copies).** Let C₁,…,C_r be vertex-disjoint with tw ≤ k. Define p₁ = o₁ and p_i = p_{i−1} ∘ o_i for i ≥ 2, with ∘ ∈ {∧, ∨, ⊕}. The resulting circuit has tw ≤ k+2 and every new gate has d = 2, r = 0.

*Proof.* For i ≥ 2, add p_{i−1} and p_i to every bag of 𝒯_i, with p₁ = o₁ already present. Link 𝒯_{i−1} and 𝒯_i through a bag {p_{i−1}} adjacent to one bag of each. The bag set of p_i is 𝒯_i ∪ 𝒯_{i+1} plus one link bag, which is connected. Edges {p_{i−1}, p_i} and {o_i, p_i} lie in bags of 𝒯_i. Width ≤ k+2. ∎

**Lemma B4 (parity chain).** Let U ⊆ [n] with |U| = u. Gates q₁ = x_{u₁} and q_i = q_{i−1} ⊕ x_{u_i} form a path in the gate graph, with r_{q_i} ≤ 1 and d_{q_i} ≤ 1. Then C ⊕ q_u has tw ≤ max(tw(C), 1) + 1 by Lemma B2 with r = 2.

---

## 4. Theorem C: consequences for log-treewidth circuits

Fix α ∈ [0,1), C₁ ≥ 2, β = γ′ = 0 (bounded fan-in and reads), ξ = 1 − α, c < 1/12. Let 𝒞_n be the class of circuits with tw ≤ α log n + C₁, d, r ≤ C₁, and at most n^{ξcF(n)}/4 gates. Write σ(n) = n·2^{−(log n)^{2/3+4c+o(1)}} for the saving of (EFC-T).

**Theorem C.** For C, D ∈ 𝒞_n, deterministically and for all large n:
1. #(C ⊕ D), and so the equivalence C ≡ D, the implication C ⇒ D, and the tautology check, each in time 2^{n−σ(n)} + poly(|C|+|D|)2^{2m}.
2. Each Fourier coefficient Ĉ(U) = 1 − 2^{1−n}#(C ⊕ ⊕_{i∈U}x_i), in the same time.
3. Each influence Inf_i(C) = 2^{−n}#(C ⊕ C^{(i)}), where C^{(i)} flips x_i. The total influence takes n calls.
4. The lexicographically first satisfying assignment, with n+1 calls.

*Proof.*
1. By Lemma B2 with r = 2, C ⊕ D has tw ≤ α log n + C₁ + 1, d, r ≤ max(C₁, 2), and fewer than n^{ξcF(n)} gates. This is within (EFC-T) with C₁+1 in place of C₁, because C₁ there is any fixed constant.
2. Lemma B4 adds at most n+1 gates and 1 to the treewidth.
3. C^{(i)} is a projection of a disjoint copy of C, so Lemma B1 applies, followed by Lemma B2.
4. Fix x₁…x_{i−1}, x_i = 0 by projection (Lemma B1). The number of variables stays n, with dummy variables, so the count is 2^i times the number of extensions. This is [EFC, Thm 7.3 item 6] verbatim, with Lemma B1 replacing "substitute constants into a formula". ∎

The Hamming-weight histogram is **not** claimed. The obvious running-sum counter has gate treewidth ≈ 2 log n, which exceeds the allowed α log n. Whether [|x| = k] has gate treewidth below log n in this model is left open.

---

## 5. Theorem D: quantifiers over log-treewidth matrices

**Theorem D.** Fix θ ∈ (α, 1). Let Ψ = Q₁B₁⋯Q_qB_q C with C ∈ 𝒞_n. Fix j and put b = Σ_{i>j}|B_i| and z = |B_j| ≥ n^θ. Suppose 2^b·|C| + 2^b ≤ z^{ξ′cF(z)}/4 with ξ′ = 1 − α/θ > 0. Then Ψ is decided in time 2^{n−b−σ(z)}poly(n) + poly(2^b|C|)2^{2m(z)}. Here σ(z) = z^{1−o(1)}.

*Proof.*
1. *Expand the trailing blocks.* For each assignment to B_{j+1},…,B_q make a projected copy of C (Lemma B1). Then go through i = q, q−1, …, j+1. At level i, fix any assignment to B_{j+1},…,B_{i−1}. That leaves 2^{|B_i|} vertex-disjoint subcircuits, one per assignment to B_i. Combine them with one Q_i-chain (∨ for ∃, ∧ for ∀). By Lemma B3 each level raises treewidth by at most 2, so G has tw ≤ α log n + C₁ + 2(q−j). G is a circuit on n′ = n − b variables with at most 2^b|C| + 2^b gates, and for every assignment c to B₁,…,B_j, G(c) is the truth of Q_{j+1}B_{j+1}⋯Q_qB_q C at c.
2. *Table over B_j.* For each a ∈ {0,1}^{B₁∪⋯∪B_{j−1}}, project a into G (Lemma B1). This gives a circuit on the z variables of B_j with treewidth α log n + O(1) = (α/θ)log z + O(1) and the size bound above. Apply (EFC-T) at z variables with α/θ in place of α. That yields N(a) in time 2^{z−σ(z)} + poly(|G|)2^{2m(z)}. Over all a, this totals 2^{n′−z}·2^{z−σ(z)} = 2^{n−b−σ(z)}, plus the per-call polynomial term.
3. *Finish.* Steps 3–4 of Theorem A. ∎

When q−j = O(1), the treewidth increase is a constant and is absorbed into C₁. When q−j grows, keep 2(q−j) ≤ (θ−α)log n/2 so that the exponent condition survives.

**The per-call polynomial term.** The additive term poly(|G|)·2^{2m(z)} of (EFC-T) is paid once for each of the 2^{n′−z} projected calls. Here m(z) = 2^{⌊log z(1−1/P)⌋} ≤ z·2^{1−(log z)/P}, so 2m(z) ≤ z/4 for large z. Also σ(z) ≤ z/2. Each call therefore costs at most 2^{z−σ(z)}·poly(|G|), and the total is 2^{n−b−σ(z)}·poly(n, |G|), as stated.

---

## 6. Observations linking the four companion manuscripts

- **Same threshold, same engine.** The counting size bound n^{γF(n)} with γ < 1/12 in [EFC] matches the correlation lower-bound size N^{(1/12)F(N)} of the companion formula paper (Paper 1, Thm 1.1). The treewidth versions (n^{(1−α)cF(n)}, c < 1/12) also match exactly. [EFC] itself notes both rest on the same filtered-lists NOF protocol and the same external referee lemma, so the agreement is **not** independent evidence. Theorems A–D inherit exactly this dependency and add no new one.
- **Closure is inherited by the lower bounds too.** By Lemmas B1–B3, the Paper 1 hard language is also uncorrelated with XORs, ANDs and projections of pairs of log-treewidth circuits, at treewidth +1. This is immediate, because the combined circuits lie in the same class with C₁+1.

## Open questions

1. Theorem A when the innermost block has between ~γF(n)·log n and s_Φ variables.
2. Gate treewidth of exact-weight predicates [|x| = k] in the truth-table-gate model. A value below log n would give Hamming histograms for log-treewidth circuits.
3. Whether [EFC]'s restricted-count output (Thm 3.1(C)) extends to the treewidth machine (EFC-T). That would remove the condition θ > α in Theorem D and make the saving s_Φ rather than σ(z).

## Credits

All black-box theorems are from the JetBrains Research Algorithms and Complexity Theory Lab manuscripts in [ai-complexity-notes](https://github.com/jet-complexity/ai-complexity-notes), which were AI-generated and AI-audited. Santhanam–Williams (2015) is cited for comparison. The reductions in §§2–5 are new here and are informal.

Authored by AI; not verified by humans.
