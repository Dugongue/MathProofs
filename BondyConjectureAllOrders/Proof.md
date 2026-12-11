# Bondy's longest-cycle conjecture for graphs of every order: statement audit, proof reconstruction, exact sharpness, and complexity

Status: written proof, not independently audited. Sections 3 to 5 reconstruct a Lean proof by @zaileron (Left to Solve, PR lefttosolve2/open-math-agents#197934, file `proofs/Arxiv.2606.03696.bondy_conjecture.lean`, 10,449 lines, commit `5eea027`). Every "Lean:" pointer below names a declaration in that file. Sections 6 and 7 are new. Section 2 is a statement audit.

## 0. Notation

All graphs are finite and simple. n = |V(G)|, δ = δ(G). For a cycle C we fix a cyclic labelling f(0), f(1), …, f(c−1), indices taken mod c, where c = |C|. H always denotes a component of G − V(C). For a vertex set X, d_X(v) = |N(v) ∩ X|. A path "on j vertices" has j vertices. p(H) is the number of vertices of a longest path in H.

**Bondy condition B(k).** G is k-connected (so n ≥ k+1), and (k+1)δ ≥ n + k(k−1).

**Theorem A (Bondy's conjecture, minimum-degree form; MNZ Conjecture 1).** If k ≥ 1 and G satisfies B(k), then for every longest cycle C of G, every path in G − V(C) has at most k − 1 vertices.

Ma, Ning and Zhao (arXiv 2606.03696, Theorem 1.1) proved Theorem A for n ≥ 5k² + 7k. The Lean proof covers every n. Dirac gives k = 1, Nash-Williams k = 2, the literature k = 3. Fan together with MNZ Theorem 6.1 gives k = 4.

## 1. The Lean statement, read off exactly

```
∀ k ≥ 1, ∀ V [Fintype V] G, IsKConnected G k →
  ((card V : ℝ) + k*(k-1)) / (k+1) ≤ G.minDegree →
  ∀ a (C : G.Walk a a), C.IsCycle → C.length = G.circumference →
  ∀ u v (P : (G.induce (offWalk C)).Walk u v), P.IsPath → P.support.length + 1 ≤ k
```

The definitions come from formal-conjectures:
- `IsKConnected G k := k < card V ∧ ∀ S, S.card < k → (G.induce Sᶜ).Connected`. This is the standard definition. Mathlib's `Connected` requires a nonempty graph, and that holds because |S| < k < n.
- `circumference G := sSup G.cycleLengths`. The set is finite and contains |C|, so the sSup is the maximum cycle length.
- `offWalk C := {v | v ∉ C.support}`, so `G.induce (offWalk C)` is G − V(C).
- `P.support.length` is the number of vertices of P, and `+1 ≤ k` is "≤ k − 1" without truncated subtraction.
- The degree bound is taken in ℝ with `(k:ℝ) − 1`. For k ≥ 1 it is equivalent to the integer inequality (k+1)δ ≥ n + k(k−1). The Lean proof derives exactly this as `hkn`.

## 2. Statement audit

**2.1 It is faithful to MNZ Conjecture 1.** Each ingredient matches: k-connectivity, the threshold (n + k(k−1))/(k+1), "for every longest cycle", "every path in G − V(C)", and "at most k − 1 vertices". There is no hidden vacuity. The hypotheses are satisfiable for every k and every n ≥ k + 1, by K_n, since (k+1)(n−1) ≥ n + k(k−1) ⇔ k(n − k) ≥ 1.

**2.2 The k = 1 edge case is correct.** The conclusion says that G − V(C) has no vertex at all, so every longest cycle is Hamiltonian. Dirac's theorem needs n ≥ 3. For n = 2 (K₂) there is no cycle, so the statement is vacuous. For n = 1 we have δ = 0 < 1/2.

**2.3 It is the minimum-degree specialization, not Bondy's original.** MNZ footnote 1 says that Bondy's 1980 conjecture (CORR 80-16) was stated in an Ore-type (degree-sum) form, of which Conjecture 1 is the specialization to minimum degree. The Lean statement and the Left to Solve page title it "Conjecture 1 (Bondy, 1980)", but what was proved is the minimum-degree form. **The Ore-type original is not settled by this proof.** That is a fidelity gap in the headline, not in the formal statement. The formal statement matches the paper it cites.

**2.4 It is not weaker in a way that makes it easy.** The Lean statement is word for word the open MNZ conjecture. The cases k ≥ 5, n < 5k² + 7k were genuinely open (formal-conjectures marks them so), and the Lean proof does not call the `large_explicit` variant, which is `sorry` upstream. A text search of the proof file finds no `sorry`, `axiom`, `admit` or `native_decide`.

## 3. Architecture of the Lean proof (Lean: `remaining_iff`, `catalogue_of_cut_path_bills`, `OMA.solution`)

The proof uses strong induction on k. For k ≤ 3 it calls separate formalizations of Dirac (`OMA.BondySmall.one`), Nash-Williams (`…two`) and k = 3 (`…three`). For k ≥ 4 it splits on δ, not on n:

| regime | condition | order of G | handled by |
|---|---|---|---|
| R0 | δ ≤ 2k − 2 | n ≤ k² + k − 2 | Lemma 3.1 (descent to k − 1) |
| R1 | δ ≥ 5k − 8 | any | Theorem 4.3 (dense core) |
| R2 | 2k − 1 ≤ δ ≤ 5k − 9 | n ≤ 4k² − 3k − 9 | Theorem 4.5 plus the path-bill Lemma 5.1 |

The bounds on n follow from n ≤ (k+1)δ − k(k−1). R2 consists of small graphs, n < 4k², and these are exactly the graphs MNZ's n ≥ 5k² + 7k leaves out. R1 replaces MNZ's requirement δ ≥ 6k with δ ≥ 5k − 8. Since k-connectivity forces δ ≥ k, the three regimes cover everything.

**Lemma 3.1 (descent).** Let k ≥ 2. If G satisfies B(k) and δ ≤ 2k − 2, then G satisfies B(k − 1).

*Proof.* G is k-connected, so it is (k−1)-connected. We need kδ ≥ n + (k−1)(k−2). From B(k), n ≤ (k+1)δ − k(k−1), so
n + (k−1)(k−2) ≤ (k+1)δ − k² + k + k² − 3k + 2 = kδ + (δ − 2k + 2) ≤ kδ. ∎

So in R0 the induction hypothesis gives paths on at most k − 2 ≤ k − 1 vertices. (Lean: the `small` branch of `remaining_iff`.) The descent is sharp: when δ = 2k − 1, condition B(k−1) can fail.

## 4. The counting core

Fix a longest cycle C, with c = |C|, and suppose that a component H of G − V(C) contains a path on at least k vertices. Two structural facts drive every case.

- **(Comp)** Every neighbour of a vertex of H lies in H ∪ V(C). Hence d(v) = d_C(v) + d_H(v) for v ∈ H, and c + |H| ≤ n.
- **(Longest)** If x = f(s) and y = f(s+ℓ), with 0 < ℓ < c, are joined by a path whose interior lies in H and has r vertices, then r ≤ ℓ − 1. Otherwise replacing the arc gives a longer cycle.

**Definition (linkage).** A linkage on a path Q = q₀ … q_{p−1} ⊆ H consists of pairwise disjoint paths R_i ⊆ H from q_i to a tip u_i, with R_i ∩ Q = {q_i} (R_i may be trivial). (Lean: `Link`.)

**Lemma 4.1 (gap lemma; Fan's attachment argument; Lean: `gap`, `L20`).** Given a linkage on Q, let S_t = {i : u_i ~ f(t)} and W = {t : S_t ≠ ∅}. If |W| ≥ 2, then
  e + |W| ≤ c, where e = Σ_i d_C(u_i) = Σ_t |S_t|.

*Proof.* Let x < y be consecutive elements of W along C, with A = S_x and B = S_y. Take a ∈ A and b ∈ B with a < b. The path f(x) u_a R_a q_a q_{a+1} … q_b R_b u_b f(y) has at least b − a + 1 interior vertices in H, so (Longest) gives b − a + 2 ≤ y − x. The case b < a is symmetric. If A = B = {a}, the path f(x) u_a f(y) gives y − x ≥ 2. Write a₁ ≤ a₂ for the extreme elements of A and b₁ ≤ b₂ for those of B. Then |A| ≤ a₂ − a₁ + 1 and |B| ≤ b₂ − b₁ + 1, and
(a₂ − a₁) + (b₂ − b₁) = (a₂ − b₁) + (b₂ − a₁) ≤ |a₂ − b₁| + |b₂ − a₁| ≤ 2(y − x) − 4
whenever a₂ ≠ b₁ and a₁ ≠ b₂. The degenerate coincidences are handled the same way using y − x ≥ 2. In every case |A| + |B| + 2 ≤ 2(y − x). Summing over the |W| consecutive pairs around C gives 2e + 2|W| ≤ 2c. ∎

**Lemma 4.2 (residual linkage; a DFS-type lemma; Lean: `residual`, via a maximal system of arms `MaxSys`).** Let Q be a longest path of H, with p vertices, and suppose every cycle of H has at most L vertices (L ≥ 2). Then Q carries a linkage with
  Σ_i d_H(u_i) ≤ p(p−1)  and  Σ_i d_H(u_i) ≤ p(2L−2).
(This is the Lean counterpart of MNZ Proposition 5.4. The proof chooses the arms to maximise a weight and charges each H-neighbour of a tip either to Q or to the first vertex of another arm. The charges are those of `sum_bound`, with the per-vertex bounds `deg_q`, `deg_x`, `deg_u`.)

**Arithmetic Lemma (Lean: `resid_contra`, `ar1`).** Suppose B(k) holds, there is a linkage on a path with p ≥ k vertices, and Σ_i d_H(u_i) ≤ pm, where either (a) p + k ≤ δ + 1 and m ≤ p − 1, or (b) p + k ≥ δ + 1 and m + k ≤ δ. Then we have a contradiction.

*Proof.* Let w = |W|. By (Comp), pδ ≤ e + pm. Also e ≤ pw, since each t is counted at most p times. If w ≤ 1, then δ ≤ m + 1, which contradicts both (a) and (b). Otherwise Lemma 4.1 gives c ≥ e + w ≥ (p+1)(δ − m), so
  n ≥ c + p ≥ (p+1)(δ−m) + p.
In case (a) the right side is at least g(p) = (p+1)(δ−p+1) + p. This function is concave in p, and at both ends of the allowed range p ∈ [k, δ+1−k] it equals (k+1)δ − k² + k + 1. In case (b) it is at least (p+1)k + p ≥ (δ+2−k)k + δ + 1 − k, the same number. Either way n ≥ (k+1)δ − k(k−1) + 1, which contradicts B(k). ∎

**Lemma 4.3' (linked sets; Lean: `linked_contra`, `succ_deg`, `vert_deg`).** Suppose B(k) holds and there is D ⊆ H with |D| ≥ k + 1 such that any two vertices of D are joined inside D by a path on at least k vertices. Then we have a contradiction.

*Proof sketch, with exact inequalities.* Apply Menger between D and V(C).
- If there are k + 1 disjoint D–C paths, their ends x₀, …, x_k on C are pairwise joined through H by paths with at least k interior vertices. Bondy-style successor counting (`succ_count`) gives Σ_i d(x_i⁺) + 2(k+1) + |H| ≤ n + (k+1)². Hence (k+1)δ ≤ n + k² − 1 − |H| ≤ n + k² − k − 2 < n + k(k−1).
- Otherwise a separator S with |S| = k meets all k disjoint paths, and some v ∈ D \ S has all its C-neighbours among the k ends. Then d(v) ≤ k + |H| − 1, and with k successors the same count gives (k+1)δ ≤ n + k² − k − 1.

Both contradict B(k). ∎

**Theorem 4.3 (dense regime R1; Lean: `coreK`, `mainK`).** If k ≥ 4, B(k) holds and δ ≥ 5k − 8, then Theorem A holds.

*Proof.* Suppose H has a path on at least k vertices, and let Q be a longest path of H, with p ≥ k vertices.
- If H contains a cycle on ℓ ≥ max(3, 2k − 2) vertices, then any two of its vertices are joined along the cycle by a path on at least ⌈ℓ/2⌉ + 1 ≥ k vertices (`cyc_linked`), and Lemma 4.3' applies.
- Otherwise every cycle of H has at most L = 2k − 3 vertices, and Lemma 4.2 gives the two sums. If p + k ≤ δ + 1, use case (a) with m = p − 1. If not, use case (b) with m = 2L − 2 = 4k − 8, which needs 5k − 8 ≤ δ. ∎

**Lemma 4.4 (weighted order; Lean: `weighted_order`).** Suppose there is a linkage on a path of j vertices in H, an index t, and
  Σ_i d_H(u_i) + d_H(u_t) < |H| + j(j−1),   (the "path bill")
and suppose c ≥ j + 1. Then (j+1)δ < n + j(j−1).

*Proof.* Σ_i (d_C(u_i) + d_H(u_i)) + d_C(u_t) + d_H(u_t) ≥ (j+1)δ. Also d_C(u_t) ≤ w, so Σ_i d_C(u_i) + d_C(u_t) ≤ e + w ≤ c by Lemma 4.1. If w ≤ 1, the left side is at most j + 1 ≤ c. Adding the bill, (j+1)δ < c + |H| + j(j−1) ≤ n + j(j−1). ∎

Note also that c ≥ 2k (Lean: `two_k_le_cycle`). By k-connectivity there are k disjoint H–C paths. Their ends are distinct, and the successor of an end is never an end, by (Longest).

**Theorem 4.5 (Lean: `coreK_of_path_bills`).** Let k ≥ 4 and assume B(k). Suppose that for every j with k ≤ j ≤ 2k − 1, whenever H has a path on j vertices and every cycle of H has fewer than j vertices, H admits a path bill for j. Then Theorem A holds.

*Proof.* Let m be the largest number of vertices of a cycle inside H.
1. If H has no cycle on at least k vertices: the bill for j = k and Lemma 4.4 (with c ≥ 2k ≥ k + 1) give (k+1)δ < n + k(k−1), contradicting B(k).
2. If m ≥ 2k − 2: Lemma 4.3' applies to the vertex set of that cycle.
3. If k ≤ m ≤ 2k − 3 and δ + 1 ≤ m + k: the block argument (Lean: `residual_cycle_contra`, `maximal_bill`, `long_cycle_block_contra`, `intermediate_block_order`). Enlarge the cycle to a maximal 2-connected set D ⊆ H. Each vertex of H \ D sends at most one edge into D in total (`maximal_bill`). Then run the incidence count of Lemma 4.1 on the k Menger paths from D, with the "rank" charges of the block. This contradicts B(k).
4. If k ≤ m ≤ 2k − 3, δ ≥ m + k, and H has a path on m + 1 vertices: the bill for j = m + 1 gives (m+2)δ < n + m(m+1) ≤ (k+1)δ − k(k−1) + m(m+1). Hence (m+1−k)δ < (m+1−k)(m+k), so δ < m + k, a contradiction.
5. Otherwise k ≤ p ≤ m ≤ δ − k. Lemma 4.2 with trivial L gives Σ d_H(u_i) ≤ p(p−1), and case (a) of the Arithmetic Lemma applies. ∎

## 5. The path-bill lemma (the new graph-theoretic input for small n)

**Lemma 5.1 (Lean: `ShortPathBills`, proved as `cut_path_bills` with `robust_path_bill`).** Let H be a connected graph and j ≥ 4. Suppose H has a path on at least j vertices and every cycle of H has fewer than j vertices. Then H has a path P on exactly j vertices, a linkage (u_i) on P inside H, and an index t, such that
  Σ_i d_H(u_i) + d_H(u_t) < |H| + j(j−1).

The proof has two cases.

*2-connected case (Lean: `block_mark_cost`, `deletion_orders`, `priced_arms`, `bill_for_marks`).* Let K = j, so every cycle has at most K − 1 = m vertices. If |H| ≤ K, take trivial arms: each degree is at most K − 1. If K = 4, a 2-connected graph with circumference 3 has no path on 4 vertices (`circumference_ge_four`). Otherwise saturate H to an edge-maximal supergraph with the same circumference bound. By an endpoint inequality for longest non-extendable paths (`endpoint_bound`, a Pósa/Erdős–Gallai-type inequality) the supergraph admits one of two deletion orders (`peeling_dichotomy`). These are of Woodall–Kopylov type:
- (i) every nonempty W has a vertex with at most ⌊m/2⌋ neighbours in W; or
- (ii) there is a core A and an a with |A| + a = m + 1, 2 ≤ a, 2a + 1 ≤ m, such that every W ⊄ A has a vertex with at most a neighbours in W, and every vertex outside A has at most a neighbours in A.

A Menger-type simultaneous-linkage lemma (`simultaneousPaths`, `cutPaths_of_shores`) then routes the l ≤ K roots to distinct tips. The tips obey the rank ceilings d + σ(i) in case (i), and ceiling(m, |A|, a, σ(i)) in case (ii), for a permutation σ. Summing gives Σ d(tip) ≤ l(K − 1) (`bill_empty`, `bill_core`). With l = j this is Σ_i d_H(u_i) ≤ j(j−1), and d_H(u_t) < |H| makes the bill strict.

*Cut-vertex case (Lean: `cut_witness_exists`, `cut_lift`, `cut_both_short`).* This is strong induction on |H|. Let d be a cut vertex, with sides A and B (`CutSides`), each containing d. If one side contains a path on j vertices, apply induction there and lift the bill (`cut_lift`). Degrees grow by at most one, at d, and the slack term max(d_S(u_t), j − 1) of `CutWitness` absorbs this. If both sides are short, the path P crosses d, and the two halves are priced separately (`cut_both_short`).

**Corollary 5.2 (Theorem A for all n and k; Lean: `OMA.solution`).** Combine Lemma 3.1, Theorem 4.3, Theorem 4.5 and Lemma 5.1 with the cases k ≤ 3.

*Reconstruction caveat.* Sections 3 and 4 and the arithmetic of Section 5 are complete. The combinatorial inner workings of Lemma 4.2, Lemma 4.3', step 3 of Theorem 4.5, and the two cases of Lemma 5.1 are described at the level of their statements and the inequalities they give. Their full text is the Lean source.

## 6. Exact integer sharpness for every n ≥ k(k+2) (new)

Theorem A is often called "sharp" because of the MNZ example. That example exists only when n ≡ k (mod k+1). We show that the integer threshold T(n,k) = ⌈(n + k(k−1))/(k+1)⌉ is exactly sharp for every n ≥ k(k+2).

**Proposition 6.1.** Let k ≥ 1 and n ≥ k(k+2). Then there is a k-connected graph G on n vertices with δ(G) = T(n,k) − 1 such that, for every longest cycle C, G − V(C) contains a path on at least k vertices.

*Proof.* Write n − k = (k+1)t + r with 0 ≤ r ≤ k. Then t ≥ k, because n − k ≥ k(k+1). Let G = K_k ∨ (K_{t₁} ∪ … ∪ K_{t_{k+1}}), where t₁ = … = t_{k+1−r} = t and the other r cliques have order t + 1.

*Connectivity.* Deleting fewer than k vertices leaves a vertex of K_k, which is adjacent to everything that remains. Also n > k. So G is k-connected.

*Minimum degree.* A vertex of a smallest clique has degree t − 1 + k, so δ = t + k − 1.

*Threshold.* (n + k(k−1))/(k+1) = ((k+1)t + r + k²)/(k+1) = t + k − 1 + (r+1)/(k+1). Since 1 ≤ r + 1 ≤ k + 1, T = t + k, so δ = T − 1.

*Longest cycles.* The cliques are the components of G − K_k. A cycle meets them in segments, each lying inside one clique, and consecutive segments are separated by vertices of K_k. So a cycle meets at most k cliques. Every cycle, longest ones included, therefore misses some clique entirely. That clique contains a Hamiltonian path on at least t ≥ k vertices, which lies in G − V(C). ∎

So the inequality (k+1)δ ≥ n + k(k−1) cannot be lowered by even one unit of δ, for any n ≥ k(k+2). Whether the threshold is sharp for k + 1 ≤ n < k(k+2) is open (Q2).

## 7. Complexity on the Bondy class (new reduction; the phenomenon is classical)

Theorem A gives a structural guarantee about longest cycles. It does not make them easy to find.

**Proposition 7.1.** Fix k ≥ 2. Deciding whether a graph satisfying B(k) is Hamiltonian is NP-complete. Equivalently, computing the circumference on this class is NP-hard. The reduction from HAMILTONIAN PATH on m-vertex graphs produces graphs with n ≤ m + 2(m−1)/(k−1) + 2k + 1 = (1 + 2/(k−1)) m + O(k) vertices.

*Proof.* Given F on m vertices, let s = ⌈(m−1)/(k−1)⌉ + k. Let F′ be F plus s − 1 isolated vertices, and let G = F′ ∨ K_s, so n = m + 2s − 1.
- (i) G is k-connected, since s ≥ k (as in 6.1), and n ≥ k + 1.
- (ii) δ(G) ≥ s. We have (k+1)s ≥ n + k(k−1) ⇔ (k−1)s ≥ m − 1 + k(k−1), which holds by the choice of s. So G satisfies B(k).
- (iii) G is Hamiltonian ⇔ V(F′) can be covered by at most s disjoint paths of F′. Necessity: removing the s vertices of K_s cuts a Hamiltonian cycle into at most s segments. Sufficiency: interleave r ≤ s paths with the s clique vertices.
- F′ has a cover by at most s paths ⇔ F has a Hamiltonian path, since the s − 1 isolated vertices use s − 1 paths.

Membership in NP is clear. ∎

*Fine-grained reading.* The blow-up is linear, with factor 1 + 2/(k−1) (3 for k = 2, tending to 1). So any algorithm for Hamiltonicity on the B(k) class with running time 2^{g(n)} gives one for HAMILTONIAN PATH in general graphs with running time 2^{g((1+2/(k−1))m + O(k))}. The class is exactly as hard as the general problem, up to a constant in the exponent. This holds unconditionally. We do not combine it with any hypothesis about ETH: falsity of ETH gives no polynomial-time algorithm, and none is claimed.

*Prior art (K0).* NP-completeness of Hamiltonicity for δ ≥ (1/2 − ε)n is due to Dahlhaus, Hajnal and Karpinski (1993). Proposition 7.1 adds only the exact B(k) threshold, k-connectivity, and the explicit linear blow-up. It is a small observation, not a new phenomenon.

**Corollary 7.2 (what Theorem A does give algorithmically).** For any longest cycle C, every component of G − V(C) has no path on k vertices. Each component therefore has treedepth at most k − 1, and in particular treewidth at most k − 2. Given C, checking the conclusion is the k-PATH problem on G − V(C), which colour-coding solves in time 2^{O(k)} n^{O(1)}. Finding a cycle with this property in polynomial time, without finding a longest cycle, is open (Q3).

*Proof of the treedepth bound.* A connected graph with no path on k vertices has a DFS tree of depth at most k − 1, and the closure of a DFS tree contains the graph. So its treedepth is at most k − 1, and treewidth ≤ treedepth − 1. ∎

## 8. Open questions

- Q1. Bondy's original Ore-type (degree-sum) conjecture, for all n and k ≥ 4. Does the regime split of Section 3 survive with σ_{k+1} in place of (k+1)δ? Lemma 3.1 already uses δ ≤ 2k − 2, which has no direct σ-analogue.
- Q2. Is T(n,k) sharp for k + 1 ≤ n < k(k+2)?
- Q3. Is there a polynomial-time algorithm that, given G satisfying B(k), outputs a cycle C such that G − V(C) has no path on k vertices? The Lean proof uses only "locally longest" properties at each contradiction, which suggests a local-improvement algorithm, but each step needs a longest x–y path through a component.
- Q4. Jung's conjecture (k ≥ 7) and MNZ Problems 1 and 2 remain open. Does the Lean dense-regime threshold 5k − 8 transfer to MNZ Theorem 1.2 (Jung under δ ≥ 6k)?

## References

Bondy, CORR 80-16 (1980). Ma, Ning and Zhao, arXiv 2606.03696. Fan, JCTB 49 (1990). Nash-Williams (1971). Dirac (1952). Jung (2001). Dahlhaus, Hajnal and Karpinski, J. Algorithms 15 (1993). Left to Solve PR lefttosolve2/open-math-agents#197934 (@zaileron). formal-conjectures `FormalConjectures/Arxiv/2606.03696/BondyLongestCycles.lean`.
