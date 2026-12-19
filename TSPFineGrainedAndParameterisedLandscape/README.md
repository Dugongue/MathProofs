# The fine-grained and parameterised landscape of TSP after subexponential TSP

Status: **Informal, for review.**

Crossover with A. Jabal Ameli, N. Mohrin, J. Nederlof, S. Wang, *A Subexponential-Time Algorithm for the Traveling Salesperson Problem*, arXiv:2612.27184 (Dec 2026), referred to below as **[JMNW]**. All theorems of [JMNW] are theirs; this note studies what their result changes around it.

## Summary

[JMNW] solve directed TSP with binary integer weights in randomized time 2^{O(n log log n/(log n)^{1/36})}, by reducing a weighted sparse CSP to the unweighted one (their Theorem 1.1, exponent (log N)^{1/18}) and feeding it the sparsification and tour encoding of Koana–Kumabe–Nederlof [KKN, arXiv:2612.05927]. We show four things. (1) **For weights of at most √n bits the weights cost nothing:** TSP with integer weights in [−2^{√n}, 2^{√n}] is solvable in 2^{O(n (log log n)^2/√log n)} time, the Hamiltonicity rate of [KKN]. The tour weight is aggregated group by group inside the [KKN] encoding, so the weighted CSP machinery and the refined sparsification are not needed in this range. A version that uses only lemmas stated in [JMNW] gives 2^{O(n log log n/(log n)^{1/4})}. (2) **For arbitrary binary weights, the exponents of [JMNW] are not balanced:** the same proof with t = (log N)^{1/8} gives (log N)^{1/8} in Theorem 1.1 and (log n)^{1/16} in Theorem 1.2. We also show that the representation method, as analysed there, cannot reach the unweighted √log rate. (3) **Lower bounds after ETH:** Weak ETH rules out 2^{n^{1−δ}} for Hamiltonicity and TSP, 2^{n^{1/2−δ}} for planar Hamiltonicity, and 2^{n^{1−δ}}-time constant-factor approximation for TSP(1,2). Hamiltonicity savings transfer polynomially to 3-SAT savings. (4) **Parameterised consequences:** TSP is subexponential-FPT by vertex cover and by feedback edge number. We list which ETH- and SETH-based lower bounds (2^{o(tw)}, (2+√2)^{pw}, 2^{o(√n)} planar, n^{o(cw)}) are now void and what replaces each. Space, quantum and average-case questions are treated in Sections 7–9.

## Results

| # | Statement | Status |
|---|---|---|
| B | TSP with integer weights, log W ≤ √n, in 2^{O(n (log log n)^2/√log n)} | PROVED MODULO [JMNW, Lemma 3.1], the [KKN, Lemma 5.5] encoding (structure verified against the [KKN] source), and [JMNW, Theorem 2.1]. Extends to log W ≤ c·n^{2/3} with an adder-tree threshold (Remark after the proof) |
| B0 | Same weight range, in 2^{O(n log log n/(log n)^{1/4})}, using only lemmas stated in [JMNW] | PROVED MODULO [JMNW, Lemmas 3.1, 4.1, Theorem 2.1] |
| P | Weighted sparse CSP with log W ≤ N^{2/5}/2 at the unweighted rate 2^{O(N/√log N)} | PROVED MODULO [JMNW, Theorem 2.1] |
| R | [JMNW, Theorem 1.1] holds with (log N)^{1/8}, Theorem 1.2 with (log n)^{1/16} | PROVED MODULO the lemmas of [JMNW] (parameter rebalancing) |
| R′ | With the covering bound (t+1)^{N/t} and decision queries on ≥ tN variables at rate 2^{O(n/√log n)}, no choice of t beats (log N)^{1/4}; the edge-indicator TSP pipeline cannot beat (log n)^{1/4} for general weights, even given an optimal weighted CSP solver | OBSTRUCTION (to the accounting) |
| L1 | Weak ETH ⇒ no 2^{O(n^{1−δ})} algorithm for directed/undirected Hamiltonicity, hence TSP, for any δ > 0 | PROVED MODULO sparsification lemma [CIP] |
| L2 | Hamiltonicity in 2^{n/g(n)} ⇒ 3-SAT in 2^{O(n/g(n)^{c})} (absolute c > 0) | PROVED MODULO [CIP] |
| L3 | Weak ETH ⇒ planar Hamiltonicity has no 2^{O(n^{1/2−δ})} algorithm | PROVED MODULO standard quadratic planar reduction |
| L4 | Weak ETH ⇒ ∃ε₀ > 0: no 2^{O(n^{1−δ})} (1+ε₀)-approximation for TSP(1,2) (so for metric TSP and ATSP) | PROVED MODULO quasi-linear PCP [Dinur, BS] and [PY] |
| L5 | Within the pipeline, the TSP saving is at most the sparse-CSP saving; with current engines it is √log n up to log log factors | OBSTRUCTION |
| K1 | TSP parameterised by vertex cover k: 2^{O(k log log k/(log k)^{1/16})} poly; 2^{O(k (log log k)^2/√log k)} poly when log W ≤ √k | PROVED MODULO R, B |
| K2 | TSP parameterised by feedback edge number k: same bounds (the second when log(nW) ≤ √k) | PROVED MODULO R, B |
| K3 | Void: ETH 2^{o(tw)}, 2^{o(√n)} planar, 2^{o(n^{1−1/d})} Euclidean, n^{o(cw)} lower bounds; SETH (2+√2)^{pw}, (1+√2)^{ctw}. Surviving: Weak-ETH forms, W[1]-hardness by clique-width, unconditional rank bounds for DP | PROVED (bookkeeping) |
| S | TSP with log W ≤ √n in 2^{o(n)} time and polynomial space, if Theorem 2.1 and container enumeration run in polynomial space | CONDITIONAL |
| Q | QETH and the k-SAT form of QSETH are false; quantum search over the outer enumeration improves only the constant in the exponent | PROVED MODULO the ETH refutation |
| — | 2^{o(tw)} poly(n) TSP; 2^{o(√n)} planar TSP; general-weight TSP at √log rate | OPEN |

Notation. O* hides poly(n, log W). "Sparse CSP" is as in [JMNW]: N Boolean variables, constraints of arity ≤ N^{9/10}, total scope O(N), each constraint evaluable in N^{O(1)} time. The **saving** of an algorithm with running time 2^{n/g(n)} is g. All logarithms are base 2.

Cited inputs, used as theorems:
- **ETH is false** (OpenAI, *The Exponential Time Hypothesis is false*, 2026-10-25: deterministic #k-SAT in (n+m)^{O_k(1)} 2^{O_k(n log log n/√log n)}, polynomial space; Anthropic, hexagon:2610.00577, cited in [JMNW] as [2]). Consequently SETH and NSETH are false (Section 6).
- **[JMNW, Theorem 2.1]** (reformulation of the refutations, following [KKN, Theorem 2.2]): a sparse CSP on n variables is decidable in 2^{O(n/√log n)} time.
- **Weak ETH**: for every δ > 0, 3-SAT on n variables has no 2^{O(n^{1−δ})}-time algorithm. This is not refuted and is used here as a named hypothesis.

---

## 1. Theorem B: moderate weights at the Hamiltonicity rate

### 1.1 Ingredient: weighted sparse CSP with moderate weights (Proposition P)

**Proposition P.** Let I be a sparse CSP on N variables with weights w_i ∈ {0,…,W}, where λ := ⌈log(NW+1)⌉ ≤ N^{2/5}. A minimum-weight satisfying assignment can be found in O*(2^{O(N/√log N)}) time with O(λ + N) calls to the decision algorithm of [JMNW, Theorem 2.1].

*Proof.* This is the construction of [JMNW, Lemma 2.4] without the modulus. Partition [N] into at most ⌈√N⌉ groups B of size at most ⌈√N⌉. For each B add λ variables y_{B,0..λ−1} and a constraint Σ_{i∈B} w_i x_i = Σ_r 2^r y_{B,r} (exact, since the left side is < 2^λ). For a threshold T add one constraint Σ_B Σ_r 2^r y_{B,r} ≤ T. The new instance I_T has N + O(√N λ) ≤ N + O(N^{9/10}) variables. Group constraints have arity √N + λ. The threshold constraint has arity O(√N λ) ≤ N^{9/10}. The added scope is O(N + √N λ) = O(N), and every constraint is evaluable in poly(N, log W) time. Satisfying assignments of I_T restrict bijectively to satisfying assignments of I of weight ≤ T. Binary search on T ∈ [0, NW] uses λ + 1 decisions. Fixing the original variables one at a time on I_{OPT} uses N more. Each decision costs 2^{O(N/√log N)}. ∎

[JMNW] remark after Lemma 2.2 that an easy extension of Theorem 2.1 handles weight ranges of size O(N). Proposition P records that the same encoding handles weights of up to N^{2/5}/2 bits. The bit-scaling and additive-combinatorics machinery of [JMNW] is needed only above that.

### 1.2 Theorem B0 (black-box version)

**Theorem B0.** Directed TSP on n vertices with integer weights of absolute value ≤ W, log W ≤ n^{2/5}/4, is solvable in O*(2^{O(n log log n/(log n)^{1/4})}) time (deterministic if the cited lemmas are).

*Proof.* Shift weights to be non-negative (≤ 2W; every tour has n edges). Apply [JMNW, Lemma 3.1] with r := ⌈(log n)^{1/4}⌉. This gives 2^{O((n/r) log r)} subgraphs with O(nr) edges, one of which contains a minimum-weight tour. To each, apply [JMNW, Lemma 4.1], which gives 2^{O(nr/log³ n + n^{2/3} log² n)} weighted sparse CSPs on N = O(n (log log n)^2 + nr) = O(nr) variables, with edge-indicator weights ≤ 2W, whose satisfying assignments describe tours of equal weight. Here log(N·2W) ≤ N^{2/5}. Proposition P solves each in 2^{O(nr/√log n)}. The total exponent is O((n/r) log r + nr/√log n + nr/log³ n + n^{2/3} log² n) = O(n log log n/(log n)^{1/4}). ∎

### 1.3 Theorem B

**Theorem B.** Directed TSP on n vertices with integer weights of absolute value ≤ W, log W ≤ √n, is solvable in O*(2^{O(n (log log n)^2/√log n)}) time. This matches the Hamiltonicity bound of [KKN].

*What we use from [KKN, Lemma 5.5], as recalled in [JMNW, §4] (proof of Lemma 4.1).* After guessing the tour's out-edge at every vertex of out-degree > Δ := ⌈log⁴ n⌉ (2^{O(m log n/Δ)} branches for m edges) and guessing block counts (2^{O(n^{2/3} log² n)} guesses), one obtains sparse CSPs on N₀ = O(n (log log n)^2) variables with the following properties.
- (E1) Satisfying assignments encode exactly the Hamiltonian cycles of the branch, and every Hamiltonian cycle is encoded in some instance.
- (E2) The vertices are partitioned into groups Q_1,…,Q_z with |Q_h| ≤ ⌈n^{2/3}⌉, and each group has a visit constraint C′_h of scope O(n^{2/3} log² n).
- (E3) From the variables in the scope of C′_h (plus the root block, O(log n) variables, for the group of the start vertex v₀) one can compute in polynomial time the set of tour edges whose head lies in Q_h. [JMNW] use exactly this in the proof of Lemma 4.1.

We also use z = O(n^{1/3}). This is stated explicitly in [KKN] §5 ("Partition V(G) into z = O(n^{1/3}) groups"), and (E3) holds there as well. *(Both were flagged in the first version; both are now verified against the source. See "Doubtful or unverified steps".)*

*Remark (relaxed hypothesis).* With z = O(n^{1/3}), the construction adds only zλ = O(n^{1/3} λ) auxiliary variables. If the single threshold constraint D_T is replaced by a binary adder tree over the z group sums (each node constraint of arity O(λ)), the hypothesis log W ≤ √n relaxes to log W ≤ c·n^{2/3} for a suitable constant c, with the same conclusion. This observation is from [BitScalingWeightedCSPAuditAndCoveringBound](../BitScalingWeightedCSPAuditAndCoveringBound/), §6.

*Proof.* Shift the weights to w′ ≥ 0, w′ ≤ 2W. Apply [JMNW, Lemma 3.1] with r := ⌈log² n⌉. This gives q ≤ 2^{O(n log log n/log² n)} subgraphs with O(n log² n) edges, one containing a minimum-weight tour. In each subgraph perform the [KKN] out-degree branching: m = O(n log² n), so there are 2^{O(n/log n)} branches. In each branch take the [KKN] instances J (E1–E3).

Put λ := ⌈log(2nW+1)⌉ ≤ √n + O(log n). For every group h add variables y_{h,0},…,y_{h,λ−1} and replace C′_h by

  C″_h := C′_h ∧ [ Σ_r 2^r y_{h,r} = Σ { w′(e) : e a tour edge with head in Q_h } ],

which is computable from the scope of C′_h by (E3), with the weight table hard-wired. For a threshold T add

  D_T := [ Σ_h Σ_r 2^r y_{h,r} ≤ T ].

Every tour edge has exactly one head, so Σ_h (group sum) = w′(tour). Hence the satisfying assignments of J_T := J + {C″_h} + D_T are exactly the encodings (E1) of tours of w′-weight ≤ T, each extended uniquely by the y-values. No edge indicators are used. In particular the in-degree branching of [JMNW, Lemma 4.1], which is there only to bound the indicator scope, is not needed.

Sparsity. Variables: N := N₀ + zλ = O(n (log log n)^2 + n^{1/3}·√n) = O(n (log log n)^2). Pad with unconstrained dummy variables if needed so that N ≥ n. Arity of C″_h: O(n^{2/3} log² n) + O(log n) + λ ≤ N^{9/10}. Arity of D_T: zλ = O(n^{5/6}) ≤ N^{9/10}. Total scope: O(N₀) + 2zλ = O(N). All constraints are polynomial-time.

Algorithm. For each listed instance J, binary search over T ∈ [0, 2nW] for the least T with J_T satisfiable, using [JMNW, Theorem 2.1]. Take the minimum over all instances, recover an assignment by self-reduction (N + 1 decisions), decode the tour (E1) and subtract the shift. By (E1) and [JMNW, Lemma 3.1](iii), some instance encodes a minimum-weight tour of G, and no instance encodes a non-tour. So the output is optimal, or "no Hamiltonian cycle" if every J is unsatisfiable.

Time. The number of instances is 2^{O(n log log n/log² n + n/log n + n^{2/3} log² n)} = 2^{O(n/log n)}. Each instance needs O(λ + N) decisions of cost 2^{O(N/√log N)} = 2^{O(n (log log n)^2/√log n)}, which dominates. ∎

**Remarks.**
1. *Derandomisation in this range.* [JMNW] obtain a deterministic algorithm only with saving √(log^{(4)} n/log^{(5)} n), and that only in their AI-disclosure note. Theorem B is deterministic whenever [JMNW, Lemma 3.1] (containers plus the representative sets of Bodlaender–Cygan–Kratsch–Nederlof), the [KKN] encoding and Theorem 2.1 are. OpenAI's counter is deterministic. We have not checked the other two line by line.
2. *Why [JMNW] need more.* For log W ≫ n^{2/3} the group sums need too many bits, so the linear-objective route (edge indicators plus Theorem 1.1) is unavoidable with present tools. Bit-scaling in chunks of s bits does not help: each chunk still needs the represent/compress step to restrict to near-optimal solutions, at the same cost.
3. *Corollary (fine-grained transfer).* Let g be nondecreasing with g(n) ≤ log n/(log log n)^3. If sparse CSPs are decidable in 2^{O(n/g(n))}, then Hamiltonicity and TSP with log W ≤ √n are solvable in 2^{O(n (log log n)^2/g(n))}. The overhead 2^{O(n/log n)} is dominated.

---

## 2. Theorem R: rebalancing the exponents of [JMNW]

**Theorem R.** [JMNW, Theorem 1.1] holds with running time O*(2^{O(N log log N/(log N)^{1/8})}), and [JMNW, Theorem 1.2] holds with O*(2^{O(n log log n/(log n)^{1/16})}).

*Proof.* We keep every lemma of [JMNW] and change only the parameter t (with K = t²). Their proofs give the following costs before substituting √log N = Θ(t^9):
- membership instances (Lemma 2.4) have O(KN) = O(Nt²) variables, so each decision costs 2^{O(Nt²/√log N)};
- `represent` (Lemma 2.5) costs O*(2^{O(N(log t)/t + nt/√log n)}) on an n-variable input with n = O(Nt²). Its sampler builds t copies of the input, giving Θ(nt) = Θ(Nt³) variables;
- `compress` (Lemma 2.6) costs O*((|D|+1)·2^{O(N(log t)/t + KN/√log N)});
- every other use of t needs only t ≤ (log N)^{O(1)} (arities t + ⌈log(t+1)⌉ and O(K + √N log N), modulus P = 2KN + N + 1, failure bound b).

So the total is O*(2^{O(N (log t)/t + N t³/√log N)}). With t := ⌈(log N)^{1/8}⌉ both terms are O(N log log N/(log N)^{1/8}).

For TSP, rerun the proof of [JMNW, Theorem 1.2] with r := ⌈(log n)^{1/16}⌉. The instance count is 2^{O((n/r) log r + nr/log³ n + n^{2/3} log² n)}. Each instance has N = O(nr) variables (since (log log n)² = O(r)) and costs 2^{O(nr log log n/(log n)^{1/8})}. Both exponents are O(n log log n/(log n)^{1/16}). ∎

The choice t = (log N)^{1/18} in [JMNW] follows from setting √log N = Θ(t^9), which leaves slack. The improvement is pure bookkeeping, but it changes the stated exponent.

**Obstruction R′ (limits of the accounting).**
(a) Suppose the coverage bound stays M/|(t−1)E| ≤ (t+1)^{N/t} (from the Gyarmati–Matolcsi–Ruzsa inequality), so the sample and output counts are ≥ 2^{Θ(N log t/t)} in the analysis. Suppose also that every decision query encoding a t-fold sum has ≥ t·N variables and is answered at rate 2^{O(n/√log n)}. Then the exponent is at least min_t max(N log t/t, N t/√log N) = Θ(N log log N/(log N)^{1/4}). With the actual query size Nt³ it is Θ(N log log N/(log N)^{1/8}). So the representation method, as analysed, cannot reach the unweighted rate N/√log N: that would need t ≥ √log N, and then the queries alone cost 2^{Ω(N)}.
(b) The TSP pipeline of [JMNW] needs one CSP variable per edge, so N ≥ nr, and its sparsification bound gives 2^{Θ((n/r) log r)} instances. Even if a weighted sparse CSP solver ran at the unweighted rate, the exponent would be min_r max((n/r) log r, nr/√log n) = Θ(n log log n/(log n)^{1/4}). Reaching the √log rate for general weights therefore needs an encoding of the objective with o(n·r) variables. Theorem B does this for log W ≤ √n.

These are limits of the stated analysis, not lower bounds for TSP. In particular we do not claim the covering count (t+1)^{N/t} is tight: for E = {0,1}^N a single vector (1,…,1) ∈ tE represents all of E.

---

## 3. Lower bounds that survive the refutation of ETH

Every "no 2^{o(n)} unless ETH fails" statement for TSP or Hamiltonicity is now void, and so is the 2^{o(tw)} bound derived from it. Here is what replaces them.

**Lemma (linear reduction).** A 3-CNF with n variables and m clauses reduces in polynomial time to directed Hamiltonicity on O(n + m) vertices. Each variable gets a two-way path with 2·occ(x) + O(1) vertices, and each clause vertex is attached to the slots of its literals. Undirected Hamiltonicity follows with a further factor 3.

**Theorem L2 (saving transfer).** Let g be nondecreasing, 1 ≤ g(n) ≤ n. If directed Hamiltonicity on n vertices is solvable in 2^{n/g(n)}, then 3-SAT is solvable in 2^{O(n/g(n)^{1/(C+1)})}, where C is the absolute constant in the sparsification lemma for 3-CNF.

*Proof.* By the sparsification lemma of Impagliazzo–Paturi–Zane, in the quantitative form of Calabro–Impagliazzo–Paturi [CIP], for every ε ∈ (0,1) a 3-CNF on n variables is a disjunction of ≤ 2^{εn} 3-CNFs, each with ≤ ε^{−C} n clauses, computable in 2^{εn} poly(n) time. Reduce each to Hamiltonicity on N = O(ε^{−C} n) vertices. Since g is nondecreasing and N ≥ n, the time is 2^{εn} · 2^{O(ε^{−C} n/g(n))}. Take ε := g(n)^{−1/(C+1)}. ∎

**Theorem L1 (Weak ETH).** Assume Weak ETH. Then for every δ > 0, directed and undirected Hamiltonicity (hence TSP, even with weights in {1, 2}) have no 2^{O(n^{1−δ})}-time algorithm.

*Proof.* Apply L2 with g(n) = n^{δ}/O(1). This gives 3-SAT in 2^{O(n^{1−δ/(C+1)})}, contradicting Weak ETH. ∎

So the shape 2^{n/g(n)} with g subpolynomial is forced under Weak ETH. The open window for the saving of TSP is between √log n/(log log n)^2 (Theorem B, small weights) or (log n)^{1/16}/log log n (Theorem R, general weights) and n^{o(1)}.

**Corollary (polylog transfer).** If 3-SAT has no 2^{n/(log n)^{a}} algorithm, then Hamiltonicity has no 2^{n/(log n)^{a(C+1)}} algorithm. For 3-SAT restricted to m = O(n) clauses the transfer is lossless: no 2^{n/(log n)^a} for linear-size 3-SAT implies no 2^{O(n/(log n)^{a})} for Hamiltonicity.

**Theorem L3 (planar).** Assume Weak ETH. Then planar Hamiltonicity has no 2^{O(n^{1/2−δ})}-time algorithm, for any δ > 0.

*Proof.* There is a standard polynomial reduction from 3-SAT with n variables and m clauses to planar Hamiltonicity with O((n+m)²) vertices: draw the incidence graph, then place crossover gadgets (Lichtenstein; Garey–Johnson–Tarjan; see Cygan et al., *Parameterized Algorithms*, Ch. 14, where it gives the ETH bound 2^{Ω(√n)}). Sparsify with ε = n^{−η}, which gives 2^{n^{1−η}} formulas with m ≤ n^{1+Cη}, and so planar instances on N = O(n^{2+2Cη}) vertices. A 2^{O(N^{1/2−δ})} algorithm gives 3-SAT in 2^{n^{1−η}} + 2^{O(n^{(2+2Cη)(1/2−δ)})}. For η < δ/(2C+1) both exponents are n^{1−Ω(1)}, contradicting Weak ETH. ∎

**Obstruction L5 (the pipeline cannot beat its CSP engine).** Every instance produced by the [JMNW]/[KKN] pipeline has N ≥ n variables. So with a sparse-CSP solver of saving g, the pipeline's TSP saving is at most g(N) ≤ g(n polylog n). The ETH-refuting counters have saving exactly √log n within their frameworks as specified. We proved this tightness in an earlier note (SubexponentialCountingEngineInGeneralForm in the same collection, a written proof not independently audited). So under the present engines, Theorem B is optimal for the pipeline up to the (log log n)² factor, and Hamiltonicity is no exception. To push the saving of TSP or Hamiltonicity beyond √log n, one must either improve the sparse-CSP engine itself or abandon the reduction to CSP.

The window between saving √log n (achieved) and n^{δ} (excluded under Weak ETH) has no known conditional barrier. A barrier at saving (log n)^{a} would follow, by the corollary above, from a 3-SAT hypothesis at saving (log n)^{a/(C+1)}. We know of no such hypothesis that has been proposed.

---

## 4. Fine-grained relations between Hamiltonicity, TSP and weighted CSP

Write s_X for the best saving of problem X: unweighted sparse CSP (CSP), weighted sparse CSP with log W ≤ N^{2/5}/2 (wCSP_small), general weighted sparse CSP (wCSP), Hamiltonicity (HAM), TSP with log W ≤ √n (TSP_small), general TSP (TSP), and 3-SAT.

- s_wCSP_small ≥ s_CSP (Proposition P), and s_wCSP ≥ s_CSP^{1/4}/log log, up to the accounting of Theorem R (exponent 1/4 in the saving: N t³/√log N balanced against N log t/t).
- s_TSP_small ≥ s_CSP/(log log n)² (Theorem B, Remark 3), and s_TSP ≥ s_CSP^{1/8}/log log n (Theorem R with a general engine).
- s_HAM ≥ s_TSP_small ≥ s_TSP trivially (unit weights).
- s_3SAT ≥ s_HAM^{1/(C+1)} (Theorem L2).
- s_CSP ≥ s_3SAT is **not known**. A sparse CSP with polynomial-time constraints of arity up to N^{9/10} does not reduce to 3-SAT with linear variable blow-up (Tseitin adds a variable per gate). The ETH-refutation algorithms reach sparse CSP directly ([KKN, Theorem 2.2]).

So at the current state Hamiltonicity and small-weight TSP are equivalent to sparse CSP in saving, up to log log factors. General TSP lags by the eighth root, and that gap is the only place where weights are known to matter. Whether general TSP can be brought to s_HAM is open (Question 1).

---

## 5. Parameterised TSP

**Theorem K1 (vertex cover).** TSP on a (directed) graph G whose underlying undirected graph has a vertex cover of size k is solvable in O*(2^{O(k log log k/(log k)^{1/16})}), and in O*(2^{O(k (log log k)^2/√log k)}) when log W ≤ √k.

*Proof.* Let X be a vertex cover, |X| = k, and I = V∖X an independent set. On a Hamiltonian cycle every vertex of I is immediately preceded by a vertex of X, and distinct vertices of I have distinct predecessors. So |I| ≤ k, and if n > 2k there is no tour. Otherwise n ≤ 2k, and we apply Theorem R or Theorem B. No cover needs to be computed: the algorithm only checks n ≤ 2k. ∎

Previously the best bound was 2^{O(k)} (Held–Karp on ≤ 2k vertices), with a matching ETH lower bound that is now void. Under Weak ETH there is no 2^{O(k^{1−δ})} poly(n) algorithm, since k ≤ n (L1).

**Theorem K2 (feedback edge number).** TSP on an undirected graph with feedback edge number k (m = n − 1 + k, connected) is solvable within the bounds of K1.

*Proof.* Vertices of degree ≤ 1 rule out a tour. Every degree-2 vertex forces both its edges, so maximal paths through degree-2 vertices are forced chains. In a graph of minimum degree 2 with cyclomatic number m − n + 1 = k there are ≤ 2k vertices of degree ≥ 3 and ≤ 3k chains (if there are none, G is a cycle). Replace each chain by a single middle vertex joined to its two ends, with the chain weight put on one of the two edges. The middle vertex has degree 2, so every tour uses both of its edges, exactly as it used the whole chain. A vertex incident to ≥ 3 chains rules out a tour. The kernel is a simple graph on ≤ 5k vertices with weights ≤ nW, and Theorem R/B apply. ∎

**What is void, and what replaces it (K3).**

| Lower bound | Source hypothesis | Now | Replacement |
|---|---|---|---|
| no 2^{o(n)} TSP / Hamiltonicity | ETH | void (refuted by [JMNW], [KKN], and E S–Lokshtanov–Saurabh–Xue arXiv:2612.06420) | no 2^{n^{1−δ}} under Weak ETH (L1) |
| no (2−ε)^n TSP (the Bellman–Held–Karp barrier) | open question | resolved by [JMNW] | — |
| no 2^{o(tw)} n^{O(1)}, 2^{o(pw)} | ETH (via tw ≤ n) | void | no 2^{tw^{1−δ}} n^{O(1)} under Weak ETH |
| no (2+√2−ε)^{pw} Hamiltonicity (Cygan–Kratsch–Nederlof) | SETH | void (SETH false) | the unconditional GF(2)-rank lower bound of the matchings connectivity matrix survives: rank-based DP over path decompositions needs 2^{Ω(pw)} states |
| no (1+√2−ε)^{ctw} Hamiltonicity by cutwidth | SETH | void | none known beyond Weak ETH |
| no 2^{o(√n)} planar Hamiltonicity / TSP | ETH | void | no 2^{n^{1/2−δ}} under Weak ETH (L3) |
| no 2^{o(n^{1−1/d})} Euclidean TSP in R^d (de Berg–Bodlaender–Kisfaludi-Bak–Kolay) | ETH | void | a Weak-ETH form needs the size of their reduction; not claimed here |
| no f(k) n^{o(cw)} Hamiltonicity by clique-width (Fomin–Golovach–Lokshtanov–Saurabh) | ETH | void as stated | W[1]-hardness survives, since FPT vs W[1] is open. A bound n^{o(k)} holds under the Clique hypothesis ("no f(k) n^{o(k)} for Multicoloured Clique", untouched by ETH being false) for any parameter-linear reduction from Multicoloured Clique |

**Open (treewidth).** Is TSP solvable in 2^{o(tw)} n^{O(1)}? All present subexponential routes count *variables*. Tree-decomposition DP has n/tw bags, each with 2^{Θ(tw)} states, and the rank bound above shows that any DP over the decomposition must keep 2^{Ω(pw)} states. A positive answer therefore has to avoid table DP, just as [JMNW] avoid Held–Karp. The same question is open for planar TSP at 2^{o(√n)}.

---

## 6. Approximation

Exact TSP in 2^{o(n)} makes every subexponential approximation scheme trivial. The meaningful question is the time–ratio trade-off below the inapproximability thresholds.

**Gap-ETH is false.** An exact 3-SAT algorithm in 2^{o(n)} decides the gap problem. So every Gap-ETH-based subexponential inapproximability bound is void as stated. NSETH is false too: for each fixed k, deterministic k-SAT in 2^{o(n)} gives k-TAUT in co-nondeterministic 2^{o(n)}.

**Theorem L4.** Assume Weak ETH. There is an absolute ε₀ > 0 such that, for every δ > 0, no 2^{O(n^{1−δ})}-time algorithm approximates TSP(1,2) (distances 1 and 2) within 1 + ε₀. The same holds for metric TSP and ATSP, which contain TSP(1,2).

*Proof.* Sparsify a 3-CNF with ε = n^{−η}, giving 2^{n^{1−η}} formulas of size m ≤ n^{1+Cη}. Apply a PCP of quasi-linear size: Dinur's gap amplification combined with Ben-Sasson–Sudan gives a 3-CNF of size m·polylog m that is satisfiable or at most (1−ε₁)-satisfiable. Apply the expander-based occurrence reduction, which has linear size. Then apply the linear-size L-reduction of Papadimitriou–Yannakakis from bounded-occurrence Max-3SAT to TSP(1,2). This gives instances on N = n^{1+Cη} polylog n vertices whose optimum separates the two cases by a factor 1 + ε₀. A 2^{O(N^{1−δ})} (1+ε₀)-approximation would decide 3-SAT in 2^{n^{1−η}} + 2^{O(n^{(1+Cη)(1−δ)} polylog n)}, which is 2^{n^{1−Ω(1)}} for η < δ/(2C). ∎

Positive side: ATSP has polynomial-time constant-factor approximation (Svensson–Tarnawski–Végh; Traub–Vygen), and Euclidean TSP has a PTAS (Arora). So for ATSP, factors between the hardness constant and the polynomial-time constant can be had in polynomial time, and below the hardness threshold no faster than 2^{n^{1−o(1)}} under Weak ETH. Exactness costs 2^{Õ(n/(log n)^{1/16})} by Theorem R. Nothing in [JMNW] gives an approximation trade-off finer than exactness. Running fewer bit-scaling rounds does not reduce the per-round cost.

---

## 7. Space

- **[JMNW] as analysed uses subexponential space.** The families A′_j and D are stored explicitly, with |A′_j| up to 2^{O(N log t/t)}.
- **Theorem S (conditional).** Suppose (i) the decision algorithm of [JMNW, Theorem 2.1] runs in polynomial space, and (ii) the container enumeration of [KKN, Lemma 3.1] (and with it [JMNW, Lemma 3.1]) can be run as a polynomial-space enumeration. Then TSP with log W ≤ √n is solvable in 2^{O(n (log log n)^2/√log n)} time and polynomial space. *Proof.* The algorithm of Theorem B is a loop over instances that are generated one at a time and decided independently, with binary search and self-reduction on top. Apart from (i) and (ii) it stores only the current instance and the best value. ∎
OpenAI's #k-SAT counter is polynomial-space, which supports (i). Whether the sparse-CSP reformulation of [KKN, Theorem 2.2] preserves this, and whether the container lemma enumerates in polynomial space, we have not checked. For comparison, polynomial-space Hamiltonicity was previously O*(2^n) (inclusion–exclusion: Karp; Kohn–Gottlieb–Kohn; Bax), and polynomial-space TSP with binary weights was O*(4^n n^{log n}) (Gurevich–Shelah).
- **Open.** Is there a polynomial-space 2^{o(n)} algorithm for TSP with arbitrary binary weights? The bit-scaling method needs a representation of the near-optimal set A_j between rounds, and we see no way to regenerate it on demand.

## 8. Quantum

- QETH (no quantum 2^{o(n)} 3-SAT) and the k-SAT form of QSETH (Buhrman–Patro–Speelman: for every ε some k-SAT has no quantum 2^{(1/2−ε)n} algorithm) are false, because classical algorithms are quantum algorithms.
- Dürr–Høyer minimum finding over the outer enumeration (sparsified subgraphs × branches × block guesses) replaces its count Q by √Q. In Theorems B and R the outer count is already balanced against or dominated by the per-instance cost, so the saving changes by at most a constant factor. Quantum speed-ups for the exponential DP (Ambainis–Balodis–Iraids–Kokainis–Prūsis–Vihrovs, O*(1.728^n) for TSP) are now beaten classically.
- Under a quantum Weak ETH (no quantum 2^{n^{1−δ}} 3-SAT), L1 transfers verbatim to quantum algorithms.

## 9. Average case

We have no new statement. Theorem B and Theorem R are worst-case bounds and hold for every input distribution. The relevant open problems (for example, polynomial expected time for ATSP with i.i.d. uniform weights) are untouched by [JMNW].

---

## Effect on earlier notes in this collection

- *SubexponentialCountingEngineInGeneralForm* (√log n tightness of both ETH-refuting frameworks as specified): it gains a consequence, Obstruction L5, which says the TSP/Hamiltonicity pipeline cannot beat √log n while it runs on these engines. No correction is needed.
- *LimitsOfTheETHRefutingCounterForLowerBounds*, *WireCountLowerBoundsFromTensorContraction*: unchanged. Theorem B adds nothing for circuit lower bounds, because it is a reduction to the same engine.
- *WordEquationParameterisedLandscape*: unchanged. Its pattern of replacing ETH by a named hypothesis (PSI there; Weak ETH and the Clique hypothesis here) is reused.

## Open questions

1. Can general binary-weight TSP reach the Hamiltonicity saving √log n/polyloglog? By R′(b) this needs an encoding of the objective with o(nr) variables for log W ≫ n^{2/3}, or a weight reduction that preserves the optimum with √n-bit weights. Frank–Tardos gives poly(m) bits only.
2. Does the representation method admit decision queries of size O(tN), which would give (log N)^{1/4} by R′(a), or a better covering bound than (t+1)^{N/t}?
3. Can s_CSP be bounded by a polynomial in s_3SAT, making the four problems (3-SAT, sparse CSP, Hamiltonicity, small-weight TSP) polynomially equivalent in saving?
4. Is TSP solvable in 2^{o(tw)} n^{O(1)}? Is planar TSP solvable in 2^{o(√n)}?
5. Polynomial-space 2^{o(n)} TSP: verify hypotheses (i) and (ii) of Theorem S, and treat general weights.
6. Is there a natural hypothesis at saving (log n)^{a} for 3-SAT that would give a matching barrier for TSP between √log n and n^{o(1)}?
7. A Weak-ETH lower bound 2^{n^{1−1/d−δ}} for Euclidean TSP in R^d: check the size of the de Berg–Bodlaender–Kisfaludi-Bak–Kolay reduction.

## Doubtful or unverified steps (flagged)

- *Resolved (2026-12-18).* Theorem B used two facts about the [KKN] encoding, (E3) and z = O(n^{1/3}). Both are now checked against the [KKN] source (§5, encoding of a tour). The source partitions V(G) into z = O(n^{1/3}) groups Q_1, …, Q_z of size at most n^{2/3}. For (E3): the visit constraint C′_h has the level-(d−1) triple sets Y^{mid}_{d−1,h} and Y^{last}_{d−1,h} in its scope. A level-(d−1) triple (u, v, w) stands for the tour edges (u, v) and (v, w), so the tour edges with head in Q_h are exactly the first edges of triples in Y^{mid}_{d−1,h} and the second edges of triples in Y^{last}_{d−1,h}. The closing edge into v₀ is fixed separately, as in the proof of Theorem B.
- *Resolved (2026-12-18).* The whole of [JMNW, §2] has been audited, and no gap was found ([BitScalingWeightedCSPAuditAndCoveringBound](../BitScalingWeightedCSPAuditAndCoveringBound/), result 1). That package also notes that the balance in Theorem R only needs t⁴ ≤ √log N.
- Determinism claims rest on the cited components being deterministic as stated.

## Credits

- A. Jabal Ameli, N. Mohrin, J. Nederlof, S. Wang, arXiv:2612.27184 (main source; Theorems 1.1, 1.2, 2.1, Lemmas 2.2–2.6, 3.1, 4.1).
- T. Koana, S. Kumabe, J. Nederlof, *Subexponential-time algorithms for k-Set Cover and Hamiltonicity via containers*, arXiv:2612.05927 (sparsification, Lemma 5.5 encoding, Hamiltonicity in 2^{O(n (log log n)^2/√log n)}).
- Ajaykrishnan E S, D. Lokshtanov, S. Saurabh, J. Xue, *After ETH: Directed Hamiltonicity in subexponential time*, arXiv:2612.06420.
- OpenAI, *The Exponential Time Hypothesis is False* (Oct 2026); Anthropic, hexagon:2610.00577.
- R. Impagliazzo, R. Paturi, F. Zane (sparsification, JCSS 2001); C. Calabro, R. Impagliazzo, R. Paturi (CCC 2006, quantitative sparsification).
- K. Gyarmati, M. Matolcsi, I. Ruzsa (Combinatorica 2010).
- H. Bodlaender, M. Cygan, S. Kratsch, J. Nederlof (Inf. Comput. 2015); M. Cygan, S. Kratsch, J. Nederlof (JACM 2018, bases of perfect matchings); F. Fomin, P. Golovach, D. Lokshtanov, S. Saurabh (clique-width); M. Cygan et al., *Parameterized Algorithms* (2015).
- D. Lichtenstein (planar formulae, 1982); M. Garey, D. Johnson, R. Tarjan (planar Hamiltonicity, 1976).
- M. de Berg, H. Bodlaender, S. Kisfaludi-Bak, S. Kolay (Euclidean TSP, 2018).
- I. Dinur (JACM 2007); E. Ben-Sasson, M. Sudan (2005); C. Papadimitriou, M. Yannakakis (TSP(1,2), 1993); O. Svensson, J. Tarnawski, L. Végh (2018); V. Traub, J. Vygen; S. Arora (1998).
- R. Bellman (1962); M. Held, R. Karp (1962); Y. Gurevich, S. Shelah (1987); R. Karp (1982); S. Kohn, A. Gottlieb, M. Kohn (1977); E. Bax (1993).
- A. Ambainis, K. Balodis, J. Iraids, M. Kokainis, K. Prūsis, J. Vihrovs (SODA 2019); C. Dürr, P. Høyer (1996); H. Buhrman, S. Patro, F. Speelman (QSETH, 2021).
- A. Frank, É. Tardos (Combinatorica 1987).
