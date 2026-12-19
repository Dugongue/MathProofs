# Bit-scaling from unweighted to weighted sparse CSP: audit, size form, covering lower bound, closure axioms

**Status: Informal, for review.**

This is a crossover with A. Jabal Ameli, N. Mohrin, J. Nederlof and S. Wang, *A Subexponential-Time Algorithm for the Traveling Salesperson Problem*, arXiv:2612.27184 (16 Dec 2026, CC BY 4.0), cited as [JMNW]. We audit §2 of [JMNW] (the reduction from weighted to unweighted sparse CSP) line by line from the LaTeX source, and find it correct. We state the decision theorem it uses in a size form. That gives a version of [JMNW, Theorem 1.1] whose covering cost depends only on the number of *weighted* variables. We then prove an unconditional lower bound on the covering number of the representation the method keeps: some sparse CSPs need 2^{N/(4K)} representatives for K-fold sums. So the (log N)^{1/4} ceiling for this method is a property of the representation itself, not only of the published accounting. We also list the closure properties the method needs from a decision engine, and derive three consequences: weighted soft-constraint Max-CSP, minimum-weight k-SAT at any clause density, and weighted independent set or vertex cover on arbitrary graphs, each in subexponential time.

Two earlier packages in this repository overlap with this one and come first for the overlapping statements. [SemiringsAndCancellationInSubexponentialTSP](../SemiringsAndCancellationInSubexponentialTSP/) has the *window theorem* (weights of ≤ N^{9/10}/4 bits need no bit-scaling), the exponent transfer law with t = f^{1/4} (which gives (log N)^{1/8} for CSP and (log n)^{1/16} for TSP), and the exact-target and counting obstructions. [TSPFineGrainedAndParameterisedLandscape](../TSPFineGrainedAndParameterisedLandscape/) has Theorem R (the same 1/8 and 1/16), Obstruction R′ (an accounting ceiling at (log N)^{1/4}), and Theorem B (TSP with log W ≤ √n at the Hamiltonicity rate). We cite these results and do not claim them. Where our audit bears on them we say so in §6.

## Cited inputs

- **[JMNW]** arXiv:2612.27184: Theorems 1.1, 1.2 and 2.1, Lemmas 2.2–2.10, 3.1 and 4.1.
- **[KKN]** T. Koana, S. Kumabe, J. Nederlof, *Subexponential-time algorithms for k-Set Cover and Hamiltonicity via containers*, arXiv:2612.05927. Theorem 2.2 is sparse-CSP decision in 2^{O(N/√log N)}, deterministic and in polynomial space, proved in their Appendix A from [OpenAI, Thm D.1 with ℓ = 1]. Lemma 5.5 is the tour encoding.
- **[OpenAI]** *The Exponential Time Hypothesis is False* (Oct 2026), Theorem D.1 (Boolean tensor contraction mod 2^P in 2^{O(s/√log s)}). **[Anthropic]** *A 2^{o(n)} time algorithm for 3-SAT* (hexagon:2610.00577). Both refute ETH. The Weak ETH (no 2^{n^{1−ε}} algorithm) is still open.
- K. Gyarmati, M. Matolcsi, I. Z. Ruzsa, Combinatorica 30 (2010), Thm 1.2 [GMR]. M. Brehm, Y. Ishai, N. Resch, ITC 2026, Thm 21 [BIR]: linear-size pairwise-independent hash circuits. D. Aharonov, M. Ben-Or, F. Brandão, O. Sattath, Quantum 6 (2022), Lemma 39 [ABBS]. R. Impagliazzo, R. Paturi, F. Zane, JCSS 2001, and Calabro–Impagliazzo–Paturi [IPZ/CIP]: sparsification.

**Notation.** A CSP has variables, constraints (S_j, f_j), and *size* S := #variables + Σ_j |S_j|. A designated set of N *visible* variables carries the weights. F(J) ⊆ {0,1}^N is the projection of the solution set onto the visible variables. R_E(a,k) := {x ∈ E : a − x ∈ (k−1)E}, as in [JMNW].

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Audit of [JMNW] §2.** Lemmas 2.2–2.6 and 2.10, Algorithm 1, the probability bound and the running-time accounting are correct. Theorem 2.1 is exactly [KKN, Thm 2.2], and its rate is n/√log n. The pdftotext extraction drops the root; the LaTeX source has it. Its proof uses only [OpenAI, Thm D.1]. One citation, [BIR, Thm 21] (linear-size hashing), carries real weight. No gap found | VERIFIED (modulo GMR, BIR, ABBS, KKN Thm 2.2) |
| 2 | **Size-form decision.** A CSP of size S with arity ≤ S^{9/10} and polynomial-time constraints can be decided, and its solutions counted exactly, in 2^{O(S/√log S)}·poly. No sparsity hypothesis is needed | PROVED MODULO [OpenAI, Thm D.1] (from [KKN]'s argument) |
| 3 | **Theorem A (size form of [JMNW, Thm 1.1]).** With N weighted variables and total size S, minimum weight is found in 2^{O(N log t/t + t³S/√log S)}·poly(S, log W) for every 2 ≤ t ≤ polylog S. In particular, N = O(S/√log S) gives the unweighted rate 2^{O(S/√log S)} for arbitrary binary weights | PROVED MODULO [JMNW] lemmas and #2 |
| 4 | **Covering lower bound.** For every K ≥ 2 there are sparse CSPs on N variables, with constraints of arity O(K log K), such that every family 𝒜 ⊆ K·F with F = ∪_{a∈𝒜} R_F(a,K) has \|𝒜\| ≥ 2^{N/(4K)}. Since A₁ = F always holds, [JMNW]'s invariant forces this many representatives in round 1 | PROVED (unconditional) |
| 4′ | **Ceiling for the method.** With #4, any algorithm that keeps [JMNW]'s invariant with K-sums and certifies membership with K copies of the instance, charged at the engine's rate 2^{Θ(n/√log n)}, takes time ≥ 2^{Ω(N/(log N)^{1/4})}. This strengthens Obstruction R′ of the second package above from the analysis to the representation | OBSTRUCTION (proved in this cost model) |
| 5 | **Closure axioms (black box).** A class of constraint systems with decision time 2^{s/f(s)} that is closed under (G1) unary fixing, (G2) column-sum composition, (G3) a modular window constraint at cost O(N), and (G4) linear-size GF(2) circuits has minimum-weight search with binary weights in 2^{O(N log f/f^{1/4})}. High arity is what makes (G3) cost O(N) | PROVED (abstraction of [JMNW]'s proof) |
| 6 | Weighted soft-constraint **Max-CSP** on sparse instances (binary weights on constraints) | PROVED MODULO Thm A |
| 7 | **Minimum-weight k-SAT at any density** (fixed k, binary variable weights), and **weighted independent set / vertex cover on arbitrary graphs**, in 2^{O(n log log n/(log n)^{δ_k})} for some δ_k > 0 | PROVED MODULO [IPZ/CIP], Thm A |
| 8 | Max-weight, negative, rational and lexicographic objectives; a budget constraint whose weights have ≤ cS^{9/10} bits | PROVED |
| 9 | A fan-in-N threshold gate with weights of ≤ cN^{9/10} bits costs O(N) wires in the tensor engine. This answers open question 3 of SubexponentialCountingEngineInGeneralForm. #SAT for threshold circuits of any depth with W wires and such weights runs in 2^{O(W/√log W)} | PROVED MODULO [OpenAI, Thm D.1]; the grouping is [JMNW, Lemma 2.4]'s |
| 10 | Independent check of the [KKN] group count: z = O(n^{1/3}) groups, stated in [KKN] §5. This removes the flag on Theorem B of TSPFineGrainedAndParameterisedLandscape, and the indicator-free TSP bound holds for log W ≤ c·n^{2/3} | VERIFIED from source |
| 11 | Counting optimal solutions, derandomisation and polynomial space for long weights (> S^{9/10} bits); real weights | OPEN (obstructions stated) |

---

## 1. Audit of [JMNW] §2

The audit uses the LaTeX source (arXiv e-print, file newMain.tex), because the text extraction loses ∈, ⊆, Σ and √.

### 1.1 Theorem 2.1 as used

[JMNW] state: *sparse CSP on n variables in time 2^{O(n/√log n)}*. A sparse CSP has arity ≤ n^{9/10}, Σ|S_i| = O(n) and constraints evaluable in n^{O(1)}. This matches [KKN, Theorem 2.2] word for word, including "deterministic, N^{O(1)} space". [KKN, App. A] prove it by building a bipartite Boolean tensor network. Constraint vertices c_j carry f_j. Occurrence vertices b_{ij} are chained per variable through equality vertices. Then they apply [OpenAI, Thm D.1] with s = 2N and P = N+1. The contraction Z equals the number of satisfying assignments of the occurring variables, and Z < 2^{N+1}, so Z mod 2^{N+1} = Z. Three consequences:

1. **Attribution.** The proof of Theorem 2.1 uses only OpenAI's Theorem D.1. [Anthropic] is cited alongside it but is not used in the derivation.
2. **Counting comes for free.** The algorithm computes the exact number of solutions, not only whether one exists. We use this in §3 and §5.
3. **Uniform constants.** The O(·) in Thm D.1 depends on the constant C bounding vertices and edges by Cs. [JMNW] therefore need Σ|S_i| ≤ c·n with c uniform over all the instances they build. We checked each construction. Lemma 2.4 (K copies plus N column constraints of arity K plus O(√N log N) auxiliaries) has ratio ≤ c+2. The sampler (t copies of J, N constraints of arity t+q, O(N log t) gates of arity 3) has ratio ≤ c+3. Compress (K−t copies plus N constraints) has ratio ≤ c+1. All maximum arities are ≤ (size)^{9/10}. **Uniformity holds.**

If an engine with an extra log log factor were substituted, Theorem 1.1 would be unchanged: the factor is absorbed in N log t/t.

### 1.2 Lemma by lemma

- **Lemma 2.2** (2OPT_j ≤ OPT_{j+1} ≤ 2OPT_j + N, and A_{j+1} ⊆ A_j): correct as written.
- **Lemma 2.3** (represented x satisfy 0 ≤ w^{(j)}(x) − OPT_j ≤ KN). Correct. It uses only w^{(j)}(x_i) ≥ OPT_j for the arbitrary witnesses x_i ∈ F. This one-sided bound is the order-theoretic heart of the method; see the exact-target counterexample in the first package above.
- **Lemma 2.4.** P = 2KN + N + 1 bounds the window 0 ≤ w^{(j+1)}(x) − 2OPT_j ≤ 2KN + N, so reduction mod P is exact. There are √N groups with λ = ⌈log P⌉ bits each, and arity O(K + √N log N). Correct. For a = ⋆ (the case j = 0) use I itself.
- **Invariant and equation (eq:weighted-interval).** For U ≤ OPT_{j+1} + N the right-hand side lies in A_{j+1} ⊆ A_j, which is covered. The minimum over a of r_a equals OPT_{j+1} − 2OPT_j. Inductive step: D ⊆ tA_{j+1}, then compress gives 𝒜′_{j+1} ⊆ tD ⊆ t²A_{j+1} = KA_{j+1}. Correct.
- **Lemma 2.5 (represent).** GMR with k = t identical summands gives |tE|^{t−1} ≤ |(t−1)E|^t, so |x + (t−1)E| ≥ M/L with L = ⌈(t+1)^{N/t}⌉. *Isolation constant:* for x ∈ T, Pr[h(x) = 0 and no other y ∈ S has h(y) = 0] ≥ 2^{−(j+2)}(1 − (|S|−1)2^{−(j+2)}) ≥ 2^{−(j+3)}. These events are disjoint, so the probability is ≥ |T|2^{−(j+3)} > |T|/(4|S|), which is better than the cited 1/8. On the isolation event the "largest satisfiable r" is ≥ j+2, and the sampler necessarily returns the isolated z. Union bound: 2^N(1 − 1/(8L))^{8L(N+b)} ≤ 2^{−b}. Correct.
- **Lemma 2.10 and Lemma 2.6 (compress).** If u_1 + … + u_t = z with u_i ∈ D ⊆ tF, then z − u_i ∈ (t−1)tF = (K−t)F, so every u_i ∈ C_z and p_z ≤ (|C_z|/|S|)^t. The power-mean inequality gives Σ p_z^{1+1/t} ≥ |tS|^{−1/t} ≥ L^{−2}. Hence E|S_{i+1}| ≤ (1 − L^{−2})|S_i|, and with |D| ≤ (t+1)^N ≤ 2^b, Markov's inequality gives failure ≤ 2^{−b}. Correct.
- **Probability.** There are ≤ ℓ((K+1)^N + 1) calls and b = ⌈N log(K+1) + log(12ℓ)⌉, so the failure probability is ≤ 1/12 + 1/6 (Markov on the rejection-sampling time). Correct.
- **Running time.** Represent queries have Θ(nt) = Θ(t³N) variables; compress queries have O(KN). The total is 2^{O(N log t/t + t³N/√log N)}.

### 1.3 Where 1/18 and 1/36 come from

[JMNW] fix t = ⌈(log N)^{1/18}⌉ so that √log N = Θ(t⁹). Then t³N/√log N = N/t⁶, which is negligible. The balance condition is only t⁴ ≲ √log N. The resulting exponents 1/8 for CSP and 1/16 for TSP are in both earlier packages, and we confirm the computation. 1/36 = (1/18)/2 comes from balancing the sparsification count (n/r)log r against the CSP cost on N = O(nr) variables, which gives r = t^{1/2} up to log factors.

### 1.4 Minor issues (none affects correctness)

- The text after Algorithm 1 calls Theorem 2.1 "Lemma 2.1" in two places.
- In the proof of Lemma 2.4, "2(w^{(j)} x) − OPT_j)" is missing a parenthesis.
- §2.1 says "in each round 1 ≤ j < ℓ", but the algorithm starts at j = 0 with 𝒜′_0 = {⋆}.
- **Load-bearing citation.** The sampler needs a pairwise-independent h : {0,1}^d → {0,1}^{d+2}, with d = N⌈log(t+1)⌉, computed by an O(d)-gate circuit. A Toeplitz or matrix hash has Θ(d²) gates and would make the CSP non-sparse. A field-multiplication hash costs d·log d gates, which already destroys the rate, since 2^{N log N/√log N} is superexponential. So [BIR, Thm 21], or an equivalent linear-size universal hash (linear-size constructions go back to Ishai–Kushilevitz–Ostrovsky–Sahai, 2008), is essential. It is not a convenience.

**Verdict on [JMNW] §2: correct.**

---

## 2. Size-form decision and Theorem A

**Proposition 2.1 (size form).** Let I be a CSP of size S ≥ 2 in which every scope satisfies |S_j| ≤ S^{9/10} and every f_j is polynomial-time. Then the number of satisfying assignments can be computed in 2^{O(S/√log S)}·poly(S, D) time and poly space, where D is the description length. The same bound holds for decision and, by self-reduction, for search.

*Proof.* Build [KKN]'s tensor network. It has ≤ 3Σ|S_j| ≤ 3S vertices and edges, and maximum degree ≤ max(3, S^{9/10}). Apply [OpenAI, Thm D.1] with s := S, C := 3 and P := #vars + 1 ≤ s. Then multiply by 2^{#free variables}. ∎

The repository package SubexponentialCountingEngineInGeneralForm (its statement 2) already records "#CSP of total length L in 2^{O(L/√log L)}". Proposition 2.1 is that statement with the degree cap made explicit. The new point is how it is used below: covering cost and query cost scale with different parameters.

**Theorem A.** Let I be a CSP of size S with arity ≤ S^{9/10}/2, and let N of its variables carry weights in {0,…,W}, the rest weight 0. For every integer 2 ≤ t ≤ (log S)^{O(1)}, a minimum-weight solution can be found with probability ≥ 2/3 in time

  poly(S, log W) · 2^{O(N log t / t + t³ S/√log S)}.

*Proof.* Run [JMNW]'s proof unchanged, with the N weighted variables as the visible ones. All sumsets, R_F(·,·) and covering arguments live in {0,…,K}^N, so L = ⌈(t+1)^{N/t}⌉ and b = ⌈N log(K+1) + log(12ℓ)⌉ depend only on N. Every CSP built has size O(t³S):
- Lemma 2.4: KS + KN + O(√N log N).
- Sampler: t·(that) + N(t+q) + O(Nq).
- Compress: (K−t)S + (K−t)N.

Every arity is ≤ (size)^{9/10}. Each query therefore costs 2^{O(t³S/√log S)} by Proposition 2.1. The number of queries is poly(S, log W)·2^{O(N log t/t)}, as in [JMNW]. ∎

**Corollary A1.** With S = Θ(N) and t = ⌈(log N)^{1/8}⌉ we recover the 1/8 exponent of the earlier packages.

**Corollary A2 (few weighted variables).** If N ≤ S/√log S, take t = 2. Then minimum weight with *arbitrary binary weights* runs at the unweighted rate 2^{O(S/√log S)}. More generally the exponent is N log t/t + t³S/√log S. For example, a large hard CSP with soft constraints on a sublinear set of decision variables loses nothing to the weights.

---

## 3. Covering lower bound for the representation

For E ⊆ {0,1}^N and k ≥ 1, let cov_k(E) be the least |𝒜| with 𝒜 ⊆ kE and E = ∪_{a∈𝒜} R_E(a,k).

*Remark (GMR is not always tight).* For the cube E = {0,1}^N and t ≥ 2, the all-ones vector u = **1** ∈ tE satisfies R_E(**1**, t) = E, because **1** − x ∈ (t−1)E for every x. So cov_t = 1, while the sampler's analysis pays (t+1)^{N/t}. The true cost of the method is governed by cov, which can still be large:

**Proposition 3.1.** Let k ≥ 2, b := ⌈4k(1 + log k)⌉, and N a multiple of b. There is a sparse CSP on N variables, made of N/b constraints of arity b on disjoint blocks, whose solution set F satisfies cov_k(F) ≥ 2^{N/(4k)}.

*Proof.* *Step 1 (a B_k set in {0,1}^b).* Let m₀ := 2^{⌊b/(2k)⌋−1} and draw v_1, …, v_{m₀} uniformly and independently from {0,1}^b. Call two distinct k-multisets of indices *bad* if their vector sums in Z^b are equal. Cancel common indices. This leaves disjoint nonempty multisets with multiplicities c, d, and the equation Σ c_i v_i = Σ d_i v_i. Fix an index i with c_i > 0 and condition on all other vectors. Then each coordinate of v_i satisfies c_i·(v_i)_r = (known value), which has at most one solution in {0,1}. So the probability is ≤ 2^{−b}. There are ≤ m₀^{2k} ≤ 2^{b−2k} pairs, so the expected number of bad pairs is < 1. Fix an outcome with none, and let E₀ := {v_i}. All k-multisets from E₀ have distinct sums; in particular the v_i are distinct. Also |E₀| = m₀ ≥ 2^{2(1+log k)−1} = 2k².

*Step 2 (the CSP).* Split [N] into m := N/b blocks and impose x_β ∈ E₀ on each block β. The constraint is a table of 2k² rows of length b, so it is polynomial-time, and F = E₀^m.

*Step 3 (each representative covers few points).* Let a ∈ kF and x ∈ R_F(a,k), so a = x + y_2 + … + y_k with y_i ∈ F. On each block, a_β is the sum of the k-multiset {x_β, y_{2,β}, …, y_{k,β}} ⊆ E₀. By the B_k property this multiset is determined by a_β, and x_β is one of its ≤ k members. Hence |R_F(a,k)| ≤ k^m, and

  cov_k(F) ≥ |F|/k^m = (m₀/k)^m ≥ 2^{m(b/(2k) − 1 − log k)} ≥ 2^{m(1 + log k)} ≥ 2^{N/(4k)}. ∎

**Corollary 3.2.** For any weights, A₁ = {x ∈ F : w^{(1)}(x) ≤ OPT₁ + N} = F, because w^{(1)}(x) ≤ N. So any run that maintains [JMNW]'s invariant (3) with K-sums writes ≥ 2^{N/(4K)} vectors in round 1 on the instances of Proposition 3.1. (Use weights with ℓ ≥ 2 bits, e.g. all w_i = 2, so that round 1 occurs.)

**Corollary 3.3 (ceiling, cost model).** Suppose, in addition, that membership in R_F(a,K) is certified by K copies of the instance, as in [JMNW, Lemma 2.4]. Suppose also that each query on n variables costs 2^{Θ(n/√log n)}. This rate is the worst case for the engine as specified (SubexponentialCountingEngineInGeneralForm, statement 6). Then the time is ≥ 2^{max(N/(4K), Ω(KN/√log N))} ≥ 2^{Ω(N/(log N)^{1/4})} for every K.

**Relation to Obstruction R′.** R′ (in TSPFineGrainedAndParameterisedLandscape) bounds the analysis: it assumes that the GMR coverage bound is what the algorithm pays. Proposition 3.1 shows that no cleverer covering procedure can avoid the 2^{N/(4K)} term. It is a property of K-sum representations of genuine sparse-CSP solution sets. [JMNW] reach (log N)^{1/8}. The gap to the ceiling (log N)^{1/4} is the factor t in the nested t·K copies of the sampler, and closing it is question 3 of the first package above.

---

## 4. What the method needs: closure axioms

Let 𝒞 be a class of instances J, each with a size s(J), N visible Boolean variables and projection F(J) ⊆ {0,1}^N. Fix a constant c. Assume:

- **(G0) Decision.** Emptiness of F(J) is decided in time T(s) = 2^{s/f(s)}, with f nondecreasing.
- **(G1) Self-reduction.** Fixing a visible variable keeps the instance in 𝒞, at size +c.
- **(G2) Column sums.** For J_1, …, J_k ∈ 𝒞 and c⃗ ∈ {0..k}^N, some instance of size ≤ Σ s(J_i) + ckN projects onto {x¹ : ∃x^i ∈ F(J_i), Σx^i = c⃗}. Some instance of the same size has as its visible variables the binary encoding of Σx^i.
- **(G3) Modular window.** For v ∈ Z_P^N with P ≤ N^c and an interval I, the conjunction of J with [Σ v_i x_i mod P ∈ I] has size ≤ s(J) + cN.
- **(G4) Linear hashing.** A GF(2) circuit of m gates on visible inputs, together with output-prefix constraints, adds ≤ cm to the size.

**Theorem G.** Under (G0)–(G4), minimum weight over F(I) with weights in {0..W} can be found with probability 2/3 in poly(s, log W)·2^{O(N log t/t)}·T(c′t³s(I)) time for every t. If s(I) = O(N), taking t = f^{1/4} gives 2^{O(N log f/f^{1/4})}.

*Proof.* [JMNW]'s algorithm uses exactly these operations:
- Lemma 2.4 uses (G2) and (G3).
- The sampler uses (G2) with binary encoding, (G4), and (G1) for the output.
- Compress uses (G2).
- The final assignment uses (G1).

Linear-size pairwise-independent hash circuits exist [BIR], so (G4) suffices. The accounting is as in Theorem A. ∎

The exponent rule f ↦ f^{1/4} is the transfer law of SemiringsAndCancellationInSubexponentialTSP (its Theorem 2). Theorem G adds the explicit closure conditions. Three remarks on necessity:

- **(G3) is where high arity matters.** In a bounded-arity class such as k-CNF taken as a closed class, the natural encodings of a modular window with P = poly(N) (running counters, adder trees) use Θ(N log N) auxiliary variables. At an engine rate of √log that cost is fatal: 2^{N log N/√log N}. Sparse CSPs with arity N^{9/10} pay O(N), through √N groups of arity √N. We do not have a lower bound showing that bounded-arity encodings must cost N log N. Instances of k-CNF themselves are, of course, sparse CSPs.
- **(G2) cannot be avoided inside the representation framework,** by §3.
- **The one-sided bound is not an axiom about 𝒞.** It is a property of the objective: minimisation, as opposed to exact targets. See §5.3.

---

## 5. Extensions

### 5.1 Objectives (PROVED)

- Max-weight: complement the variables.
- Negative weights: complement those variables ([JMNW], footnote 4).
- Rational weights: clear denominators. The binary length stays polynomial.
- Lexicographic (w_1, …, w_k): use w := Σ_i 2^{B_i} w_i with B_i exceeding the bit length of the lower-order part. ℓ grows additively.

### 5.2 Soft constraints: weighted Max-CSP (PROVED MODULO Thm A)

Let I be a sparse CSP whose constraints are each either hard or soft, with soft constraint j having violation cost c_j ∈ {0..W}. Add a fresh variable v_j for each soft constraint, replace f_j by f_j ∨ v_j on scope S_j ∪ {v_j}, and give v_j weight c_j. The new size is ≤ 2S (p ≤ Σ|S_j|), and the arity grows by 1. A minimum-weight solution minimises total violated cost. Theorem A applies with N = #soft constraints. Example: weighted Max-k-SAT with m = O(n) clauses runs in 2^{O(n log log n/(log n)^{1/8})}. If the costs have ≤ cS^{9/10} bits, the window theorem of the first package gives the √log rate. If there are only O(S/√log S) soft constraints, Corollary A2 gives the √log rate for any costs.

### 5.3 Budgets and exact targets

- **Budget with short weights (PROVED).** "Minimise w₁ subject to w₂(x) ≤ B", where w₂ has ≤ cS^{9/10} bits and w₁ is arbitrary binary. Add the constraint w₂(x) ≤ B to I by an adder tree (§5.6). This adds O(S) to the size, and the auxiliary values are determined by x. Then apply Theorem A.
- **Two binary objectives (OBSTRUCTION).** Take F = {0,1}^N, w₁ = −v, w₂ = v and B = T. The optimum equals −T iff the Subset Sum instance (v, T) is a yes-instance. So 2^{o(N)} for this problem with Θ(N)-bit weights would put Subset Sum with N items in 2^{o(N)}. That is open: the best worst-case bound is about 2^{N/2} (Horowitz–Sahni; Schroeppel–Shamir), and the former ETH-based lower bound is void. The exact-target version contains Subset Sum in the same way. The first package above gives the matching counterexample to Lemma 2.3 for exact windows.

### 5.4 Minimum-weight k-SAT at any density; weighted MIS and vertex cover (PROVED MODULO IPZ/CIP and Thm A)

The sparsification lemma preserves solution sets. For every ε, a k-CNF φ on n variables satisfies sol(φ) = ∪_{i ≤ 2^{εn}} sol(ψ_i), where each ψ_i is a k-CNF with ≤ (k/ε)^{c_k}n clauses, and the ψ_i can be listed in 2^{εn}poly time [IPZ/CIP]. Hence min_{sol(φ)} w = min_i min_{sol(ψ_i)} w. Apply Theorem A to each ψ_i, with S ≤ (k/ε)^{c_k}kn and N = n. The total time is 2^{εn}·2^{O(n log t/t + t³(k/ε)^{c_k}n/√log n)}. Taking ε = 1/t and t = (log n)^{δ_k} with δ_k := 1/(2(4 + c_k)) gives

  2^{O_k(n log log n/(log n)^{δ_k})}.

For k = 2: minimum-weight 2-SAT, and so weighted vertex cover and weighted maximum independent set (VC on G, complemented) with binary vertex weights on **arbitrary, dense** n-vertex graphs, are solvable in 2^{o(n)}. The unweighted cases already followed from the ETH refutations through IPZ's SERF-completeness. The binary-weighted, dense-graph versions need the min-weight transfer, and the point here is that sparsification commutes with minimisation. If the weights have ≤ cn^{9/10} bits, the window theorem replaces Theorem A and δ improves to a constant depending only on c_k.

### 5.5 Counting optimal solutions

- **Short weights (PROVED MODULO Prop. 2.1).** Build the adder-tree CSP I_T for "w(x) ≤ T" (§5.6). Its auxiliary values are determined by x. Then #{x ∈ sol(I) : w(x) = OPT} = #sol(I_{OPT}) − #sol(I_{OPT−1}), with both counts exact by Proposition 2.1. Counting exact-weight solutions works the same way.
- **Long weights (OPEN).** The represented sets R_F(a,K) overlap, and counting their union needs inclusion–exclusion over 2^{|𝒜′|} terms, or a universal quantifier ("x not represented by a"). This agrees with obstruction (b) of the first package.

### 5.6 The adder tree, and threshold gates (PROVED MODULO Thm D.1)

Let λ := ℓ + ⌈log(N+1)⌉. Partition the weighted variables into ⌈N/λ⌉ groups of size ≤ λ. Give each group λ auxiliary bits y_B and the constraint val(y_B) = Σ_{i∈B} w_i x_i, of arity ≤ 2λ. Add a binary tree of adders val(y_v) = val(y_left) + val(y_right), each of arity 3λ, and a root test of arity λ. In total this adds ≤ 2N + 2λ variables and ≤ 5N + 5λ to Σ arity, with maximum arity 3λ. So for λ ≤ cS^{9/10} the result is a sparse CSP. This is the window theorem's construction (first package, Theorem 1), with [JMNW, Lemma 2.4]'s grouping. A different reading of it:

**Corollary 5.1 (threshold gates in the tensor engine).** A threshold gate g = [Σ_{i≤n} w_i x_i ≥ θ] of fan-in n with weights of ℓ ≤ c n^{9/10} bits can be written as a sparse CSP with O(n) auxiliary variables and O(n) total scope, hence O(n) wires in [OpenAI]'s tensor network. If n ≤ S^{9/10}, a single constraint already suffices. So #SAT for threshold circuits of **any depth** with W wires and weights of ≤ cW^{9/10} bits runs in 2^{O(W/√log W)}. This beats 2^n when W ≤ c′n√log n.

Effect on earlier entries:
- It answers open question 3 of SubexponentialCountingEngineInGeneralForm ("an encoding of a fan-in-n threshold gate into the tensor engine using o(n√log n) wires … none is known"). The answer is O(n) wires, for weights up to 2^{cn^{9/10}}.
- It refines that package's statement 8 ("threshold gates of large fan-in break this rule"), which is false for the tensor engine with such weights.
- It extends Theorem 2.1 of ThresholdGatesInTheETHCountingEngine, which covers depth 2, fan-in ≤ n^{0.9}, polynomial weights and the §3–4 routine. The extension is to any depth and fan-in and exponential weights, via Appendix D.
- The wire threshold n√log n of LimitsOfTheETHRefutingCounterForLowerBounds is unchanged, so no new circuit lower bound follows.

### 5.7 Polynomial space and derandomisation

For short weights (λ ≤ cS^{9/10}) the whole algorithm is binary search plus self-reduction over a deterministic, polynomial-space engine, so it is **deterministic and uses polynomial space** (PROVED MODULO Prop. 2.1). For long weights both questions are OPEN:
- The list 𝒜′_j has 2^{Θ(N log t/t)} entries, and by Proposition 3.1 some instances force 2^{N/(4K)} of them. So polynomial space would need a different, non-list representation.
- Derandomising represent with conditional expectations would need, for each seed prefix, the probability that some x ∈ E stays unrepresented. That is a union over 2^N events, with no CSP encoding that we know of.

### 5.8 Real weights (OPEN)

Bit-scaling needs binary expansions. In a real-RAM model with comparisons, the argmin depends only on the signs sign(w·(x−y)), and there is an integer weight vector with O(N log N) bits in the same cell of the arrangement. Computing it from real input with poly(N) operations is not known to us. (Frank–Tardos needs rational input and gives O(N³) bits, which exceeds the window anyway.)

---

## 6. Cross-checks with the earlier packages

- **Exponents.** Our accounting gives 1/8 for CSP and 1/16 for TSP. This agrees with SemiringsAndCancellationInSubexponentialTSP, Theorem 2, and TSPFineGrainedAndParameterisedLandscape, Theorem R.
- **Window theorem.** Same construction as our §5.6. Our version also gives exact counting and exact-weight decision via Proposition 2.1. The first package notes that the count follows too, given a counting engine; Proposition 2.1 confirms that Theorem 2.1's engine is one.
- **TSP with short weights.** The [KKN] source states the group count explicitly: "Partition V(G) into z = O(n^{1/3}) groups Q_1, …, Q_z of size at most n^{2/3}" ([KKN] §5, encoding of a tour). This settles the flag in TSPFineGrainedAndParameterisedLandscape, Theorem B. Its indicator-free construction adds zλ = O(n^{1/3}(ℓ + log n)) auxiliaries, so its hypothesis log W ≤ √n relaxes to log W ≤ c·n^{2/3}. The top test must then use a binary adder tree (arity 3λ) rather than one constraint of arity zλ. The conclusion, 2^{O(n (log log n)²/√log n)} and deterministic if [JMNW] Lemma 3.1 is, is unchanged. It is faster than Corollary 1′ of the first package, which keeps edge indicators and so gets (log n)^{1/4}.
- **Ceiling.** §3 strengthens Obstruction R′(a) from the published accounting to the representation itself.

## 7. Open questions

1. **Close (log N)^{1/8} vs (log N)^{1/4}.** Can represent sample t-sums of A_{j+1} with O(K) rather than O(tK) copies, for example by certifying membership with one shared K-copy block?
2. **Long weights at the unweighted rate.** By §3, any method reaching √log for weights of ≫ N^{9/10} bits must leave K-sum representations. Is there an argmin-preserving weight reduction relative to a sparse CSP F (not to all of {0,1}^N) down to N^{9/10} bits?
3. **Tight covering numbers.** What is max cov_k(F) over sparse-CSP solution sets F ⊆ {0,1}^N? It lies between 2^{N/(4k)} (Proposition 3.1) and the sampler bound O(N·(k+1)^{N/k}). Is the log k in the exponent real?
4. **Bounded arity.** Is there a 3-CNF encoding of a modular window Σ v_i x_i mod P ∈ I (P = poly(N)) with o(N log N) auxiliary variables? If not, Theorem G does not apply to bounded-arity classes taken as closed classes.
5. Counting minimum-weight solutions and polynomial space for long weights (§5.5, §5.7).

## Credits

- A. Jabal Ameli, N. Mohrin, J. Nederlof, S. Wang, arXiv:2612.27184 (2026). Theorems 1.1, 1.2, 2.1 and Lemmas 2.2–2.10, 3.1, 4.1 are theirs. Theorem A and Theorem G are re-readings of their proof.
- T. Koana, S. Kumabe, J. Nederlof, arXiv:2612.05927 (Theorem 2.2 and its appendix proof; Lemma 5.5 tour encoding; container lemma).
- OpenAI, *The Exponential Time Hypothesis is False* (Oct 2026), Theorem D.1. Anthropic, *A 2^{o(n)} time algorithm for 3-SAT*, hexagon:2610.00577 (Oct 2026).
- K. Gyarmati, M. Matolcsi, I. Z. Ruzsa (Combinatorica 2010). M. Brehm, Y. Ishai, N. Resch (ITC 2026). Y. Ishai, E. Kushilevitz, R. Ostrovsky, A. Sahai (STOC 2008, linear-size hashing). D. Aharonov, M. Ben-Or, F. Brandão, O. Sattath (Quantum 2022).
- R. Impagliazzo, R. Paturi, F. Zane (JCSS 2001); C. Calabro, R. Impagliazzo, R. Paturi (2006): sparsification.
- E. Horowitz, S. Sahni (1974); R. Schroeppel, A. Shamir (1981): Subset Sum. A. Frank, É. Tardos (1987).
- Earlier packages in this repository: SemiringsAndCancellationInSubexponentialTSP; TSPFineGrainedAndParameterisedLandscape; SubexponentialCountingEngineInGeneralForm; ThresholdGatesInTheETHCountingEngine; LimitsOfTheETHRefutingCounterForLowerBounds.
