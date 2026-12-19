# Which problems become subexponential after subexponential TSP

**Status: Informal, for review.**

This note asks which other problems can be solved in 2^{o(n)} time using the two ingredients of the subexponential TSP algorithm of Jabal Ameli, Mohrin, Nederlof and Wang (arXiv:2612.27184). The first ingredient is container sparsification (Koana–Kumabe–Nederlof, arXiv:2612.05927). The second is weighted sparse Boolean CSP (Theorem 1.1 of arXiv:2612.27184), and both rest on the refutations of ETH by Anthropic and by OpenAI. We isolate one structural condition, the *exchange property*: a cheaper partial solution with the same interface can be swapped in without changing feasibility. Every problem where it holds reaches subexponential time; the negative results are failures of the exchange property or of sparse encodability.

Problems that reach subexponential time:
- the vertex-set-determined cycle problems: prize-collecting TSP, k-TSP, quota TSP, generalised TSP, orienteering with moderate lengths, resource-constrained TSP;
- undirected, node-weighted and directed Steiner tree;
- weighted k-Set Cover, k-Set Partition and k-Set Packing (including k-dimensional matching);
- sparse weighted Max-CSP.

The negative side is a list of five precise obstructions:
- large-coefficient constraints (Subset Sum);
- order-dependent feasibility (time windows, precedence scheduling);
- dense quadratic objectives (dense Max-Cut);
- unbounded part sizes (chromatic number);
- counting.

We also give a conjecture (Theorem 2.1⁺) about mixed dense/sparse constraint systems. *Correction (2026-12-18):* the dense weighted fixed-arity case it was meant to settle is already settled without it. Sparsification preserves solution sets and commutes with minimisation (see [BitScalingWeightedCSPAuditAndCoveringBound](../BitScalingWeightedCSPAuditAndCoveringBound/), §5.4), so rows 20–22 and the consequences in §8 now hold modulo standard results. See O7.

---

## 0. Cited inputs, conventions and rates

All results below are **PROVED MODULO** the cited inputs, unless another status is stated.

- **(C1) Unweighted sparse CSP.** Koana–Kumabe–Nederlof [KKN, Thm 2.2], restated as Theorem 2.1 of arXiv:2612.27184, follows from the ETH refutations of Anthropic ("A 2^{o(n)} time algorithm for 3-SAT", 2026) and OpenAI ("The Exponential Time Hypothesis is false", 2026). A *sparse CSP* has N Boolean variables, constraints of arity ≤ N^{9/10}, total scope Σ|S_i| = O(N), and constraints evaluable in N^{O(1)} time. Its satisfiability is decidable deterministically in 2^{O(N/√log N)} time and polynomial space.
- **(C2) Weighted sparse CSP, arbitrary binary weights.** Theorem 1.1 of arXiv:2612.27184 finds a minimum-weight satisfying assignment, randomised, in 2^{O(N/σ_b(N))} time. The paper has σ_b(N) = (log N)^{1/18}/log log N. Re-balancing the same proof gives σ_b(N) = (log N)^{1/8} up to log log factors (companion packages *TSPFineGrainedAndParameterisedLandscape* and *SemiringsAndCancellationInSubexponentialTSP*).
- **(C3) Weighted sparse CSP, moderate weights.** When the weights have at most N^{2/5}/2 bits (or N^{9/10}/4 bits, as in the second companion package), an adder tree plus binary search reduces the problem to (C1). It then runs at σ_m(N) = √log N, deterministically whenever (C1) is deterministic. The proof is in both companion packages; we use it as cited. Self-reduction (fixing variables one at a time) returns an optimal assignment.
- **(C4) Container lemma** [KKN, Lemma 3.1]. Let 𝒮 ⊆ 2^U be downward closed with |𝒮_{≤ℓ}| < d^ℓ, and let τ be the time of one membership query to 𝒮_{≤ℓ}. Then in τ·d^{2ℓ}·|U|^{O(1)} time one can list fewer than d^ℓ containers, each of size < 2ℓd, such that every member of 𝒮 lies in some container. Note that every member of 𝒮 automatically has size < dℓ.
- **(C5) Rank bounds** (Bodlaender–Cygan–Kratsch–Nederlof; Cygan–Kratsch–Nederlof). Over GF(2), the bipartite matchings-connectivity matrix H_{X,Y} has an explicit factorisation through dimension 2^{|X|−1}. This is Theorem 3.3 of arXiv:2612.27184, citing [BCKN, Thm 3.16]. For the partition-join matrix M[P,Q] = [P ⊔ Q = {U}] over partitions of U, the cut-based factorisation has dimension 2^{|U|−1}: index coordinates by cuts (U₁, U₂) with a fixed u₁ ∈ U₁, and put a_P[cut] = 1 iff every block of P lies on one side. The cuts consistent with both P and Q number 2^{#blocks(P⊔Q)−1}, so a_P·a_Q ≡ [P ⊔ Q = {U}] (mod 2).
- **(C6) Paper lemmas.** These are Lemma 3.1 (refined TSP sparsification) and Lemma 4.1 (sparse TSP → weighted sparse CSP with edge indicators x_e) of arXiv:2612.27184.
- **(C7) k-Set Cover** [KKN, Thm 1.1]. Minimum-size k-Set Cover is solvable deterministically in 2^{O(kn log log n/√log n)} time, so it is subexponential for k = o(√log n). **This refutes the Set Cover Conjecture** of Cygan et al. The result is KKN's, not ours.

**Balancing lemma (PROVED).** Suppose a reduction outputs 2^{O((n/r)·log r)} instances, each a weighted sparse CSP on N = O(n·r^a·(log log n)^{O(1)}) variables, and each is solved in 2^{O(N/σ(N))} time, where σ is polylogarithmic. Take r = σ(n)^{1/(a+1)}. The total time is then 2^{O(n (log log n)^{O(1)}/σ(n)^{1/(a+1)})}.
*Proof.* The two terms of the exponent are (n/r) log r and n r^a (log log n)^{O(1)}/σ(n). Both equal n (log log n)^{O(1)}/σ^{1/(a+1)} at this choice of r. ∎

For a = 1 this gives exponent n/(log n)^{1/16} for binary weights (matching the TSP bound of the companion package) and n/(log n)^{1/4} for moderate weights, up to log log factors.

---

## 1. Results table

Rates are written as e^{…} exponents divided by n, up to (log log n)^{O(1)} factors. "bin" means arbitrary binary weights and "mod" means weights of ≤ n^{1/3} bits. Status abbreviations:
- **PM**: proved modulo (C1)–(C7);
- **PM-K**: proved modulo KKN;
- **OBS**: obstruction stated;
- **OPEN**: not reached;
- **CONJ**: conjecture.

| # | Problem (size parameter n) | Status | Rate bin / mod | Route or obstruction |
|---|---|---|---|---|
| 1 | Directed / asymmetric TSP | PM (paper) | (log n)^{1/16} / (log n)^{1/4} | arXiv:2612.27184; exponents re-balanced in companion packages |
| 2 | Symmetric, metric TSP; Hamiltonian path (free or fixed ends); Max-TSP | PM | as 1 | Special cases; Max-TSP via w' = W − w (every tour has exactly n arcs) |
| 3 | Bottleneck TSP | PM-K | (log n)^{1/2} | Binary search on the threshold plus KKN Hamiltonicity, deterministic |
| 4 | Generalised TSP (clusters), n = total nodes | PM | as 1 | Noon–Bean transformation to ATSP on n nodes (§3.3) |
| 5 | Prize-collecting TSP | PM | as 1 | Theorem B (§3) |
| 6 | k-TSP (exactly or at least k vertices); weighted longest path | PM | as 1 | Theorem B with cardinality predicate |
| 7 | Quota TSP (Σ prizes ≥ Q) | PM if prizes are moderate; OPEN for Θ(n)-bit prizes | as 1 | Theorem B; large prizes hit Obstruction O1 |
| 8 | Orienteering (max prize, length ≤ B) | PM if lengths are moderate, prizes arbitrary binary | as 1 | Theorem B′ (§3.4); large lengths hit O1 |
| 9 | Resource-constrained TSP (second weight poly-bounded, ≤ B); TSP with exactly k red arcs | PM | as 1 | Keyed sparsification, Lemma A′ (§2.2) |
| 10 | m-salesmen TSP, n + m nodes | PM | as 1 | Depot copies |
| 11 | Shortest common superstring (n strings) | PM | as 1 | Exact reduction to max-weight Hamiltonian path on the overlap graph |
| 12 | 1 \| s_ij \| C_max (sequence-dependent setups) | PM | as 1 | Equivalent to ATSP on n + 1 nodes |
| 13 | Steiner tree (edge- or node-weighted, undirected) | PM | (log n)^{1/16} / (log n)^{1/4} | Theorem C: forest containers plus Euler-tour gadget (§4) |
| 14 | Directed Steiner tree (arborescence) | PM | as 13 | Theorem C′: branching containers keyed by (U, Z) |
| 15 | Steiner forest | OPEN | — | O6: demand-respecting join needs ℓ^{Θ(ℓ)} representatives |
| 16 | Weighted k-Set Cover / k-Set Partition / k-Set Packing; weighted k-dimensional matching; rainbow perfect matching | PM | bin: (log n)^{1/(8k)}; mod: √log n/k (KKN rate) | Theorem D (§5); unweighted cover is KKN's (C7) |
| 17 | Chromatic number with α(G) = o(√log n); bin packing with ≤ k items per bin, k = o(√log n) | PM-K | √log n/α | k-Set Cover over the feasible small sets |
| 18 | Chromatic number (general); bin packing (general) | OPEN | — | O4: unbounded part size |
| 19 | k-Colouring, fixed k, any graph | PM | √log n (decision) | Binary-encoded k-SAT; ETH refutation is polynomial in clause count |
| 20 | Min-cost k-colouring, weighted Max-Cut, weighted Max-k-CSP with m = o(n σ) constraints | PM | n·σ-limited | Direct sparse CSP, N = n + m (§6). *Correction:* min-cost k-colouring and weighted fixed-arity CSPs with linear objectives are PM at **any** density, by sparsifying first (O7); weighted Max-Cut is not, because its objective is not linear (O3) |
| 21 | The same problems on dense instances (m ≫ n polylog n); QAP, linear arrangement, feedback arc set | OPEN | — | O3: objective needs Θ(m) variables; O7 for dense fixed-arity constraints |
| 22 | Max-weight independent set / min-weight vertex cover, dense graphs | PM (corrected; was OPEN) | 2^{O(n log log n/(log n)^{δ})} | Weighted 2-SAT; sparsification commutes with min (BitScalingWeightedCSPAuditAndCoveringBound §5.4); see O7 |
| 23 | Subset Sum, Knapsack, Partition, P2 \|\| C_max with L-bit numbers | Subexponential classically for L = o(n); OPEN for L ≥ cn | — | O1 |
| 24 | TSP with time windows / deadlines; sequential ordering (precedence); 1 \| prec \| Σ w_j C_j; 1 \|\| Σ w_j T_j | OPEN | — | O2: order-dependent feasibility breaks the exchange |
| 25 | #Hamiltonian cycles, #optimal tours; dense graphs | OPEN | — | O5: containers keep one canonical solution, not all |
| 26 | #Hamiltonian cycles in sparse graphs | PM, as announced by Tulsyan 2026 and Ajaykrishnan–Lokshtanov–Saurabh–Xue (arXiv:2612.06420) via #SAT; not checked here | — | Counting CSP |

---

## 2. Exchange-safe sparsification

### 2.1 Vertex-set-determined cycle problems

**Definition.** A *VSD cycle problem* consists of:
- a digraph G = (V, E) on n vertices with root ρ;
- binary arc weights w ≥ 0 and vertex penalties π ≥ 0;
- a predicate 𝒫 on subsets of V.

A feasible solution is a simple directed cycle C through ρ with 𝒫(V(C)) true. Its cost is w(C) + π(V ∖ V(C)).

**Lemma A (PROVED MODULO C4, C5).** For every integer 2 ≤ r ≤ n one can list, in O*(2^{O((n/r) log r)}) time, subgraphs G_1, …, G_q of G with:
- q ≤ 2^{O((n/r) log r)} n^{O(1)};
- each G_i has O(nr) arcs;
- if the instance is feasible, some G_i contains an optimal solution.

*Proof.* This is the proof of Lemma 3.1 of arXiv:2612.27184 with one change, which we verify. Perturb the weights to w(e_i) = 2^m w_orig(e_i) + 2^{i−1}. Define the linkage families 𝒮(A, B) exactly as in the paper: candidates are linkages satisfying the deletion condition, processed in increasing order of w, and a candidate is kept when its vector a_{M_S} is independent of those already kept. These steps do not mention 𝒫 or π. So the following carry over verbatim: downward closure (Claim 3.4), the size bound |𝒮(A, B)| ≤ 2^{|A|}, the count |𝒮_{≤ℓ}| < d^ℓ with d = O(r²), and the oracle in 2^{O(j)} time (Claim 3.6).

The changed step is Claim 3.5. Let H be an optimal solution with minimum perturbed weight, and let U = V(H). Take a proper subset S ⊊ H with interface (X, I, Y), and let R = H ∖ S. The paths of R run from Y to X, with internal vertex set U ∖ (X ∪ I ∪ Y) rather than V ∖ (X ∪ I ∪ Y). Suppose an earlier candidate T for the same (A, B) has a_{M_T}^⊤ b_{M_R} = 1. Then T ∪ R is a single cycle with vertex set exactly U, so it contains ρ and satisfies 𝒫, and its penalty π(V ∖ U) is unchanged. Its weight is w(T) + w(R) < w(H), which contradicts the choice of H. The rest of the paper's argument (output (V, C ∪ {e}) for every container C and arc e) is unchanged. ∎

### 2.2 Keyed variant

**Lemma A′ (PROVED MODULO C4, C5).** Let c : E → {0, …, c_max} be a second arc weight with c_max ≤ n^{O(1)}, and add the side constraint c(C) ≤ B (or c(C) = B). Then Lemma A still holds.

*Proof.* Index the families as 𝒮(A, B, γ), where γ = c(S) ranges over n·c_max + 1 values. The deletion condition becomes S ∖ {(u, v)} ∈ 𝒮(A ∖ u, B ∖ v, γ − c(u, v)). The count gains a factor n^{O(1)} ≤ 2^ℓ, which is absorbed by replacing d with 2d. The oracle tables gain a polynomial factor. In the exchange step T has the same key, so c(T ∪ R) = c(H) and T ∪ R satisfies the side constraint. ∎

---

## 3. Theorem B: VSD cycle problems are subexponential

**Theorem B (PROVED MODULO C2/C3, C4–C6).** Suppose the predicate 𝒫 is given as a sparse CSP Φ over indicator variables (z_v)_{v∈V} plus O(n) auxiliary variables, with total scope O(n) and arity ≤ n^{4/5}. Then the VSD problem is solvable in:
- 2^{O(n (log log n)^{O(1)}/σ_b(n)^{1/2})} time, randomised, for binary weights;
- 2^{O(n (log log n)^{O(1)}/(log n)^{1/4})} time, deterministic if (C1) is, when w and π have ≤ n^{1/3} bits.

*Proof.*

**Step 1 (sparsify).** Apply Lemma A with parameter r.

**Step 2 (skip-chain gadget, giving a generalised TSP).** Fix one sparse G_i. Build a graph G′ with the following nodes:
- ρ_out and ρ_in;
- the vertices v ∈ V ∖ {ρ} ("main" nodes);
- a skip twin v̄ for each main node;
- chain nodes c_1, …, c_{n} (with c_n the last).

Its arcs are:
- each G_i-arc u → v between main nodes, with weight w;
- ρ_out → v for each arc ρ → v of G_i, and u → ρ_in for each arc u → ρ;
- ρ_in → c_1 (weight 0);
- c_i → c_{i+1} (0), c_i → v̄_i (weight π(v_i)), and v̄_i → c_{i+1} (0);
- c_n → ρ_out (0).

The clusters are {v, v̄} for each main node v; every other node is a singleton cluster. A generalised tour visits exactly one node per cluster.

Chain nodes have out-arcs only to chain nodes, skip twins or ρ_out, and ρ_out has out-arcs only to main nodes. Hence every generalised tour has the form

ρ_out → (path through the chosen main nodes) → ρ_in → (chain, taking the chosen skip twins in index order) → ρ_out.

So generalised tours correspond bijectively to cycles C through ρ in G_i, with cost w(C) + π(V ∖ V(C)). This gadget also avoids a cheat. If skipped vertices were spliced into the main path, a non-metric instance could make a decoded tour cost more than the cycle that produced it. Here the main path and the chain cannot exchange arcs, so that cannot happen.

**Step 3 (Noon–Bean for 2-clusters).** For each cluster {v, v̄}:
- add the arcs v → v̄ and v̄ → v, both of weight 0;
- re-source every arc that leaves the cluster from v so that it leaves from v̄, and vice versa;
- add M = 1 + (total weight range) to every arc between different clusters.

Let q be the number of clusters, q₁ the number of singleton clusters and q₂ the number of 2-clusters, so the graph has q₁ + 2q₂ nodes. In a Hamiltonian cycle of the resulting graph G″, at most one internal arc is used per 2-cluster, because two would form a 2-cycle. So the cycle uses at least q₁ + 2q₂ − q₂ = q inter-cluster arcs, with equality iff every 2-cluster is entered once and traversed. These *canonical* cycles correspond bijectively to generalised tours: entering at v means v is visited, and entering at v̄ from c_i means v is skipped. A canonical cycle costs qM plus the real cost; every other Hamiltonian cycle costs at least (q+1)M. G″ has n″ ≤ 3n + 2 nodes and O(nr) arcs.

**Step 4 (encode).** Apply Lemma 4.1 of arXiv:2612.27184 to G″. It produces sparse CSPs with arc indicators x_e such that satisfying assignments correspond exactly to the Hamiltonian cycles of G″. Set z_v := ¬x_{c_i → v̄_i} (in a branch where Lemma 4.1 deleted that arc, x = 0) and add Φ. Each x_e gains O(1) occurrences, so the instance stays sparse. The constrained minimum is attained by the canonical image of the optimal VSD solution, which lies in the right G_i. Non-canonical cycles cost more, whether or not they satisfy Φ. Solve with (C2), or with (C3) when the weights are moderate (M adds only O(log n) bits to the bit length).

**Step 5 (time).** Lemma 4.1 gives N = O(n (log log n)² + nr) variables and 2^{o(n/σ)} instances per graph. The balancing lemma with a = 1 gives the stated time. ∎

### 3.1 Corollaries of Theorem B (each PROVED MODULO)

- **Prize-collecting TSP.** Φ: z_ρ = 1. With no root, try all n roots and also the empty tour.
- **k-TSP.** Φ: Σ z_v = k, written with group counters as in Lemma 2.4 of the paper: O(√n log n) auxiliary variables and arity O(√n log n). For "at least k", loop over k.
- **Weighted longest path.** Add a hub z with zero-weight arcs to and from every vertex, root ρ = z, π ≡ 0. For each k, impose |V(C)| = k + 1 and use weights W − w, which shifts every cycle of length k + 1 by the same constant.
- **Quota TSP with prizes of ≤ n^{1/3} bits.** Φ: Σ p_v z_v ≥ Q, written with group counters (λ = O(n^{1/3}) bits per group).
- **m-salesmen TSP.** Replace the depot by m copies with no arcs between copies, giving n + m − 1 nodes.
- **Shortest common superstring.** For a substring-free set of strings, the minimum length is Σ|s_i| minus the maximum-weight Hamiltonian path in the overlap graph (Tarhio–Ukkonen; Gallant–Maier–Storer). So it is subexponential in the number of strings.
- **1 | s_ij | C_max.** The makespan is Σ p_j plus the setup costs along the sequence, which is ATSP on n + 1 nodes.

### 3.2 Bottleneck TSP (PROVED MODULO KKN)

Binary search over the O(n²) arc weights. Each step decides Hamiltonicity of a threshold graph [KKN, Thm 1.2], deterministically in 2^{O(n (log log n)²/√log n)} time.

### 3.3 Generalised TSP

Step 3 works for clusters of any size (Noon–Bean 1993: order each cluster cyclically, re-source each leaving arc to the predecessor in the cluster cycle, add M to inter-cluster arcs). The result is ATSP on the same N nodes, so generalised TSP is subexponential in N. Subexponential time in the *number of clusters* is OPEN when clusters are large.

### 3.4 Theorem B′: orienteering

The objective is a prize (vertex-set-determined) and the constraint is the length w(C) ≤ B. Choose H as a minimum-length tour among the optimal tours. In Lemma A the exchanged cycle T ∪ R has the same vertex set (so the same prize) and is strictly shorter, so it is still feasible, which contradicts the choice of H. For encoding, the length constraint Σ w_e x_e ≤ B over the main arcs is written with group counters, which needs log W ≤ n^{1/3}. The objective is M·(number of inter-cluster arcs) + Σ p_v·[v skipped], with binary prizes, solved by (C2). So orienteering is **PROVED MODULO** for moderate lengths. With Θ(n)-bit lengths, the length constraint is a large-coefficient constraint (O1), and the problem is OPEN.

---

## 4. Theorem C: Steiner tree

**Lemma S (forest containers; PROVED MODULO C4, C5).** Let G be undirected with n vertices, perturbed distinct positive weights and a terminal set K. For 2 ≤ r ≤ n one can list, in O*(2^{O((n/r) log r)}) time, 2^{O((n/r) log r)} subgraphs, each with O(nr) edges, one of which contains a minimum Steiner tree.

*Proof.* For U ⊆ V, define 𝒮(U) as the set of forests S with V(S) = U (the non-isolated vertices) such that:
- S ∖ {e} ∈ 𝒮(V(S ∖ e)) for every e ∈ S;
- among candidates processed in increasing weight, the cut vector a_{P_S} is independent of the vectors already kept, where P_S is the partition of U into the components of S (C5).

Then:
- 𝒮 is downward closed, by the deletion condition.
- |𝒮(U)| ≤ 2^{|U|−1}.
- A forest with j edges has |U| ≤ 2j, so |𝒮_{≤ℓ}| ≤ Σ_{u≤2ℓ} C(n, u) 2^u < d^ℓ with d = O(r²) when ℓ = ⌊n/r⌋.

*Oracle.* Given S with j edges, let U = V(S). Compute 𝒮(U′) for all U′ ⊆ U by increasing size. For a fixed u ∈ U′, every candidate for 𝒮(U′) is e ∪ S″ for some edge e ∋ u inside U′ and some S″ ∈ 𝒮(U″), where U″ ∈ {U′, U′∖u, U′∖v, U′∖{u, v}}. Then run the greedy independence test. This takes 2^{O(j)} poly time.

*Canonical claim.* Let H be the minimum Steiner tree; it is unique and a tree because the perturbed weights are positive and distinct. Let S ⊆ H, R = H ∖ S and U = V(S). Every component of R meets U: otherwise that component would be a component of H, which is connected. Let Q be the partition of U induced by connectivity in R. Since H is connected, P_S ⊔ Q = {U}.

Suppose an earlier candidate T has a_{P_T}·b_Q = 1. Then P_T ⊔ Q = {U}, so T ∪ R is connected and spans V(H) ⊇ K. Its weight is w(T) + w(R) < w(H), a contradiction. So a_{P_S} is independent of the earlier vectors and S ∈ 𝒮. In particular H ∈ 𝒮. Apply (C4) and output the containers. ∎

**Euler-tour gadget (PROVED).** Fix a cyclic order e_1, …, e_{deg u} of the edges at each vertex u. Build G** with two nodes per incidence:
- a(u, i), meaning "entered u through e_i";
- b(u, i), meaning "scanning position i at u".

Its arcs are:
- a(u, i) → b(u, i+1), weight 0;
- b(u, j) → b(u, j+1), weight 0;
- b(u, j) → a(v, j′), weight w(e_j), where e_j = uv and j′ is the position of e_j at v.

Indices are taken modulo deg u. G** has 4m nodes and in- and out-degree ≤ 2.

Its VSD predicate Φ has three parts:
1. z_{a(u,i)} = z_{a(v,i′)} for each edge e_i = uv;
2. z_{b(u,j)} = OR_i z_{a(u,i)} for all j, written as an OR-tree with O(deg u) auxiliary variables of arity 3, plus binary equalities;
3. z_{b(t,1)} = 1 for each terminal t.

The root is b(t₀, 1).

*Decoding.* Let F be the set of edges whose a-nodes are chosen. A cycle through the chosen nodes enters each a(v, j′) exactly once, and only from b(u, j). So every edge of F is traversed exactly once in each direction, and the cost is 2w(F). The cycle is a single closed walk covering F, so F is connected. By part 2 of Φ, every chosen b-node forces some incident edge into F. So the cycle cannot be a cost-0 loop among the b-nodes, and every terminal lies in V(F).

*Encoding.* For a tree F, use the rotation-system Euler tour: on entering u via f_k, scan positions p_k + 1, …, p_{k+1} and leave via f_{k+1}. These scans partition the cyclic positions at u, so every b(u, ·) is visited exactly once. For a tree, the rotation walk is a single closed walk.

**Theorem C (PROVED MODULO C2/C3, C4–C6).** Minimum Steiner tree, edge- or node-weighted, is solvable in 2^{O(n (log log n)^{O(1)}/σ(n)^{1/2})} time: (log n)^{1/16} for binary weights and (log n)^{1/4} for moderate weights.

*Proof.* Apply Lemma S with parameter r. On each container graph (m′ = O(nr)), build G** (O(nr) nodes, O(nr) arcs) and run Steps 2–5 of Theorem B without Step 1, using Lemma 4.1 with r = 2. This gives N = O(nr (log log n)²), and the balancing lemma with a = 1 gives the bound. For node weights, put c(v) on both in-arcs of b(v, 1); the exchange in Lemma S keeps V(H), so the total node weight is unchanged. ∎

Classically, Steiner tree takes 3^k poly(n) (Dreyfus–Wagner) or about 2^{n−k} poly(n). The regime k, n − k = Θ(n) had no subexponential algorithm before.

**Theorem C′ (directed Steiner tree; PROVED MODULO).** Use branchings with containers keyed by (U, Z), where Z is the set of vertices of U with no in-arc in S.

*Exchange.* Let H be a minimum arborescence and S ⊆ H. If T has the same (U, Z), then T ∪ R has in-degree exactly 1 at every vertex except the root, which has in-degree 0. If it is also connected (P_T ⊔ Q = {U}), it is an arborescence: a connected graph with |V| − 1 arcs is a tree, and the in-degrees orient it away from the root. The key count gains only a factor 2^{|U|}, so d = O(r²) still holds.

*Gadget.* Charge w(e) on forward traversals and 0 on backward traversals. Add the local constraint "in-degree in F is 1 for v ∈ V(F) ∖ {root} and 0 at the root". With connectivity, this forces an arborescence. ∎

---

## 5. Theorem D: weighted k-Set Cover, Partition and Packing

**Theorem D (PROVED MODULO C1–C4, KKN).** Let 𝓕 be a family of sets of size ≤ k over [n] with weights w. Then minimum-weight cover, minimum-weight exact partition and maximum-weight packing (which includes k-dimensional matching) are solvable in:
1. 2^{O(kn log log n/√log n)} time, deterministically, if the weights have ≤ n^{1/5} bits (KKN's rate);
2. 2^{O_k(n log log n/σ_b(n)^{1/k})} time, randomised, for arbitrary binary weights: (log n)^{1/(8k)} with σ_b from (C2).

*Canonical families.* Use the perturbed weight w′(i) = 2^m((m+1)w_i + 1) − 2^{m−i}. This weight is positive and distinct on distinct subfamilies, and it orders subfamilies first by w. For each union X, let K(X) be the w′-minimum cover (respectively exact partition, or w′-maximum packing) with union X.

*Downward closure.* KKN's Claim 4.2 argument works verbatim for covers: if T ⊆ S = K(X) and T′ = K(∪T), then T′ ∪ (S ∖ T) covers X. For partitions and packings, T′ ∪ (S ∖ T) is again a partition or packing of X, because T′ covers exactly ∪T.

*Count and oracle.* The count is |𝒮_{≤ℓ}| ≤ Σ_{s≤kℓ} C(n, s) < d^ℓ with d = (6n/(kℓ))^k. The membership oracle is a subset DP over X (|X| ≤ kj), taking 2^{kj} poly time. This uses exponential space instead of KKN's polynomial space.

*Sparse solve, case 1.* Use KKN's semi-matching encoding (their Lemma 4.4), with blocks X_{p,q} over z = ⌈n^{1/4}⌉ parts.
- For a partition, constraint C′_p additionally requires every used set to be matched on all of its elements.
- For a packing, elements may be unmatched.
- Add to C′_p the λ = O(n^{1/5}) output bits y_{p,·} = Σ_{i ∈ I_p used} w_i, add one final constraint Σ_p y_p ≤ T, and binary search on T.

The added scope is z·λ = O(n^{9/20}) and the arities stay below N^{9/10}. So the KKN analysis is unchanged.

*Sparse solve, case 2.* Use one indicator x_i per set of the container, so N = O((6/k)^k n r^{k−1}) with ℓ = n/r. Write each element's OR, exactly-one or at-most-one constraint with block counters, which add O(N) auxiliary variables. The objective Σ w_i x_i is linear, so (C2) applies. The balancing lemma with a = k − 1 gives the bound. ∎

The same argument gives *rainbow perfect matching*: sets {u, v, colour} over the universe V ∪ Colours, with V covered exactly and each colour used at most once. This is subexponential in |V| + #colours.

---

## 6. Sparse weighted CSPs (PROVED MODULO C2/C3)

- **Weighted Max-Cut on m edges.** Use variables x_v and y_e with y_e = x_u ⊕ x_v, and minimise Σ w_e ȳ_e. Here N = n + m and the total scope is 3m. The running time 2^{O((n+m)/σ(n+m))} is subexponential in n iff m = o(n σ(n)).
- **Weighted Max-k-CSP.** Add one violation indicator per constraint. Subexponential iff m = o(n σ).
- **Min-cost k-colouring, fixed k, m = O(n σ^{1−ε}) edges.** Use one-hot variables. Subexponential.
- **k-Colouring decision, fixed k, any m.** Encode as k-SAT with n⌈log k⌉ variables and clauses of width 2⌈log k⌉. The OpenAI algorithm runs in (n + m)^{O_k(1)} 2^{O_k(n log log n/√log n)}, which is polynomial in the clause count. So k-Colouring is **PROVED MODULO** the OpenAI result, without using arXiv:2612.27184.

---

## 7. Obstructions

**O1 (large-coefficient constraints).** Theorem 1.1 handles a large-weight *objective*, not a large-weight *constraint*. To encode Σ a_i x_i ≤ B with L-bit coefficients in a sparse CSP there are two options:
- Aggregate into g groups. This needs g·L auxiliary bits and arity n/g + L ≤ N^{9/10}, so g ≥ N^{1/10} and the auxiliary count is at least N^{1/10}·L.
- Add carry columns. Then each x_i appears in L/β column constraints, so the total scope is nL/β.

For L = Θ(n), both fail. Meanwhile the pseudo-polynomial DP already gives 2^{o(n)} whenever L = o(n). So for Subset Sum, Knapsack, Partition and P2 || C_max, the only open window is L ≥ cn. Before the ETH refutations, ETH ruled out 2^{o(n)} in that window; that bound is now void. **OPEN**, and we consider it the most natural next target.

**O2 (order-dependent feasibility).** With time windows, deadlines or precedence constraints, an exchanged linkage T with the same endpoints and smaller *total* weight can make individual paths longer. That shifts arrival times on R and can break feasibility. The exchange property fails. Keying by per-path durations would need ℓ·log W bits of key, so the container count would no longer be below d^ℓ with d polylogarithmic. Prefix-sum constraints are also non-local in the triple hierarchy of Lemma 4.1. **OPEN** for TSPTW, sequential ordering, 1 | prec | Σ w_j C_j and 1 || Σ w_j T_j.

**O3 (dense objectives).** For Max-Cut and Max-2-CSP on m ≫ n polylog n terms, and for QAP and linear arrangement or feedback arc set, a linear objective needs one variable per interacting pair, so N = Θ(m). Containers shrink a sparse *solution space*. Here the solution is n bits and every edge still contributes to the objective, so there is nothing to shrink. No sparsification lemma is known for Max-2-SAT or Max-Cut. **OPEN**, even unweighted.

**O4 (unbounded part size).** For chromatic number and bin packing, the canonical-cover count Σ_{s≤kℓ} C(n, s) needs part size k = o(√log n) (KKN). With unbounded parts, the k-Set Cover route gives d^ℓ ≥ 2^n. Encoding a colouring directly needs n log χ bits. Row 17 of the table is the reachable part. **OPEN** in general.

**O5 (counting).** Containers keep one canonical optimal solution, and containers overlap, so solution counts are not preserved. Inclusion–exclusion over overlapping containers blows up. Theorem 1.1's bit-scaling also isolates a single optimum. Known positive cases are the parity of the number of all set covers (KKN, footnote 1) and #Hamiltonian cycles in *sparse* graphs (Tulsyan 2026, assuming #SAT algorithms). Dense #Hamiltonian cycles and #optimal tours are **OPEN**.

**O6 (Steiner forest).** For T ∪ R to be feasible, the join of partitions must connect the demand pairs, not merge everything into one block. The natural representative sets are labelled partitions, with ℓ^{Θ(ℓ)} members per vertex set. Then d = n^{Ω(1)}, and containers of size 2ℓd are useless. Several components also defeat the single-cycle encoding. **OPEN.**

**O7 (dense fixed-arity constraints with weights).** The bit-scaling method calls (C1) on K copies of the instance plus group constraints. If the base instance is a fixed-width CNF with m ≫ n clauses, the total scope is not O(N), so (C1) does not apply. The ETH-refutation algorithms tolerate polynomially many clauses, but the group constraints are not of fixed width. See the conjecture below.

*Correction (2026-12-18).* O7 is not a real obstruction for linear objectives over fixed-arity constraints. Sparsify first. A k-CNF φ on n variables satisfies sol(φ) = ∪_{i ≤ 2^{εn}} sol(ψ_i), where each ψ_i is a k-CNF with O_{k,ε}(n) clauses and the list takes 2^{εn}poly time (Impagliazzo–Paturi–Zane; Calabro–Impagliazzo–Paturi). So min_{sol(φ)} w = min_i min_{sol(ψ_i)} w. Each ψ_i is a sparse CSP, and Theorem 1.1 of arXiv:2612.27184 applies to it. Taking ε → 0 slowly gives 2^{o(n)} in total (BitScalingWeightedCSPAuditAndCoveringBound, §5.4). This covers max-weight independent set and min-weight vertex cover on dense graphs (weighted 2-SAT). It also covers min-cost k-colouring on dense graphs: use one-hot variables x_{v,c}, where every constraint is a clause of width ≤ k, so the instance is a k-CNF on kn variables. More generally it covers every weighted CSP with a linear objective over fixed-arity constraints and a fixed finite domain. Dense instances with *non-linear* objectives (Max-Cut, QAP, linear arrangement) remain blocked by O3.

---

## 8. Conjecture and open questions

**Conjecture (Theorem 2.1⁺).** Consider instances consisting of a fixed-width CNF on N variables with N^{O(1)} clauses, together with additional constraints of arity ≤ N^{9/10} and total scope O(N). Their satisfiability is decidable in 2^{o(N)} time.

*Correction (2026-12-18):* the three consequences listed below hold without the conjecture, by sparsification first (see O7). The conjecture remains open as a statement about mixed systems, but nothing in this package now depends on it.

*Consequence (originally stated as PROVED MODULO the conjecture).* §2 of arXiv:2612.27184 applies verbatim, because it uses (C1) only on such instances. This gives subexponential algorithms for:
- max-weight independent set and min-weight vertex cover in dense graphs;
- min-cost k-colouring in dense graphs;
- every weighted fixed-arity CSP with a linear objective on n variables.

It does **not** give dense Max-Cut, whose objective is not linear in the n primary variables (O3).

Open questions:
1. Is Subset Sum with Θ(n)-bit numbers solvable in 2^{o(n)} time (O1)? Does Weak ETH give any lower bound here?
2. Is there a VSD-style exchange for time windows with monotone (deadline-only) feasibility?
3. Can weighted k-Set Cover with arbitrary binary weights run at KKN's rate √log n/k, that is, can bit-scaling act on KKN's compressed semi-matching variables instead of per-set indicators?
4. Can Theorems B and C reach the KKN Hamiltonicity rate n(log log n)²/√log n for moderate weights, as TSP does by group-wise aggregation in the companion package? This would require aggregating the skip predicate and the gadget inside the KKN encoding.
5. Steiner forest and other connectivity problems with demands: is there a GF(2) representation of single-exponential rank?
6. Chromatic number in 2^{o(n)} time?

---

## 9. Effect on earlier entries in this repository

- *ProofAtlasClosingAttemptsSetCoverH10ZilberEvasiveness*, item #154 (Set Cover Conjecture): it stated that the conjecture "is equivalent to its restriction to uniformly dense instances". This is **superseded**: Koana–Kumabe–Nederlof (arXiv:2612.05927) refute the Set Cover Conjecture by sparsifying dense instances with containers. Theorem D extends their result to weighted cover, partition and packing.
- *SemiringsAndCancellationInSubexponentialTSP* and *TSPFineGrainedAndParameterisedLandscape*: we use their moderate-weight theorem (C3) and their re-balanced exponents (C2). The rates in the table are written in terms of those.

---

## 10. Credits

- A. Jabal Ameli, N. Mohrin, J. Nederlof, S. Wang, *A Subexponential-Time Algorithm for the Traveling Salesperson Problem*, arXiv:2612.27184 (Theorems 1.1, 1.2, 2.1; Lemmas 3.1, 4.1). Their main results are theirs, not ours.
- T. Koana, S. Kumabe, J. Nederlof, *Subexponential-Time Algorithms for k-Set Cover and Hamiltonicity via Containers*, arXiv:2612.05927 (container lemma, k-Set Cover, Hamiltonicity, semi-matching encoding).
- Ajaykrishnan E S, D. Lokshtanov, S. Saurabh, J. Xue, *After ETH: Directed Hamiltonicity in Subexponential Time*, arXiv:2612.06420.
- Anthropic, *A 2^{o(n)} Time Algorithm for 3-SAT* (2026); OpenAI, *The Exponential Time Hypothesis is false* (2026).
- H. L. Bodlaender, M. Cygan, S. Kratsch, J. Nederlof (rank-based approach); M. Cygan, S. Kratsch, J. Nederlof (matchings connectivity rank).
- C. E. Noon, J. C. Bean, *An efficient transformation of the generalized traveling salesman problem*, INFOR 31 (1993).
- V. Tulsyan, *Counting Hamiltonian cycles in sparse graphs in subexponential time, assuming the new #SAT algorithms* (2026).
- M. Cygan et al., *On problems as hard as CNF-SAT*, ACM Trans. Algorithms 12(3) (2016) (Set Cover Conjecture).
- Impagliazzo–Paturi–Zane (sparsification lemma); Dreyfus–Wagner (Steiner tree DP); Tarhio–Ukkonen and Gallant–Maier–Storer (superstring and overlap graph).
- Companion packages in this repository: *SemiringsAndCancellationInSubexponentialTSP*, *TSPFineGrainedAndParameterisedLandscape*.
