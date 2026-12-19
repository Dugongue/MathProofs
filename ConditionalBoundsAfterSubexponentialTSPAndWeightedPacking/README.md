# Conditional bounds after subexponential TSP, and weighted disjoint representatives

**Status: Informal, for review.**

This note checks the whole collection for statements that rest on ETH, SETH, Gap-ETH, NSETH, #ETH or the Set Cover Conjecture, now that all of these are known to fail. For each one we say whether it is void, whether a subexponential algorithm now exists, and what replaces it. The replacements come from four elementary transfer lemmas (Weak ETH at linear, parameterised, quasi-polynomial and gap scales). We then prove the new positive results these checks point to. The main one is **weighted disjoint representatives in subexponential time** (Theorem E). It combines the perfect-hashing reduction of Zamir (hexagon:2612.00667) with the weighted k-Set Partition theorem of *WhichProblemsBecomeSubexponentialAfterTSP*. As corollaries, min-cost and maximum rainbow matching run in 2^{o(p)} in the number of colours p, min-cost list Sudoku and Latin square completion in 2^{o(m)} in the number of empty cells m, and min-cost list edge colouring of fixed-rank hypergraphs in 2^{o(m)}. We also find that three entries that were conditional on the Koana–Kumabe–Nederlof set cover theorem now hold, that one circuit-SAT threshold improves, and that word equations get a lower bound from Weak ETH alone. The final section is a precise list of corrections to earlier entries.

Sources: A. Jabal Ameli, N. Mohrin, J. Nederlof, S. Wang, *A Subexponential-Time Algorithm for the Traveling Salesperson Problem*, arXiv:2612.27184 [JMNW]. T. Koana, S. Kumabe, J. Nederlof, *Subexponential-time algorithms for k-Set Cover and Hamiltonicity via containers*, arXiv:2612.05927 [KKN]. Earlier entries of this collection are cited by package name.

## Results

| # | Statement | Status |
|---|---|---|
| E | **Weighted disjoint representatives.** Families F_1,…,F_p of sets of size ≤ d, K = Σ_i max_{S∈F_i}\|S\|, weights of ≤ K^{1/5} bits. A minimum-weight system of pairwise disjoint representatives can be found in 2^{O(√(d+1)·K log log K/(log K)^{1/4})}·poly(input). For fixed d and arbitrary binary weights the bound is 2^{O_d(K log log K/(log K)^{1/(16(d+1))})}. Randomised with one-sided error: the output is always the weight of a genuine system | PROVED MODULO Theorem D of *WhichProblemsBecomeSubexponentialAfterTSP* (hence [KKN], [JMNW]) |
| E1 | Min-cost full rainbow matching, max-weight rainbow matching and **maximum rainbow matching** in an edge-coloured multigraph with p colours: 2^{O(p log log p/(log p)^{1/4})}·poly, for any number of vertices and edges | PROVED MODULO E |
| E2 | Min-cost completion of a partial N×N Sudoku or Latin square with per-(cell, symbol) costs and lists, m empty cells: 2^{o(m)}·poly(N) | PROVED MODULO E |
| E3 | Min-cost list edge colouring of hypergraphs of fixed rank r with m edges: 2^{o(m)}·poly | PROVED MODULO E |
| E4 | Min-cost faithful union of coset types over S^m, S fixed nonabelian simple, with candidate supports of size ≤ k: 2^{O(k m log log m/√log m)}·poly | PROVED MODULO Theorem D and the cost-preserving equivalence in *GrochowCatalogueProofsIV* |
| E5 | The unweighted statements in *EncodingAndPackingCorollaries* (items 2–4) are no longer conditional | PROVED MODULO [KKN, Thm 1.2] and [Zamir, §2] |
| H | Satisfiability and exact model counting for circuits with q inputs, W wires and arbitrary polynomial-time gates of fan-in ≤ W^{9/10}: 2^{O((q+W)/√log(q+W))}·poly. In particular 2^{o(q)} when W ≤ q·g(q) with g = o(√log q), with no log log loss | PROVED MODULO [KKN, Thm 2.2] |
| T1 | Linear-size transfer: a reduction from 3-SAT with m clauses to instances of parameter p ≤ m (log m)^{O(1)} gives, under Weak ETH, no 2^{p^{1−δ}}·poly algorithm for any δ > 0 | PROVED MODULO sparsification [CIP] |
| T2 | Parameterised transfer: under Weak ETH, for all a, ε > 0, k-Clique has no 2^{k^a}·N^{k^{1−ε}} algorithm. The same holds for Partitioned Subgraph Isomorphism with k = \|E(H)\| | PROVED MODULO [CIP]; PSI also modulo Marx's embedding theorem |
| T3 | Quasi-polynomial transfer: a reduction from 3-SAT on n variables to size N = 2^{O(n^β (log n)^{O(1)})} gives, under Weak ETH, no N^{(log N)^{1/β−1−ε}} algorithm | PROVED |
| T4 | Weak ETH ⇒ Weak Gap-ETH: for some ε₀ > 0 and every δ > 0, no 2^{n^{1−δ}} algorithm separates satisfiable 3-CNFs (O(n) clauses) from ≤ (1−ε₀)-satisfiable ones | PROVED MODULO quasi-linear PCPs (Dinur; Ben-Sasson–Sudan) |
| D | **Dualization (Kobayashi–Kurita–Wasa):** under Weak ETH, Dual and Dualization have no N^{(log N)^{1/2−ε}} algorithm, for every ε > 0. In particular Dualization is not output-polynomial under Weak ETH | PROVED MODULO [KKW, Thm 1] and T3 |
| M | **Minimum-rank gap (Guruswami–Ren–Tang question):** under Weak ETH, for every constant c, no polynomial-time algorithm separates minimum rank 1 from minimum rank > 2^{c log N/log log N} on the spaces of *EntropyRankAndMatching* | PROVED MODULO that entry's Theorem 1 |
| W | **Word equations:** under Weak ETH, Word Equation (one constant side, binary alphabet) has no 2^{k^a}·n^{k^{1−ε}} algorithm, for all a, ε > 0. The XP exponent k^{O(k)} of Kumabe–Uezato therefore cannot be pushed below k^{1−o(1)} | PROVED MODULO T2 and the reduction in *WordEquationParameterisedLandscape* |
| S | **S-unit equations:** under Weak ETH, any polynomial-time reduction from 3-SAT (formula size N) to rational S-unit equations needs s ≥ N^{1−δ} primes infinitely often, for every δ > 0 | PROVED MODULO the n^{O(s)} algorithm of *SUnitEquationsWithPrimesInTheInputComplexityWindow* |
| R | Fifteen earlier statements, with the new status of each (§6) | bookkeeping |

**Cited inputs, used as theorems.**
- *ETH is false* (OpenAI, *The Exponential Time Hypothesis is False*, Oct 2026: deterministic #k-SAT in (n+m)^{O_k(1)} 2^{O_k(n log log n/√log n)}; also Anthropic, hexagon:2610.00577). Consequently SETH, NSETH, #ETH and Gap-ETH are false. For Gap-ETH: an exact 3-SAT algorithm decides the gap problem.
- *The Set Cover Conjecture is false* [KKN, Thm 1.1].
- [KKN, Thm 2.2] (restated as [JMNW, Thm 2.1]): a CSP with N Boolean variables, arity ≤ N^{9/10}, total scope O(N) and polynomial-time constraints is decidable, and its solutions countable, deterministically in 2^{O(N/√log N)}. The size form (no sparsity hypothesis, size S = #variables + Σ scopes) is result 2 of *BitScalingWeightedCSPAuditAndCoveringBound*.
- **Theorem D** of *WhichProblemsBecomeSubexponentialAfterTSP*: minimum-weight exact k-Set Partition on a universe of size n in 2^{O(kn log log n/√log n)} (weights ≤ n^{1/5} bits, deterministic), and in 2^{O_k(n log log n/(log n)^{1/(8k)})} for arbitrary binary weights (randomised).
- **Weak ETH**: for every δ > 0, 3-SAT on n variables has no 2^{O(n^{1−δ})}·L^{O(1)} algorithm. Open, used as a named hypothesis.
- **Quantitative sparsification** [CIP]: for every ε ∈ (0,1), a 3-CNF on n variables is an OR of ≤ 2^{εn} 3-CNFs with ≤ ε^{−C} n clauses each, listed in 2^{εn}·poly time. We use it with ε = n^{−η}.

---

## 1. Theorem E: weighted disjoint representatives

**Setting.** F_1,…,F_p are families of finite subsets of a universe U, with every member of size ≤ d. Put k_i := max_{S∈F_i}|S| and K := Σ_i k_i. A *system of disjoint representatives* (SDR) is (S_1,…,S_p) with S_i ∈ F_i and the S_i pairwise disjoint. Each member S ∈ F_i carries a weight w_i(S) ∈ {0,…,2^b − 1}. We want an SDR of minimum total weight. Members of size 0 are allowed; this is how the maximum versions below are encoded. We may assume k_i ≥ 1 for all i (a family whose only member is ∅ can be dropped), so p ≤ K.

**Theorem E.** Let α ≥ 2.
1. If b ≤ K^{1/5}, a minimum-weight SDR (or "none") is found in time 2^{O(K/α + (d+1)(α+1)K log log K/√log K)}·poly(input), with one-sided error. With α = (log K)^{1/4}/√(d+1) this is 2^{O(√(d+1)·K log log K/(log K)^{1/4})}, which is 2^{o(K)} when d = o(√log K/(log log K)²).
2. For fixed d and arbitrary b, the time is 2^{O_d(K/α + αK log log K/(log K)^{1/(8(d+1))})}·poly(input, b). With α = (log K)^{1/(16(d+1))} this is 2^{O_d(K log log K/(log K)^{1/(16(d+1))})}.

*Proof.* **Hashing.** Put M := ⌈αK⌉ and let h : U → [M] be uniformly random. For a fixed set X ⊆ U with |X| ≤ K,

 Pr[h injective on X] = ∏_{i<|X|} (1 − i/M) ≥ exp(−Σ_{i<K}(i/M + i²/M²)) ≥ exp(−K/(2α) − K/(3α²)) ≥ e^{−K/α},

using log(1−x) ≥ −x − x² for 0 ≤ x ≤ 1/2, and i/M < 1/α ≤ 1/2.

**Hashed instance.** Given h, form the universe U* := [M] ⊔ {τ_1,…,τ_p} of size n* = M + p ≤ (α+1)K. For each i, and each S ∈ F_i on which h is injective, form the set T = h(S) ∪ {τ_i} with weight w_i(S). If several S give the same pair (i, h(S)), keep the smallest weight. Add the singletons {j}, j ∈ [M], with weight 0. All sets have size ≤ d+1. Call this family 𝒯_h.

**Correspondence.**
- (a) Every exact partition 𝒫 of U* by members of 𝒯_h contains, for each i, exactly one set T_i ∋ τ_i, since τ_i lies only in sets of the form h(S) ∪ {τ_i}. The sets h(S_i) = T_i ∖ {τ_i} are pairwise disjoint, so the S_i are pairwise disjoint: a common element would have a common image. Hence (S_i) is an SDR of the original instance, of the same weight.
- (b) If (S_i^*) is an optimal SDR and h is injective on X = ∪_i S_i^* (|X| ≤ K), then the sets h(S_i^*) ∪ {τ_i} are pairwise disjoint members of 𝒯_h. Padding with the singletons of [M] ∖ h(X) gives an exact partition of weight ≤ OPT.

So the minimum weight of an exact partition of U* by 𝒯_h is always ≥ OPT, and equals OPT when h is injective on X. A minimum partition decodes to an SDR by (a).

**Solving.** Apply Theorem D (exact k-Set Partition, k = d+1, universe n*, weights ≤ b bits) to 𝒯_h. In case 1, b ≤ K^{1/5} ≤ n*^{1/5}, so one call costs 2^{O((d+1) n* log log n*/√log n*)}·poly. In case 2 it costs 2^{O_d(n* log log n*/(log n*)^{1/(8(d+1))})}·poly. Repeat for T := ⌈3e^{K/α}⌉ independent h and output the best decoded SDR. Its weight is always that of a genuine SDR, and it equals OPT with probability ≥ 1 − (1 − e^{−K/α})^T ≥ 1 − e^{−3}. The total time is T times one call plus polynomial overhead. Since n* ≤ (α+1)K and log n* = Θ(log K), this gives the stated bounds. ∎

*Remarks.*
1. *Determinism.* If h ranges over an explicit family of functions U → [M] that contains, for every K-subset X, a function injective on X, of size 2^{O(K/α)}·poly(|U|), the algorithm is deterministic in case 1 (Theorem D, case 1, is deterministic). The reduction of [Zamir, §2] needs exactly this property for the unweighted problem, and its stated running time has the same exponent 2^{O(K√d log log K/(log K)^{1/4})}. We have not re-derived the size of that family.
2. *Maximisation.* Every SDR has exactly p members. So a maximum-weight SDR is a minimum-weight SDR for w′ = 2^b − 1 − w, after members of size 0 are treated the same way.
3. *Why hashing is needed.* Theorem D alone gives time subexponential in |U| + p. In the applications |U| can be much larger than K (many vertices, few colours; large grids, few empty cells), and the hashing makes the time depend on K only.

### 1.1 Corollaries

**E1 (rainbow matchings).** Let G be a multigraph whose edges are coloured with p colours, with edge weights of ≤ p^{1/5} bits (for arbitrary binary weights use case 2 with d = 2).
- *Min-cost full rainbow matching:* F_c := {e : e has colour c}, as 2-sets. Here d = 2 and K = 2p, so the time is 2^{O(p log log p/(log p)^{1/4})}·poly.
- *Max-weight rainbow matching* (not necessarily full): add ∅ to every F_c with weight 0 and maximise. K is unchanged.
- *Maximum rainbow matching* (the most colours): add ∅ to every F_c with weight 1, give every edge weight 0, and minimise. The optimum is p minus the size of a maximum rainbow matching.

All three are subexponential in the number of colours, for any number of vertices and edges. Previously (*EncodingAndPackingCorollaries*, item 2) only the decision version for full rainbow matchings was known, and it was conditional.

**E2 (min-cost completion).** A partial N×N Sudoku (N = b², b×b boxes) or partial Latin square has m empty cells, a list L(r,c) per cell, and costs γ(r,c,s) of ≤ m^{1/5} bits. Delete from each list the symbols already present in the row, column or box of the cell. Put

 F_{(r,c)} := { {(row r, s), (col c, s), (box B(r,c), s)} : s ∈ L(r,c) }, with weight γ(r,c,s)

(drop the box element for Latin squares). Two chosen triples meet iff two cells in a common line or box receive the same symbol. So SDRs are exactly the completions, with total cost equal to the weight. Here d = 3 and K ≤ 3m, so the time is 2^{O(m log log m/(log m)^{1/4})}·poly(N).

**E3 (list edge colouring with costs).** Let H be a hypergraph with edges of size ≤ r (r fixed), lists L(e) and costs γ(e,c). Put F_e := {{(v,c) : v ∈ e} : c ∈ L(e)}, with weight γ(e,c). Then K ≤ rm, and the time is 2^{O_r(m log log m/(log m)^{1/4})}·poly.

**E4 (faithful coset unions).** *GrochowCatalogueProofsIV* (FaithfulSupportSetCover) shows that, for G = S^m with S a fixed nonabelian simple group and normal candidate subgroups, choosing coset types of minimum total cost with a faithful union is cost-preservingly equivalent to weighted Set Cover on [m] with the candidate supports A_i as sets. If every |A_i| ≤ k, Theorem D (cover version) gives 2^{O(k m log log m/√log m)}·poly for costs of ≤ m^{1/5} bits. This is subexponential in the number m of simple factors for k = o(√log m). For unbounded |A_i| the problem is weighted Set Cover with arbitrary sets, which none of the present methods reaches (Obstruction O4 of *WhichProblemsBecomeSubexponentialAfterTSP*).

**E5 (status upgrade).** The decision results of *EncodingAndPackingCorollaries* (full rainbow matching in 2^{o(p)}, Sudoku and Latin square completion in 2^{o(m)}, list edge colouring of fixed-rank hypergraphs in 2^{o(m)}) were stated as CONDITIONAL on [KKN, Thm 1.2]. That theorem is now a cited result, so they are PROVED MODULO [KKN] and [Zamir, §2]. E1–E3 are their weighted and maximisation versions, at the same rate.

---

## 2. Theorem H: circuit satisfiability in the wire measure

*CompressionIsolationAndCliqueBounds* (ComparabilityThresholdsAndIsolation, Proposition 6) shows that fan-in-2 circuits with q inputs and s ≤ q·g(q) gates, g = o(√log q/log log q), have satisfiability decidable in s^{O(1)} 2^{o(q)}. It routes through Tseitin and the #3-SAT algorithm, which carries a log log factor.

**Theorem H.** Let C be a circuit with q inputs and gates g_1,…,g_s. Each gate computes an arbitrary polynomial-time Boolean function of fan-in f_j ≤ W^{9/10}, where W := Σ_j f_j is the number of wires. The number of satisfying inputs of C can be computed deterministically in 2^{O(S/√log S)}·poly(S), with S = q + s + W + 1. In particular satisfiability is decidable in 2^{o(q)}·poly whenever W ≤ q·g(q) with g(q) = o(√log q).

*Proof.* Take one Boolean variable per input and per gate output, and the constraint y_j = g_j(inputs of j) of arity f_j + 1, together with the output constraint y_out = 1. Satisfying assignments restrict bijectively to satisfying inputs. The size is q + s + Σ_j (f_j + 1) + 1 = O(S), and the arities are ≤ S^{9/10}. Apply the size-form decision and counting theorem (result 2 of *BitScalingWeightedCSPAuditAndCoveringBound*, from [KKN, Thm 2.2]). For the last claim: s ≤ W (we may delete gates of fan-in 0 by substitution), so S = O(q + W) = O(q·g(q)), and S/√log S = o(q). ∎

So the threshold improves from o(√log q/log log q) to o(√log q). Gates of large fan-in, for example threshold gates (result 9 of the same package) or parity gates, are free as long as the wire count is controlled.

---

## 3. Transfer lemmas: what Weak ETH gives at each scale

ETH-based lower bounds come in four shapes. Each has a Weak-ETH form, with a polynomial loss in the exponent.

**Lemma T1 (linear size).** Let R be a polynomial-time reduction from 3-SAT instances with n variables and m clauses to instances of a problem Π with parameter p ≤ C·m(log m)^{c}. Assume Weak ETH. Then for every δ > 0, Π has no 2^{p^{1−δ}}·poly(|x|) algorithm.

*Proof.* Suppose such an algorithm exists. Sparsify an n-variable 3-CNF with ε := n^{−η}. This gives ≤ 2^{n^{1−η}} formulas, each with ≤ n^{1+Cη} clauses. Map each through R to p ≤ n^{1+2Cη} (for large n) and solve. The total time is 2^{n^{1−η}}·poly + 2^{n^{(1+2Cη)(1−δ)}}·poly. For η < δ/(4C) both exponents are n^{1−Ω(1)}, which contradicts Weak ETH. ∎

**Lemma T2 (parameterised).** Assume Weak ETH. For all a, ε > 0 there is no algorithm deciding k-Clique on N-vertex graphs in time 2^{k^a}·N^{k^{1−ε}} for all k.

*Proof.* Sparsify as in T1 (ε_s = n^{−η}), so m ≤ n^{1+Cη}. Use the standard clause-grouping reduction (Chen et al.): split the clauses into k groups. The vertices of part i are the assignments to the variables of group i's clauses that satisfy group i; there are ≤ 2^{3m/k} of them. Join consistent assignments in different parts. Then the formula is satisfiable iff there is a k-clique, and N ≤ k·2^{3m/k}. Take k := ⌈n^θ⌉. The time is

 2^{k^a}·N^{k^{1−ε}} ≤ 2^{n^{aθ} + 3m k^{−ε} + k log k} ≤ 2^{n^{aθ} + 3n^{1+Cη−εθ} + n^{θ} log n}.

With θ < min(1, 1/a)/2 and η < εθ/(2C), every exponent is n^{1−Ω(1)}, which contradicts Weak ETH. ∎

For *Partitioned Subgraph Isomorphism* with k = |E(H)|, use instead Marx's embedding theorem (Marx, *Can you beat treewidth?*, Theory of Computing 2010). A binary CSP with m constraints and domain size 3 becomes a PSI instance with pattern H, k = |E(H)| and host size 2^{O(m log k/k)}. The same computation, with the extra log k absorbed by taking a slightly smaller θ, gives: under Weak ETH, PSI has no 2^{k^a}·N^{k^{1−ε}} algorithm.

**Lemma T3 (quasi-polynomial scale).** Let R map 3-CNFs with n variables to instances of size N ≤ 2^{C n^β (log n)^{c}}, in time poly(N), preserving the answer. Assume Weak ETH. Then for every ε > 0 there is no algorithm with running time N^{(log N)^{1/β−1−ε}}.

*Proof.* Such an algorithm runs in 2^{(log N)^{1/β−ε}} ≤ 2^{C′ n^{1−βε}(log n)^{c′}}, and the construction costs 2^{O(n^β polylog n)}. Together they give 3-SAT in 2^{n^{1−βε+o(1)}}. ∎

**Lemma T4 (gap).** Assume Weak ETH. There is ε₀ > 0 such that, for every δ > 0, no 2^{n^{1−δ}} algorithm distinguishes satisfiable 3-CNFs with n variables and O(n) clauses from those in which every assignment violates an ε₀ fraction of the clauses.

*Proof.* Sparsify with ε = n^{−η} (clause count n^{1+Cη}). Apply a PCP of quasi-linear size: Ben-Sasson–Sudan, followed by Dinur's gap amplification, gives a 3-CNF of size m·polylog m with gap ε₀. Apply linear-size expander-based degree reduction. The output has n′ ≤ n^{1+Cη}polylog n variables and O(n′) clauses. A 2^{n′^{1−δ}} gap algorithm decides 3-SAT in 2^{n^{1−Ω(1)}} for η small. ∎

T4 is the form used for TSP(1,2) in *TSPFineGrainedAndParameterisedLandscape* (L4). We state it separately because it replaces every Gap-ETH premise. Note what the lemmas do **not** give. A statement whose ETH proof only reaches 2^{o(n)}-type savings, for example "no (2−ε)^n" (SETH scale), "no 2^{o(n)}" with a constant-factor blow-up, or a polynomial-time lower bound through a reduction of size 2^{n/ω(polylog n)}, has no Weak-ETH replacement. Weak ETH forbids only savings of polynomial size.

---

## 4. Replacements proved from the transfer lemmas

### 4.1 Theorem D: Dualization

Kobayashi, Kurita and Wasa (arXiv:2610.11473, Theorem 1) map a 3-CNF with n variables to hypergraphs ℋ, ℒ with ℒ ⊆ Tr(ℋ), of size and construction time 2^{O(n^{2/3}(log n)^{1/3})}, such that the formula is satisfiable iff ℒ ≠ Tr(ℋ). Under ETH they conclude that there is no N^{o(√(log N/log log N))} algorithm for Dual or Dualization.

**Theorem D.** Assume Weak ETH. For every ε > 0, Dual has no algorithm running in time N^{(log N)^{1/2−ε}}. The same holds for Dualization with N the combined input and output size, and for every problem the same paper reaches from Dual by polynomial reductions (for example minimal dominating set enumeration). In particular, none of these admits an (output-)polynomial-time algorithm under Weak ETH.

*Proof.* T3 with β = 2/3. For Dualization use the standard reduction from Dual, which is polynomial in the combined size, as in that paper. ∎

The ETH version is void. The Weak-ETH version loses only a factor (log N)^{ε}·√(log log N) in the exponent, and it keeps the qualitative conclusion "not output-polynomial". Fredman–Khachiyan give N^{O(log N/log log N)}, so the open window is between (log N)^{1/2−o(1)} and log N/log log N in the exponent.

### 4.2 Theorem M: minimum-rank gap

*EntropyRankAndMatching* (MinRank, Theorem 1 and Corollary 6) builds, from a 3-CNF with n variables and a parameter d, a space of symmetric N×N matrices with log N ≤ d log(e m/d), where m = n + 2d. Its minimum nonzero rank μ is 1 if the formula is satisfiable and ≥ 2^{d−1} otherwise. Corollary 6 assumes that the exponential rate of 3-SAT is positive, which is false, so the corollary is void as stated.

**Theorem M.** Assume Weak ETH. For every constant c > 0, no polynomial-time algorithm distinguishes μ = 1 from μ > 2^{c log N/log log N} on these spaces. The same holds for the equation and basis input models of that entry.

*Proof.* Fix η ∈ (0,1) with (1−η)/η > 2c, and take d := ⌊n^{1−η}⌋. Then m ≤ 3n and log(em/d) ≤ η log n + O(1). So log N ≤ (η + o(1)) d log n = (η/(1−η) + o(1)) d log d, and log log N = (1+o(1)) log d. Hence

 c·log N/log log N ≤ c(η/(1−η) + o(1))·d < d − 1

for large n. A polynomial-time algorithm for the stated gap therefore decides the formula in time N^{O(1)} = 2^{O(n^{1−η} log n)}, which contradicts Weak ETH. Construction is within the same bound, as in the proof of Corollary 6. ∎

The gap shrinks from N^{o(1)} (under the false hypothesis) to N^{O(1/log log N)}, with any constant in the O.

### 4.3 Theorem W: word equations

*WordEquationParameterisedLandscape* (Theorem 2) gives a reduction from PSI with k = |E(H)| to Word Equation with one constant side over a binary alphabet. It has parameter O(k) and polynomial size, and an f(k)·n^{o(k/log k)} word equation algorithm would transfer to PSI. That entry deliberately avoided ETH and used a named PSI hypothesis instead.

**Theorem W.** Assume Weak ETH. For all a, ε > 0, Word Equation (one constant side, binary alphabet) has no algorithm running in 2^{k^a}·n^{k^{1−ε}}, where k is the number of variables and n the length.

*Proof.* Compose the reduction with T2 for PSI. The parameter grows linearly and the size polynomially. Both are absorbed by changing a and ε. ∎

With Kumabe–Uezato's n^{k^{O(k)}} (hexagon:2612.03778), the exponent of n is now known, under Weak ETH, to lie between k^{1−o(1)} and k^{O(k)}.

### 4.4 Theorem S: S-unit equations

*SUnitEquationsWithPrimesInTheInputComplexityWindow* solves rational S-unit equations in n^{O(s)}, and deduces under ETH that a polynomial-time reduction from 3-SAT of size N^c must use s ≥ εN/log N primes.

**Theorem S.** Assume Weak ETH. For every δ > 0 and every polynomial-time reduction from 3-SAT to S-UNIT, there are infinitely many formulas, of size N, whose images use s ≥ N^{1−δ} primes.

*Proof.* Otherwise, sparsify with ε = N^{−η} (formula size N^{1+Cη}), reduce to size N^{c(1+Cη)} with s ≤ N^{(1+Cη)(1−δ)}, and solve in N^{O(c s)} = 2^{O(N^{(1+Cη)(1−δ)} log N)}. For η < δ/(2C) this is 2^{N^{1−Ω(1)}}, which contradicts Weak ETH. ∎

### 4.5 Linear-size replacements (T1)

Each of the following earlier statements has the shape "ETH ⇒ no 2^{o(p)}", proved through a reduction of size linear or quasi-linear in the number of clauses. By T1 each becomes "Weak ETH ⇒ no 2^{p^{1−δ}}·poly":
- *CommutingSemisimpleHyperplaneReachability*: parameter B, reduction size O(N log N) with the first O(N) primes.
- *StabilizedExtensionReductions* (ObstructionRank): parameter r = binary top-obstruction dimension, r ≤ 2m.
- *GrochowCatalogueProofsIII* (VariablePrimeHomology, fixed-prime width bound at p = 2): parameter w, a one-bag decomposition of width O(v).

For the last one there is more to say. The hard instances in that proof are exact Max-Cut thresholds with O(v) edges. These are weighted sparse CSPs with unit weights and O(v) variables, so they are solvable in 2^{O(v/√log v)} (Proposition P of *TSPFineGrainedAndParameterisedLandscape*). So that family can no longer certify that the exponent scale p^{O(w+1)} matches. Whether the width-w problem has a 2^{o(w)} algorithm is open, in the same way that 2^{o(tw)} TSP is open (Question 4 of the TSP landscape entry).

---

## 5. What is **not** recovered

- **SETH-scale statements** (base 2 − ε, or output exponents that are sharp to a constant). T1–T4 cannot replace these. They are void, and the corresponding optimality questions are open again. Affected: the sharp output exponent r − 1 for fixed-rank transversal enumeration (*AtlasDiscrete*), and the base-two bound (2 − ε)^{2^r} for one toric Betti number (*IntegerProgrammingConsequences*, ToricSETH). The unconditional upper bounds in both entries stand.
- **Gap-ETH-based FPT hardness** (*GrochowFurtherQuestions*, GraphAndSurfaces, via Dinur–Manurangsi): void. T4 together with a T2-type computation would give a Weak-ETH replacement of the form "no 2^{d^{O(1)}}·N^{d^{β−ε}}". This needs the size of the Dinur–Manurangsi reduction as a function of n and k, which we have not checked, so we do not claim it. The remark there that "ETH rules out polynomial time" for value-gap distinguishing goes through a parameter k = 2^{√log m}. At that scale T1–T4 give nothing, so that remark is void without replacement.
- **#ETH context remarks** (*DefectOrderLaw*, PerqCountingHardness): void, since #k-SAT is subexponential. They were marked "context only", so no theorem changes.

---

## 6. Correction list

Each line gives the entry, the statement and its new status. Nothing in those entries has been edited.

| # | Entry (file) | Statement | New status |
|---|---|---|---|
| 1 | AtlasDiscrete (trans/Proof.md, Theorem 1; README line) | Under SETH, output exponent r − 1 is sharp for fixed-rank transversal enumeration; no polynomial delay at rank 3 | **VOID** (SETH false). Upper bound unconditional and unchanged. Optimality OPEN; no Weak-ETH replacement (§5) |
| 2 | AtlasFiniteReductions (Transversals.md); AtlasStructuralReductions (Complexity.md, README); AtlasDiscrete (trans/Proof.md intro) | Under ETH no s^{o(√(log s/log log s))} dualization (Kobayashi–Kurita–Wasa) | **VOID as stated.** Replace by Theorem D: Weak ETH ⇒ no N^{(log N)^{1/2−ε}}; "not output-polynomial" survives under Weak ETH |
| 3 | EntropyRankAndMatching (MinRank.md, Corollary 6; README) | Under positive-rate ETH, no polynomial-time μ = 1 vs μ > γ(N) for log γ = o(log N) | **VOID as stated.** Replace by Theorem M: Weak ETH ⇒ none for γ = 2^{c log N/log log N}, every constant c |
| 4 | CommutingSemisimpleHyperplaneReachability (README) | Under ETH no 2^{o(B/log(2+B))} decision | **VOID as stated.** Weak ETH ⇒ no 2^{B^{1−δ}} (T1). NP-hardness unconditional, unchanged |
| 5 | StabilizedExtensionReductions (ObstructionRank.md) | Under ETH no 2^{o(r)}·poly(\|X\|) for the fixed-marking problem | **VOID as stated.** Weak ETH ⇒ no 2^{r^{1−δ}}·poly (T1). The 2^r upper bound stands |
| 6 | GrochowCatalogueProofsIII (VariablePrimeHomology.md, fixed-prime width bound) | ETH ⇒ the p^{O(w+1)} bound has a matching exponent scale at p = 2 | **VOID.** Weak ETH ⇒ no 2^{w^{1−δ}} (T1). The hard family is solvable in 2^{O(v/√log v)}. 2^{o(w)} is OPEN (§4.5) |
| 7 | GrochowFurtherQuestions (GraphAndSurfaces.md) | Gap-ETH ⇒ separating modules not FPT in d, no f(d)N^{o(d^β)}; ETH ⇒ no polynomial time | **VOID** (Gap-ETH and ETH false). Weak-ETH replacement OPEN (needs the reduction size; §5) |
| 8 | SUnitEquationsWithPrimesInTheInputComplexityWindow (README row 2; Proof.md) | Under ETH a reduction of size n^c needs s ≥ εn^{1/c}/log n primes | **VOID as stated.** Replace by Theorem S (s ≥ N^{1−δ} in the formula size, every δ). The quasi-polynomial statement (NP-hardness for s ≤ (log n)^k ⇒ NP ⊆ QP) is unconditional, unchanged |
| 9 | IntegerProgrammingConsequences (ToricSETH.md, Theorem 1; the sentence in the collection index) | Under SETH no (2 − ε)^{2^r} algorithm for one toric Betti number | **VOID.** OPEN; no Weak-ETH replacement at base scale (§5). The index sentence "excludes bases below two … under the strong exponential time hypothesis" should say it is void |
| 10 | DefectOrderLaw (PerqCountingHardness.md) | #ETH-conditional optimality of n^{O(K)} (context only) | **VOID** (#ETH false). Context remark only |
| 11 | EncodingAndPackingCorollaries (README items 2–4; Proof.md §2) | Rainbow matching, Sudoku and Latin completion, list edge colouring in 2^{o(·)}, CONDITIONAL on [KKN, Thm 1.2] | **PROVED MODULO** [KKN] and [Zamir §2]. Weighted and maximisation versions: Theorem E, E1–E3 |
| 12 | CompressionIsolationAndCliqueBounds (ComparabilityThresholdsAndIsolation.md, Proposition 6) | Circuit SAT in 2^{o(q)} for s ≤ q·g(q), g = o(√log q/log log q) | **Strengthened** by Theorem H: g = o(√log q), wires instead of gates, any polynomial-time gates of fan-in ≤ W^{9/10} |
| 13 | WordEquationParameterisedLandscape | Lower bounds stated only under named PSI or Clique hypotheses | **Unchanged and correct**; add Theorem W (a Weak-ETH bound 2^{k^a}n^{k^{1−ε}}) |
| 14 | GrochowCatalogueProofsIV (FaithfulSupportSetCover.md) | NP-complete, equivalent to weighted Set Cover | Unchanged; add E4 (2^{o(m)} for supports of size o(√log m)) |
| 15 | ProofAtlasClosingAttemptsSetCoverH10ZilberEvasiveness (SetCoverConjectureAfterSETH.md, item 3 and the dense-instance reduction) | SeCoCo equivalent to its dense restriction; sparse cases faster | Already marked **superseded** in the README (SeCoCo false by [KKN]). The body file still reads "remains open" under "as originally written": consistent, no action needed |

Entries checked and found correct as they stand: *ThreeBodyPredictionBetweenPSPACEAndEXP* (ETH route already marked void, with Weak-ETH and QBF-ETH replacements), *CompressionIsolationAndCliqueBounds* (SatisfiabilityPreservingCompression, Result F), *BoxManinSystemsArePIsomorphicToSat*, *OneFixedBilinearObjectRealisesExactlyNPWhileFixedAffineObjectsAreAutomatic* (Remark 5), *WordEquationConstraintThresholds*, *HypoWorldsRevival*, *TISLWorlds500*, *ProblemClassesFurtherLaws* (HighGirthPhaseDiagram, Weak-ETH based), *WeakETHHighGirth*, *LaverTablesReflectionAndPeriods*, *BondyConjectureAllOrders* (its fine-grained remark is unconditional; with [KKN] the B(k) class is now Hamiltonicity-decidable in 2^{O(n (log log n)²/√log n)}), *PhaseDiagramsOfTensorProblems* (TI-ETH is a hypothesis about tensor isomorphism. It does not follow from ETH and is not refuted by subexponential SAT, because the natural SAT encoding of TI needs Θ(n²) witness variables plus super-linear verification), and the entries on the counting engine and circuit lower bounds (*SubexponentialCountingEngineInGeneralForm*, *LimitsOfTheETHRefutingCounterForLowerBounds*, *WireCountLowerBoundsFromTensorContraction*, *ThresholdGatesInTheETHCountingEngine*, *MagnificationGapForCountingLowerBounds*), which use the refutation as an algorithm and need no change.

---

## Open questions

1. Deterministic Theorem E: give an explicit family U → [αK], perfect on K-sets, of size 2^{O(K/α)}·poly(|U|), and check it against [Zamir, §2].
2. Can Theorem E reach the k-Set Cover rate K log log K/√log K, avoiding the (log K)^{1/4} loss from hashing? This needs a container argument that works directly on the large universe, or a hash family with fewer than 2^{K/α} members for range αK.
3. Weighted Set Cover with unbounded set sizes on m elements (and E4 with unbounded supports): is 2^{o(m)}·poly possible when the number of sets is polynomial?
4. Is the SETH-scale exponent r − 1 for fixed-rank transversal enumeration still optimal? Is there a (2 − ε)^{2^r} algorithm for one toric Betti number?
5. A Weak-ETH replacement for the Dinur–Manurangsi Gap-ETH bound: determine the size of their reduction and apply T4 + T2.
6. 2^{o(w)} for the fixed-prime homology localisation problem of width w (now that its hard family is subexponential).
7. Dualization: close the window between (log N)^{1/2−o(1)} (Weak ETH) and log N/log log N (Fredman–Khachiyan) in the exponent.

## Credits

- A. Jabal Ameli, N. Mohrin, J. Nederlof, S. Wang, *A Subexponential-Time Algorithm for the Traveling Salesperson Problem*, arXiv:2612.27184.
- T. Koana, S. Kumabe, J. Nederlof, *Subexponential-time algorithms for k-Set Cover and Hamiltonicity via containers*, arXiv:2612.05927 (Theorems 1.1, 1.2, 2.2; refutation of the Set Cover Conjecture).
- O. Zamir, *Subexponential-Time Algorithms for Edge Coloring and Total Coloring*, hexagon:2612.00667 (disjoint-representatives reduction, §2).
- OpenAI, *The Exponential Time Hypothesis is False* (Oct 2026); Anthropic, *A 2^{o(n)} time algorithm for 3-SAT*, hexagon:2610.00577.
- Y. Kobayashi, K. Kurita, K. Wasa, *An ETH-based quasipolynomial lower bound for Dualization*, arXiv:2610.11473 (Theorem 1).
- M. Fredman, L. Khachiyan (quasi-polynomial dualization, 1996).
- D. Marx, *Can you beat treewidth?*, Theory of Computing 6 (2010); J. Chen, X. Huang, I. Kanj, G. Xia (clique lower bounds).
- R. Impagliazzo, R. Paturi, F. Zane (sparsification, JCSS 2001); C. Calabro, R. Impagliazzo, R. Paturi (quantitative sparsification, 2006).
- I. Dinur (JACM 2007); E. Ben-Sasson, M. Sudan (SICOMP 2008); I. Dinur, P. Manurangsi (Gap-ETH and parameterised CSPs).
- V. Guruswami, Ren, Tang (Remark 3.13, minimum rank); S. Kumabe, Y. Uezato, hexagon:2612.03778 (word equations in XP).
- Entries of this collection used: *WhichProblemsBecomeSubexponentialAfterTSP* (Theorem D), *BitScalingWeightedCSPAuditAndCoveringBound* (size-form decision), *TSPFineGrainedAndParameterisedLandscape* (Proposition P, L1–L4), *SemiringsAndCancellationInSubexponentialTSP*, and the fifteen entries in §6.
