# The Weak-ETH class and the counting barriers after subexponential TSP

**Status: Informal, for review.**

This package works out which lower bounds survive around subexponential TSP. It builds on A. Jabal Ameli, N. Mohrin, J. Nederlof and S. Wang, *A Subexponential-Time Algorithm for the Traveling Salesperson Problem*, arXiv:2612.27184, cited as [JMNW], and on T. Koana, S. Kumabe and J. Nederlof, *Subexponential-Time Algorithms for k-Set Cover and Hamiltonicity via Containers*, arXiv:2612.05927, cited as [KKN]. Cited results used as theorems: the refutations of ETH by OpenAI (October 2026, deterministic #k-SAT in 2^{O_k(n log log n/√log n)}) and by Anthropic (2026). These make ETH, SETH and NSETH false. KKN make the Set Cover Conjecture false. We also cite VP ≠ VNP (2026) and dc(perm) = Ω(n³) (2026). Weak ETH is open and is used only as a named hypothesis: for every δ > 0, 3-SAT on n variables has no 2^{O(n^{1−δ})}-time algorithm.

**Summary.** After ETH, the lower bounds that survive for TSP fall into two kinds. Polynomial-scale bounds hold under Weak ETH. Unconditional barriers hold for the "sparsify, then solve a CSP" method. Our main theorem shows the polynomial scale behaves well. Weak ETH for 3-SAT is equivalent to the Weak-ETH statement for each of the following: Hamiltonicity, TSP with arbitrary binary weights (randomized forms), minimum-weight 3-SAT with arbitrary weights (randomized forms), k-Set Cover for every fixed k, Exact Cover by 3-Sets, and sparse CSPs whose constraints have quasi-linear total circuit size. Savings transfer with a constant-factor loss in the exponent. For example, a 2^{N^{1−δ}} 3-SAT algorithm gives TSP with arbitrary weights in 2^{n^{1−δ/(8−δ)+o(1)}}. So, at the polynomial scale, weights are free and the Set Cover / CNF-SAT symmetry holds as an equivalence. Exact targets with long numbers are the boundary: Subset Sum is Weak-ETH-hard, but we cannot show it belongs to the class. The same exact targets block the conjectured E^NP lower bound against circuits with one arbitrary-weight threshold top gate. We prove the one-copy satisfiability algorithm that conjecture needs. We then show that the template asks for an AND of two such gates, which encodes exact targets. On the unconditional side, we prove that no subexponential family of sparse subgraphs can contain *all* Hamiltonian cycles of a dense graph, or all minimum k-set covers. Any parsimonious "enumerate instances and count each" scheme for Hamiltonian cycles needs instances with about n log n variables. So the sparsify-and-count route cannot count Hamiltonian cycles even in 2^{O(n)}. Counting, and a subexponential arithmetic circuit for the Hamiltonian-cycle polynomial, would need cancellation.

## Results (most important first)

| # | Statement | Status |
|---|---|---|
| 1 | **Weak-ETH class.** The following are equivalent: Weak ETH; the Weak-ETH statement for directed or undirected Hamiltonicity; for k-Set Cover (any fixed k ≥ 3, parameter = universe size); for Exact Cover by 3-Sets; for light sparse CSP. Deterministic forms. Explicit exponent maps in §1 | PROVED MODULO [JMNW, Lemma 3.1], [KKN, Lemma 4.1 (set cover sparsification)], the sparsification lemma [IPZ, CIP], and a linear-size 3-SAT → X3C reduction |
| 1W | **Weights are free at the polynomial scale.** Randomized forms: Weak ETH ⇔ Weak ETH for TSP with arbitrary binary weights ⇔ Weak ETH for minimum-weight 3-SAT with arbitrary weights. A 2^{N^{1−δ}} 3-SAT algorithm gives weighted 3-SAT in 2^{N^{1−δ/(4−3δ)+o(1)}} and TSP in 2^{n^{1−τ/(2−τ)+o(1)}}, with τ = δ/(4−3δ) | PROVED MODULO [JMNW, §2 lemmas and Lemma 3.1] (with a check that every query of [JMNW, §2] stays light, §1.4) |
| 1S | Weak ETH ⇒ Subset Sum on n items has no 2^{O(n^{1−δ})} algorithm. The converse (Subset Sum in the class) is not known: exact targets with Θ(n)-bit numbers escape every encoding used in 1 and 1W | first part PROVED MODULO [CIP]; converse OPEN |
| 2 | **No all-witness sparsification.** A digraph with m arcs on n vertices has ≤ (m/n)^n Hamiltonian cycles. So any family of q subgraphs of the complete digraph, each with ≤ nr arcs, that together contain *every* Hamiltonian cycle has q ≥ (n−1)!/r^n. Hence q = 2^{o(n)} forces r ≥ (1/e − o(1))n. The same holds for families that keep every minimum k-set cover: q = 2^{o(n log n)} forces n^{k−o(1)} sets | PROVED (unconditional) |
| 2C | **Entropy barrier for parsimonious counting.** If #HC(K_n) is obtained as a sum of solution counts of q CSP instances whose solutions map injectively, and with disjoint images, into Hamiltonian cycles, then some instance has ≥ log₂((n−1)!) − log₂ q variables. With any counting engine whose guaranteed time is 2^{Θ(N/√log N)}, the total time is 2^{Ω(n√log n)} | combinatorial part PROVED; time bound OBSTRUCTION (cost model) |
| 3 | **One-copy threshold-top satisfiability.** Take a circuit with W wires in the extended model (fan-in-2, symmetric, threshold gates with ≤ cW^{9/10}-bit weights, polynomial-time local gates of fan-in ≤ W^{0.8}), under one output threshold gate with arbitrary integer weights. Its satisfiability and its maximum are found in randomized one-sided time poly(W, log‖w‖)·2^{O(W log log W/(log W)^{1/8})} | PROVED MODULO size-form Theorem A of *BitScalingWeightedCSPAuditAndCoveringBound* (from [JMNW] and the ETH refutations) |
| 3P | The E^NP wire bound (> c n√log n wires, infinitely often) holds for that model plus one top threshold gate of fan-in m ≤ cW^{9/10}/log W, with arbitrary weights | PROVED MODULO the earlier wire-count theorem (OpenAI Thm D.1) and Muroga |
| 3X | **Why the full conjecture is blocked.** (i) Weights of the top gate cannot be compressed into the window: some top gates need Ω(n log n)-bit weights (Håstad). (ii) The E^NP template calls SAT on AND₃ of copies of the circuit, and AND₂∘THR∘M already contains exact-weight sparse CSP with arbitrary weights under a linear-size embedding. (iii) The [JMNW] correctness invariant is a Π₂ statement, and its error is on the unsatisfiable side, so it yields no co-nondeterministic certificate. The conjecture follows from a deterministic 2^n/n^{ω(1)} algorithm for exact-weight sparse CSP on such circuits | (i) PROVED MODULO Håstad; (ii) PROVED; (iii) OBSTRUCTION (method-level); reduction PROVED MODULO the template; conjecture OPEN |
| 4 | **Exact targets defeat one-sided weight control for every K.** If [N] splits into K blocks of equal weight θ, then **1** ∈ K·{x : w(x) = θ} and R_F(**1**, K) is the whole cube. For weights of ≤ N^{9/10}/4 bits, exact targets are handled by the window theorem | PROVED |
| 5 | **Algebraic side.** Arithmetic circuits of size s for the Hamiltonian-cycle polynomial HC_n over F_p give Boolean circuits of size s·poly(n, log p) counting Hamiltonian cycles mod p. By 2C, a 2^{o(n)} arithmetic circuit for HC_n cannot come from a parsimonious pipeline: it needs cancellation. Model ladder for HC_n: tropical and monotone 2^{Θ(n)}; arithmetic between superpolynomial (VP ≠ VNP with Valiant's completeness) and 2^n·poly; Boolean optimisation 2^{o(n)} | PROVED MODULO cited results; the 2^{o(n)} arithmetic question OPEN |
| 6 | **What sparsify-plus-CSP pipelines cannot do, in general form.** (a) beat their engine's saving (sub-polynomial scale); (b) count, or keep all optima (2, 2C); (c) hit exact long targets with one-sided representations (4). At the polynomial scale they lose only a constant factor in the exponent (1W), so no Weak-ETH-scale barrier exists for them | PROVED (a: from L5 of *TSPFineGrainedAndParameterisedLandscape* and the covering bound; b, c above; polynomial faithfulness from 1W) |

Notation. The **saving** of a 2^{n/g(n)} algorithm is g. A **sparse CSP** is as in [JMNW]: N Boolean variables, constraints of arity ≤ N^{9/10}, total scope O(N), constraints evaluable in polynomial time. A CSP is **light** if every constraint is given as a Boolean circuit and the total circuit size is ≤ N(log N)^{O(1)}. For a problem P with size parameter n, **WETH(P)** means: for every δ > 0, P has no 2^{O(n^{1−δ})}-time algorithm. **rWETH(P)** is the same with bounded-error randomized algorithms. HC(G) is the set of Hamiltonian cycles. R_F(a, K) = {x ∈ F : a − x ∈ (K−1)F} as in [JMNW].

---

## 1. The Weak-ETH equivalence class

### 1.1 Encoding Hamiltonicity and TSP on sparse digraphs

**Lemma 1.1.** A digraph D on n vertices with m arcs and a root ρ can be encoded as a 3-CNF Φ_D on O(m log n) variables. Its satisfying assignments restrict on the arc variables {e_a} to exactly the indicator vectors of Hamiltonian cycles of D, each with a unique extension. For integer arc weights of ℓ bits, adding O(nℓ + n log n) variables gives a 3-CNF that is satisfiable iff D has a Hamiltonian cycle of weight ≤ θ.

*Proof.* Variables: one e_a per arc; L = ⌈log₂ n⌉ position bits p(v) for each vertex. Constraints:
1. For each v, exactly one outgoing and exactly one incoming chosen arc (sequential-counter encodings, O(deg v) auxiliary variables).
2. p(ρ) = 0.
3. For each arc (u,v) with v ≠ ρ, the implication e_uv → p(v) = p(u) + 1 as L-bit integers (an incrementer with O(L) auxiliary variables).

Constraint 1 makes the chosen arcs a permutation σ of V. If σ had a cycle avoiding ρ, then p would increase by 1 along every arc of that cycle and return to its start, which is impossible. So σ is one cycle, through ρ. Conversely, a Hamiltonian cycle with p(v) = (distance from ρ along the cycle) satisfies everything, and the auxiliary variables are determined. The count is m + O(Σ deg) + nL + O(mL) = O(m log n). For weights, add ℓ variables w_in(v) per vertex and the 2-clauses (¬e_uv ∨ [w_in(v)_b = bit b of w_uv]) for all b. There are no new variables per arc, because exactly one incoming arc is chosen. Then add a binary adder tree over the n numbers w_in(v) (O(nℓ + n log n) variables) and an ℓ-bit comparison with θ. ∎

### 1.2 Deterministic class

**Theorem 1.** The following statements are equivalent (deterministic algorithms throughout):
(a) WETH(3-SAT) (Weak ETH);
(b) WETH(directed Hamiltonicity) and WETH(undirected Hamiltonicity), with n = number of vertices;
(c) WETH(TSP with weights in [0, poly(n)]);
(d) WETH(k-Set Cover), for any fixed k ≥ 3, with n = universe size;
(e) WETH(Exact Cover by 3-Sets), with n = universe size;
(f) WETH(light sparse CSP), with n = number of variables.

Quantitatively: if 3-SAT on N variables is solvable in 2^{O(N^{1−δ})}, then
- Hamiltonicity in 2^{O(n^{1−δ/(2−δ)} log n)};
- TSP with weights of ≤ n^{γ} bits, γ < δ/2, in 2^{n^{1−δ/(2−δ)+o(1)}} + 2^{n^{(1+γ)(1−δ)+o(1)}};
- k-Set Cover in 2^{n^{1−η+o(1)}} with η = δ/(1+(k−1)(1−δ)) ≥ δ/k.

Conversely, Hamiltonicity, 3-Set Cover or X3C in 2^{O(n^{1−δ})} gives 3-SAT in 2^{O(n^{1−δ/(C+1)})}, where C is the density exponent of the sparsification lemma.

*Proof.*
**(a) ⇒ (b), (d), (e), (f).** Let δ > 0 and η = n^{−α}, with α > 0 small. The sparsification lemma of Impagliazzo–Paturi–Zane, in the quantitative form of Calabro–Impagliazzo–Paturi [CIP], writes a 3-CNF on n variables as an OR of ≤ 2^{n^{1−α}} 3-CNFs, each with ≤ n^{1+Cα} clauses. It is computable in that time. Each sparse formula goes to the target problem by a linear-size reduction:
- directed Hamiltonicity: the standard variable-path / clause-vertex construction, O(n + m) vertices (stated as the linear reduction in *TSPFineGrainedAndParameterisedLandscape*, §3); undirected with a factor 3;
- X3C: first make every variable occur ≤ 3 times (Tovey's copy cycle, linear). Then use the Garey–Johnson 3-SAT → 3-dimensional matching construction with the truth-setting wheel of each variable sized by its occurrences rather than by the total clause count. This gives O(n + m) elements. A 3-dimensional matching instance is an X3C instance, and an X3C instance is a 3-Set Cover instance with budget |U|/3;
- light sparse CSP: a sparse 3-CNF is a light CSP.

A 2^{O(M^{1−δ})} algorithm on the target, with M = O(n^{1+Cα}), gives 3-SAT in 2^{n^{1−α}} + 2^{O(n^{(1+Cα)(1−δ)})}. Take α < δ/(C+1). This is Theorem L2 of *TSPFineGrainedAndParameterisedLandscape* at polynomial scale.

**(b) ⇒ (a)** (Hamiltonicity is no harder than 3-SAT). Let G be a digraph on n vertices (bidirect an undirected graph). Apply [JMNW, Lemma 3.1] with r = ⌈n^{η}⌉. In deterministic time 2^{O(n^{1−η} log n)} it lists 2^{O(n^{1−η} log n)} subgraphs with O(n^{1+η}) arcs, and if G is Hamiltonian then one of them is (it contains a minimum-weight cycle for any weights; use weight 0). Encode each by Lemma 1.1 as a 3-CNF on N = O(n^{1+η} log n) variables, and decide it in 2^{O(N^{1−δ})} = 2^{O(n^{(1+η)(1−δ)} log n)}. Balancing 1 − η = (1+η)(1−δ) gives η = δ/(2−δ).

**(c)** is between (b) and (a): Hamiltonicity is TSP with 0/1 weights. In the other direction, use Lemma 1.1 with weights, N = O(n^{1+η} log n + nℓ), and binary search on θ.

**(d) ⇒ (a)** (k-Set Cover is no harder than 3-SAT). Apply [KKN, Lemma 4.1] with ℓ = ⌊n^{1−η}/(2k)⌋. It deterministically lists q ≤ d^ℓ families F_i ⊆ F with scov(F) = min_i scov(F_i) and |F_i| ≤ 2dℓ, where d = (6n/(kℓ))^k = O_k(n^{kη}). The time is 2^{kℓ} d^{2ℓ} poly = 2^{O(n^{1−η} log n)}. So |F_i| = O_k(n^{1+(k−1)η}). Encode "F_i has a cover of size ≤ b" as a 3-CNF:
- one variable per set;
- one covering clause per element, split into 3-clauses with ≤ k|F_i| auxiliary variables in total;
- a unary-to-binary adder tree over the set variables, with O(|F_i|) auxiliary variables, and a comparison with b.

So N = O_k(n^{1+(k−1)η}). Use binary search on b. Balancing 1 − η = (1+(k−1)η)(1−δ) gives the stated η.

**(f) ⇒ (a)** By Tseitin's transformation, a light CSP on N variables is a 3-CNF on N(log N)^{O(1)} variables.

**(e) ⇒ (a)** X3C is 3-Set Cover with budget |U|/3, so this is the case k = 3 of (d) ⇒ (a).

The equivalence follows: each "⇒" with a fast algorithm for one problem yields a fast algorithm for the other with saving exponent Ω(δ). ∎

*Remarks.*
- Direction (b) ⇒ (a) needs the dense-graph sparsification of [JMNW, Lemma 3.1] at r = n^{η}. That lemma is stated for all 2 ≤ r ≤ n. Before it, the only encodings of dense Hamiltonicity used Θ(n²) or Θ(n log n)-bit-per-vertex variables with quadratic clause counts, and they lost the polynomial saving. Direction (d) ⇒ (a) uses the container sparsification of [KKN] in the same way. We did not find either equivalence in the literature.
- Cygan et al. modelled the Set Cover Conjecture on a "symmetry" between k-Set Cover and k-CNF-SAT. That conjecture is false ([KKN]). Theorem 1 shows the symmetry holds exactly at the polynomial scale: k-Set Cover and 3-SAT have the same polynomial savings up to a factor depending on k.
- Sparse CSPs in the [JMNW] sense allow arbitrary polynomial-time constraints of arity up to N^{9/10}. Tabulating such a constraint already costs 2^{N^{9/10}}, which is a 2^{N^{1−δ}} quantity with δ = 1/10. Whether WETH(sparse CSP) is equivalent to Weak ETH for these *heavy* instances is open. Only WETH(3-SAT) ⇒ WETH(sparse CSP) is clear.

### 1.3 Weights are free (randomized class)

**Theorem 1W.** rWETH(3-SAT) ⇔ rWETH(TSP, arbitrary binary integer weights) ⇔ rWETH(minimum-weight 3-SAT with arbitrary binary weights on the variables). Quantitatively, a (randomized) 2^{O(N^{1−δ})} algorithm for 3-SAT gives:
- minimum-weight 3-SAT in poly(N, log W)·2^{O(N^{1−τ} log N)}, with τ = δ/(4−3δ) ≥ δ/4;
- TSP in poly(n, log W)·2^{n^{1−τ/(2−τ)+o(1)}}.

*Proof.* "⇐" is trivial: 3-SAT is weighted 3-SAT with zero weights, and Hamiltonicity is TSP, so rWETH(3-SAT) ⇒ rWETH(Ham) ⇒ rWETH(TSP) by Theorem 1, whose reductions are deterministic.

"⇒" for weighted 3-SAT. Run the algorithm of [JMNW, Theorem 1.1] with parameter t and K = t², with the 3-SAT algorithm as decision engine (amplified to error 2^{−N²} per query by repetition and majority). This is legitimate because every query of [JMNW, §2] is again a light CSP when the input is a 3-CNF (§1.4). So each query is a 3-CNF on m = O(t³ N log t) variables. The accounting of (*SemiringsAndCancellationInSubexponentialTSP*, Theorem 2) applies verbatim with engine cost 2^{O(m^{1−δ})}. The total is poly(N, log W)·2^{O(N log t/t + (t³N log t)^{1−δ})}. With t = N^{τ}, both exponents are N^{1−τ} up to logarithms when 1 − τ = (1+3τ)(1−δ), that is τ = δ/(4−3δ). The algorithm has success probability ≥ 2/3, and every returned value is attained.

"⇒" for TSP. Apply [JMNW, Lemma 3.1] with r = n^{η} and weights. Some listed subgraph contains a minimum-weight tour of G. Encode each subgraph by Lemma 1.1 without the weight part, and put the (shifted, non-negative) arc weights on the variables e_a. This is a minimum-weight 3-SAT instance on N = O(n^{1+η} log n) variables, and its minimum is the minimum tour weight of the subgraph. Solve it as above, which takes 2^{Õ(n^{(1+η)(1−τ)})}. Balance with the enumeration 2^{Õ(n^{1−η})}: η = τ/(2−τ). Take the minimum over subgraphs. ∎

*Reading.* At the √log scale, the same reduction turns saving f into saving f^{1/4} (*SemiringsAndCancellationInSubexponentialTSP*, Theorem 2). The covering lower bound 2^{N/(4K)} of *BitScalingWeightedCSPAuditAndCoveringBound* shows the K-sum representation itself costs something. At the polynomial scale the same exchange rate is harmless: N^{δ} becomes N^{δ/4}. Weights cost a constant factor in the exponent of the saving. So any Weak-ETH lower bound for an unweighted problem in the class transfers to its arbitrarily weighted version. The converse direction, a 2^{n^{1−δ}} weighted algorithm from an unweighted one, is new and rests on [JMNW].

### 1.4 The queries of [JMNW, §2] stay light

Let the input be a 3-CNF on N variables. The CSPs built in [JMNW, §2] (read from the LaTeX source) consist of disjoint copies of the input plus the following constraints:
- **Column sums.** Σ_s x_i^{(s)} = a_i over K copies (Lemma 2.4) and Σ_a x_i^{(a)} = binary(z_i) over t copies (Lemma 2.5). Each is a counter on ≤ t² + 1 bits, with a circuit of size O(t² log t).
- **Modular group sums.** Σ_{i∈B} (w_i mod P) x_i ≡ val(y_B) (mod P) over groups of size ≤ ⌈√N⌉, with P = 2KN + N + 1 (Lemma 2.4), and the final range test. Each group has a circuit of size O(√N log P), so O(N log N) in total. The long weights enter only through the constants w_i mod P.
- **The hash circuit** of Brehm–Ishai–Resch (Lemma 2.5): O(d) fan-in-2 gates over GF(2), with d = N⌈log(t+1)⌉.
- **Unary constraints** for self-reduction and for fixing hash outputs.

So every query is a 3-CNF on O(t³ N log t) variables after Tseitin's transformation. The same holds for the `compress` queries (Lemma 2.6), which are of the Lemma 2.4 type on O(KN) variables. ∎

### 1.5 Exact targets: Subset Sum

**Proposition 1S.** Weak ETH implies that Subset Sum on n items has no 2^{O(n^{1−δ})} algorithm, for every δ > 0.

*Proof.* Sparsify as in Theorem 1. The textbook reduction from 3-SAT with n variables and m clauses produces 2n + 2m numbers of n + m decimal digits. So a sparse formula yields O(n^{1+Cα}) items, and the argument of (a) ⇒ (b) applies. ∎

This answers the Weak-ETH part of an open question in *WhichProblemsBecomeSubexponentialAfterTSP*. It also corrects a remark in *SemiringsAndCancellationInSubexponentialTSP* (open question 2), which expected only a 2^{n^{1/3−o(1)}}-type bound. Sparsification with ε = n^{−α} is unconditional and loses only a polynomial factor, so the bound is 2^{n^{1−δ}}.

The converse is where the class ends. Subset Sum with ℓ-bit numbers is a 3-CNF on Θ(nℓ) variables, and with ℓ = Θ(n) this is quadratic. The weighted route of 1W uses one-sided weight control, which fails for exact targets (Proposition 4). Reducing the numbers modulo a random prime needs ≥ n bits to avoid false solutions among 2^n subsets. That is beyond the window of N^{9/10} bits. **Open:** does a 2^{N^{1−δ}} 3-SAT algorithm give a 2^{n^{1−δ′}} Subset Sum algorithm? The same question, for exact-weight sparse CSP, is the obstacle in §3.

---

## 2. No all-witness sparsification; the entropy barrier for counting

**Lemma 2.1.** A digraph D on n vertices with m arcs has |HC(D)| ≤ Π_v d⁺(v) ≤ (m/n)^n.

*Proof.* A Hamiltonian cycle is determined by its successor map, and the successor of v is an out-neighbour of v. Then apply the AM–GM inequality. ∎

**Theorem 2.** Let G_1, …, G_q be subgraphs of the complete digraph on n vertices, each with ≤ nr arcs, such that every Hamiltonian cycle lies in some G_i. Then q ≥ (n−1)!/r^n ≥ (n/(er))^n/poly(n). In particular:
- q ≤ 2^{o(n)} forces r ≥ (1/e − o(1))·n, so the subgraphs are dense;
- r = n^{1−ε} forces q ≥ 2^{(ε−o(1)) n log n}.

*Proof.* By Lemma 2.1, (n−1)! = |HC(K_n)| ≤ Σ_i |HC(G_i)| ≤ q·r^n. Use Stirling. ∎

**Theorem 2′ (set cover).** Let k ≥ 2 with k | n, and let F be all k-subsets of [n]. Suppose subfamilies F_1, …, F_q ⊆ F with |F_i| ≤ n·s together contain every minimum cover (every partition of [n] into k-sets). Then log₂ q ≥ (1 − 1/k) n log₂ n − (n/k) log₂ s − O_k(n).

*Proof.* The number of partitions is n!/((k!)^{n/k}(n/k)!), whose log is (1−1/k) n log n − O_k(n). A family of M sets contains at most C(M, n/k) ≤ (ekM/n)^{n/k} partitions, and here M = ns. ∎

*Reading.* Lemma 3.1 of [JMNW] and the set cover sparsification of [KKN] keep *one* optimum: "some G_i contains a minimum-weight Hamiltonian cycle", and "scov(F) = min scov(F_i)". Theorems 2 and 2′ show this is forced. No version that keeps all optima can be subexponential with sparse output. This sharpens the earlier remark (*SemiringsAndCancellationInSubexponentialTSP*, §3(b)) that "Lemma 3.1(iii) preserves some optimal tour, not all of them" into an impossibility.

**Theorem 2C (parsimonious counting).** Consider any procedure that computes |HC(G)| for n-vertex digraphs G as Σ_{i≤q} |Sol(I_i)|, where the I_i are CSP instances on N_i variables with injective maps φ_i : Sol(I_i) → HC(G) whose images partition HC(G). (A bounded multiplicity c is also allowed; it changes the bounds by log₂ c.) Then on G = K_n:
max_i N_i ≥ log₂((n−1)!) − log₂ q = n log₂ n − log₂ q − O(n).
If each instance on N variables costs at least 2^{αN/√log N} (the guaranteed rate of the current counting engines, Obstruction L5 of *TSPFineGrainedAndParameterisedLandscape*), the total time is 2^{Ω(n√log n)}.

*Proof.* Σ_i 2^{N_i} ≥ Σ_i |Sol(I_i)| = (n−1)!. If log₂ q ≤ ½ n log₂ n, some N_i ≥ ½ n log₂ n − O(n), which costs 2^{Ω(n √log n)}. Otherwise the enumeration alone costs q ≥ 2^{½ n log n}. ∎

*Reading.* The ETH-refuting engines count solutions of an N-variable CSP in 2^{O(N/√log N)}. A solution space of entropy H then needs N ≥ H variables when the encoding is parsimonious. For k-SAT, H ≤ n and nothing is lost. For permutation problems, H = n log n − O(n), so a parsimonious encoding is superexponential even before any sparsification. KKN's encoding uses only O(n(log log n)²) variables, which is below the permutation entropy. That is possible for decision because, by Theorem 2, its instances contain only a sliver of the cycles. So a 2^{o(n)} algorithm for counting Hamiltonian cycles (or optimal tours, or minimum set covers) must be non-parsimonious. It must use signed combinations, as inclusion–exclusion, determinant and Pfaffian methods do. This is the ring layer of the three-layer anatomy in *SemiringsAndCancellationInSubexponentialTSP*, and Theorem 2C shows it is unavoidable for counting.

---

## 3. The one-threshold-gate conjecture

The conjecture of *SemiringsAndCancellationInSubexponentialTSP* (Corollary 6.2): E^NP needs more than about m(log m)^{1/8}/log log m wires for circuits of the extended model with one extra top threshold gate of arbitrary fan-in and weights. Write M for the extended model of *WireCountLowerBoundsFromTensorContraction*: fan-in-2 gates, symmetric gates, threshold gates with ≤ cW^{9/10}-bit weights, and polynomial-time local gates of fan-in ≤ W^{0.8}. THR∘M adds one output gate g = [Σ_{j≤m} w_j h_j ≥ θ] over gates h_j of the M-circuit, with arbitrary integer weights.

### 3.1 The one-copy algorithm (PROVED MODULO size-form Theorem A)

**Theorem 3.** Satisfiability of a THR∘M circuit C with W wires, and max_x Σ_j w_j h_j(x), are computable in randomized time poly(W, log‖w‖)·2^{O(W log log W/(log W)^{1/8})}. The error is one-sided: every "satisfiable" answer comes with a verified witness.

*Proof.* Encode the M-part as a sparse CSP on O(W) variables with total scope O(W). Gate-output variables and local gates are constraints. A symmetric gate, or a threshold gate with ≤ cW^{9/10}-bit weights, of large fan-in uses the adder tree of *BitScalingWeightedCSPAuditAndCoveringBound* (Corollary 5.1), with O(fan-in) auxiliary variables. The top gate becomes the objective "maximise Σ w_j h_j", with weighted variables h_1..h_m. Complement variables to make the weights non-negative, and minimise the negation. The size-form Theorem A of that package (covering cost depends on the m ≤ W weighted variables, query cost on t³ times the size) with the [JMNW] engine at rate √log, and t = (log W)^{1/8}, gives the bound. C is satisfiable iff the maximum is ≥ θ. Returned assignments are evaluated, so a "satisfiable" answer is never wrong. ∎

The bound beats 2^n/n^{ω(1)} when W ≤ c·n(log n)^{1/8}/log log n, which is the size scale of the conjecture.

### 3.2 Small top fan-in: the conjecture holds

**Proposition 3P.** If the top gate has fan-in m ≤ c W^{9/10}/log W, then E^NP needs > c′ n√log n wires infinitely often for THR∘M.

*Proof.* By Muroga, the top gate has integer weights of O(m log m) ≤ cW^{9/10} bits, so it is a gate of M. Apply Theorem 3.1 of *WireCountLowerBoundsFromTensorContraction* (conditional there on OpenAI's Theorem D.1, which is a cited result here). ∎

### 3.3 Large top fan-in: three obstructions

**(i) No weight compression.** Håstad (1994) gives a threshold function on m inputs whose integer weights need Ω(m log m) bits. Take h_j = x_j (m = n inputs, W = O(n) wires). Then any representation of the top gate as a threshold gate needs Ω(n log n) ≫ W^{9/10} bits. So no weight compression, Frank–Tardos included, can bring the top gate into the window regime. Frank–Tardos preserves signs on bounded integer vectors with O(m³)-bit weights, which is worse. PROVED MODULO Håstad. This does not show THR∘M is more powerful than M. It shows only that the top gate cannot be absorbed by re-weighting.

**(ii) The template needs exact targets.** The algorithms-to-lower-bounds template used for the E^NP wire bounds (Williams; Jahanjou–Miles–Viola) guesses a circuit C for a witness of a succinct 3-SAT instance. It then checks, by a SAT call, that no clause is violated. The checked circuit is an OR over clause indices z of AND₃ of literals of C(a_1(z)), C(a_2(z)), C(a_3(z)). For M this stays in M (AND gates are fan-in 2). For THR∘M it is AND₃∘THR∘M.

**Proposition 3.1.** SAT for AND₂∘THR∘M contains exact-weight sparse CSP: given a light sparse CSP S on N variables, weights w ∈ Z^N and a target θ, decide ∃x ∈ F(S) with w·x = θ. The size blow-up is linear. This holds even when both threshold gates have the same weights and differ only in their inputs.

*Proof.* With independent weights: let Ω = 1 + Σ|w_i|. Use g₁ = [w·x − Ω·¬S(x) ≥ θ] and g₂ = [−w·x − Ω·¬S(x) ≥ −θ]. Both hold iff S(x) and w·x = θ. With shared weights on two copies: give the shared gate the weight vector (2w, −2) on inputs (u, f) and threshold 2θ. Feed copy 1 with (x, 0) and copy 2 with (x, 1) negated. Then copy 1 says 2w·x ≥ 2θ and copy 2 says 2w·x − 2 < 2θ, so w·x = θ. A shared ¬S(x) term with weight −Ω enforces S. ∎

Exact-weight sparse CSP with weights of ≤ N^{9/10}/4 bits is solved by the window theorem (root constraint "= θ"). With longer weights it is Subset Sum-like and outside every method we have (§1.5 and Proposition 4). So **the conjecture would follow from a deterministic algorithm for exact-weight sparse CSP on THR-free M-circuits with W ≤ n(log n)^{1/8} wires, running in time 2^n/n^{ω(1)}** (PROVED MODULO the template). Whether the instances generated by the Jahanjou–Miles–Viola decoder realise the embedding of Proposition 3.1 is not checked here. A proof could try to exploit the decoder's structure.

**(iii) No co-nondeterministic certificate from [JMNW].** Williams' template accepts a nondeterministic algorithm for *unsatisfiability*. The [JMNW] algorithm never reports a false optimum, but it can miss the optimum. Its error is on the unsatisfiable side, which is the wrong side. Guessing the coins or the representative sets 𝒜_j does not repair this. The correctness invariant A_j ⊆ ∪_{a∈𝒜_j} R_F(a, K), even with 𝒜_j explicit, reads ∀x [x ∈ A_j → ∃a ∈ 𝒜_j ∃y ∈ F^{K−1} : x + Σy = a]. That is a Π₂ predicate, and certifying it needs a universal check at every scale. OBSTRUCTION (method-level).

**Status of the conjecture: OPEN.** It holds for top fan-in ≤ cW^{9/10}/log W (3P). For larger fan-in it reduces to a deterministic exact-weight sparse CSP algorithm (3.1), and the [JMNW] method cannot supply one, for three separate reasons ((i)–(iii)).

---

## 4. Exact targets defeat one-sided weight control (all K)

**Proposition 4.** Let F = {0,1}^N, let w ≥ 0, and suppose [N] = B_1 ⊔ … ⊔ B_K with w(B_s) = θ for all s (for example, all w_i equal and K | N). Let A′ = {x ∈ F : w(x) = θ}. Then **1** = Σ_s 1_{B_s} ∈ K·A′ and R_F(**1**, K) = F, whose weights fill [0, Kθ].

*Proof.* For any x ∈ F, the vector **1** − x lies in F, and **1** − x = (**1** − x) + 0 + … + 0 ∈ (K−1)F because 0 ∈ F. ∎

This extends the K = 2 counterexample of *SemiringsAndCancellationInSubexponentialTSP* (§3(a)) to every K. Representations by K-fold sums control weight only from one side. An exact-target window A′ is represented by sums whose represented sets contain points far outside the window. Together with §1.5 and §3.3(ii), the same object (exact long targets over a constrained solution set) blocks three things: the Weak-ETH class membership of Subset Sum, the [JMNW] method, and the threshold-gate conjecture.

---

## 5. Algebraic side: the Hamiltonian-cycle polynomial

Let HC_n = Σ_{H} Π_{e∈H} x_e be the sum over directed Hamiltonian cycles of the complete digraph.

**Proposition 5.1.** If HC_n has an arithmetic circuit of size s over F_p, then the number of Hamiltonian cycles mod p of n-vertex digraphs is computed by Boolean circuits of size s·poly(n, log p). Over Q the same holds for the exact count, using reduction modulo a prime that does not divide the circuit's denominators, chosen non-uniformly with enough primes for the CRT.

*Proof.* Evaluate at the 0/1 adjacency matrix; each field operation is a poly(log p)-size Boolean circuit. ∎

**Corollary 5.2.** A 2^{o(n)}-size arithmetic circuit for HC_n over any F_p gives 2^{o(n)}-size circuits for #HC mod p. By Theorem 2C, such circuits cannot arise from a parsimonious enumerate-and-count pipeline with the current engines. The circuit must use cancellation. (PROVED for the stated pipeline class.)

**The model ladder for HC_n / TSP** (PROVED MODULO cited results):
- **Tropical and monotone arithmetic:** 2^{Θ(n)}. The lower bound is Jerrum–Snir (JACM 1982), unconditional. The upper bound is Bellman–Held–Karp.
- **General arithmetic:** superpolynomial, because HC is VNP-complete (Valiant) and VP ≠ VNP is a cited result. The upper bound is 2^n·poly by inclusion–exclusion over vertex subsets (Karp; Bax), which counts closed walks of length n and is a signed formula. dc(perm_n) = Ω(n³) is a polynomial statement and says nothing at exponential scale. Whether HC_n has 2^{o(n)} arithmetic circuits is OPEN. Neither VP ≠ VNP (superpolynomial only) nor the Boolean results ([JMNW], [KKN]) bear on it, because both Boolean algorithms are idempotent at the container layer (Theorem 2).
- **Boolean counting mod p:** below arithmetic by Proposition 5.1. OPEN at 2^{o(n)}. The parsimonious route is blocked (2C).
- **Boolean decision and optimisation:** 2^{o(n)} ([KKN]; [JMNW]; earlier packages).

The ladder separates at the bottom: tropical 2^{Θ(n)} against Boolean 2^{o(n)}. It is open at the two middle rungs. Pfaffian and determinant methods (Kasteleyn–Fisher–Temperley for planar perfect matchings; Björklund's determinant sums for Hamiltonicity) are the known way to break parsimony. Theorem 2C says some such method is necessary for subexponential counting.

---

## 6. What sparsify-plus-CSP pipelines cannot do (general form)

Pipelines of this kind enumerate q sparse instances (by containers or Lemma 3.1) and solve each with a CSP engine of saving g. Collecting the barriers:

1. **Engine-limited saving** (sub-polynomial scale). Every instance has N ≥ n variables, so the saving is ≤ g(n polylog n) (Obstruction L5 of *TSPFineGrainedAndParameterisedLandscape*). Representations by K-fold sums pay 2^{N/(4K)} on some instances (covering bound of *BitScalingWeightedCSPAuditAndCoveringBound*), giving the (log N)^{1/4} ceiling for long weights.
2. **One witness only.** Keeping all optima needs q ≥ (n/(er))^n (Theorem 2, 2′). Parsimonious counting needs instances of about n log n variables (Theorem 2C).
3. **One-sided weight control.** Exact long targets escape (Proposition 4).
4. **No polynomial-scale barrier.** With the direct encoding of Lemma 1.1 and Lemma 3.1 at r = n^{η}, a saving of N^{δ} for 3-SAT becomes a saving of n^{Ω(δ)} for TSP with arbitrary weights (Theorem 1W). The pipeline is *polynomially faithful*. Any Weak-ETH-scale barrier for TSP would be a Weak-ETH-scale barrier for 3-SAT, and conversely.

So the "window" for the TSP saving, between √log n (achieved for short weights) and n^{δ} (excluded under Weak ETH), is the same window as for 3-SAT. Narrowing it for TSP is equivalent, up to constants in the exponent, to narrowing it for 3-SAT.

---

## Changes to earlier entries

- *SemiringsAndCancellationInSubexponentialTSP*, Corollary 6.2 (conjecture): it holds for top fan-in ≤ cW^{9/10}/log W (3P). For larger fan-in it is reduced to deterministic exact-weight sparse CSP and obstructed for the [JMNW] method (§3.3). The status stays CONJECTURE (OPEN). Its open question 2 remark ("best is 2^{n^{1/3−o(1)}}-type") is superseded by Proposition 1S (2^{n^{1−δ}} under Weak ETH).
- *TSPFineGrainedAndParameterisedLandscape*, Theorem L2 and §3: the Hamiltonicity → 3-SAT transfer is now two-way (Theorem 1), and it extends to TSP with arbitrary weights in randomized form (Theorem 1W). The Weak-ETH statements L1 and K3 for weighted versions follow from unweighted ones and conversely.
- *WhichProblemsBecomeSubexponentialAfterTSP*, open question 1 (Weak ETH and Subset Sum): Weak ETH rules out 2^{n^{1−δ}} (Proposition 1S). Membership of Subset Sum in the Weak-ETH class stays OPEN.
- *BitScalingWeightedCSPAuditAndCoveringBound*: the remark on Lemma 3.1(iii) in the earlier packages is sharpened to the impossibility in Theorem 2. Its counting obstruction (§5.5) is complemented by Theorem 2C.

## Open questions

1. **Subset Sum in the class.** Does a 2^{N^{1−δ}} 3-SAT algorithm give 2^{n^{1−δ′}} Subset Sum, or exact-weight sparse CSP with Θ(N)-bit weights?
2. **The threshold-gate conjecture.** Is there a deterministic 2^n/n^{ω(1)} algorithm for exact-weight sparse CSP on n-input circuits with n(log n)^{1/8} wires? Alternatively, is there a template variant needing only one threshold copy, or tolerating errors on the unsatisfiable side?
3. **Heavy sparse CSPs.** Is WETH(sparse CSP) in the [JMNW] sense, with arbitrary constraints of arity N^{9/10}, equivalent to Weak ETH?
4. **Arithmetic HC_n.** Does the Hamiltonian-cycle polynomial have arithmetic circuits of size 2^{o(n)} over some field? Is #HC mod p in 2^{o(n)}? By Theorem 2C, any positive answer must cancel.
5. **Sub-polynomial transfer.** Our Hamiltonicity → 3-SAT encoding costs a log n factor (position bits), so it transfers polylogarithmic savings only for exponents > 1. Is there an encoding of sparse Hamiltonicity into 3-SAT with O(n r) variables and no log n factor?
6. **All-witness lower bound for weighted instances.** Theorem 2 uses the complete digraph. For a random weighted complete digraph, how many sparse subgraphs are needed to contain all tours within additive N of the optimum? This is the analogue of the A_j sets.

## Credits

- A. Jabal Ameli, N. Mohrin, J. Nederlof, S. Wang, arXiv:2612.27184: Theorem 1.1, Theorem 2.1 (their reformulation), Lemmas 2.2–2.6 and Lemma 3.1 are theirs.
- T. Koana, S. Kumabe, J. Nederlof, arXiv:2612.05927: the container lemma, the set cover sparsification lemma and the refutation of the Set Cover Conjecture are theirs.
- OpenAI, *The Exponential Time Hypothesis is False* (October 2026), including Theorem D.1 and Corollary 1.4; Anthropic, *A 2^{o(n)} Time Algorithm for 3-SAT* (2026).
- R. Impagliazzo, R. Paturi, F. Zane (sparsification); C. Calabro, R. Impagliazzo, R. Paturi (quantitative sparsification).
- M. R. Garey, D. S. Johnson (3-SAT → 3-dimensional matching); C. Tovey (occurrence reduction, 1984); G. S. Tseitin.
- R. Williams (algorithms-to-lower-bounds template); H. Jahanjou, E. Miles, E. Viola (local reductions); S. Žák (nondeterministic time hierarchy).
- S. Muroga (threshold weights); J. Håstad (lower bound on threshold weights, 1994); A. Frank, É. Tardos (weight compression).
- M. Jerrum, M. Snir (monotone and tropical lower bounds, 1982); L. G. Valiant (VNP-completeness of the Hamiltonian-cycle polynomial); R. M. Karp, E. T. Bax (inclusion–exclusion for Hamiltonian cycles); R. Bellman, M. Held, R. M. Karp; P. W. Kasteleyn, M. E. Fisher, H. N. V. Temperley; A. Björklund (determinant sums).
- K. Gyarmati, M. Matolcsi, I. Z. Ruzsa (sumset inequality); M. Brehm, Y. Ishai, N. Resch (hash circuits); D. Aharonov, M. Ben-Or, F. Brandão, O. Sattath (isolation), all as used inside [JMNW].
- Cited results of 2026 used as inputs: VP ≠ VNP; dc(perm) = Ω(n³).
- Earlier packages in this collection: *BitScalingWeightedCSPAuditAndCoveringBound*, *WhichProblemsBecomeSubexponentialAfterTSP*, *SemiringsAndCancellationInSubexponentialTSP*, *TSPFineGrainedAndParameterisedLandscape*, *WireCountLowerBoundsFromTensorContraction*, *LimitsOfTheETHRefutingCounterForLowerBounds*, *WeakETHHighGirth* (a different Weak-ETH equivalence, for high-girth 3-SAT).
