# Long weights, counting and exact targets after subexponential TSP: which barriers break

**Status: Informal, for review.**

This package attacks the open frontier left by the subexponential TSP algorithm of A. Jabal Ameli, N. Mohrin, J. Nederlof and S. Wang (arXiv:2612.27184, cited as [JMNW]) and the container method of T. Koana, S. Kumabe and J. Nederlof (arXiv:2612.05927, cited as [KKN]). We take four questions in turn. Can long weights (more than N^{9/10} bits) be handled at the unweighted rate 2^{O(N/√log N)}? Can the exponent (log N)^{1/8} of the weighted sparse CSP algorithm reach the (log N)^{1/4} ceiling? Is Subset Sum with Θ(n)-bit numbers in 2^{o(n)}? Can optimal solutions be counted when weights are long?

Long weights at the unweighted rate are possible whenever the objective takes at most 2^{cN^{9/10}} distinct values on the solution set, with no restriction on the bit length. The proof hashes the weights modulo a random prime, which is not a K-sum representation, so the covering lower bound of the earlier package does not apply. The TSP version reaches the Hamiltonicity rate when tours take at most 2^{cn^{2/3}} distinct weights. With real coefficients we can still solve any objective that is a combination of d short integer objectives, under dβ ≤ cN^{9/10} (β is defined in Theorem 2), and we can compute whole Pareto sets. Splitting the adder tree into slices extends the window theorem to ℓ = N^{9/10}g^{19/10} bits at rate 2^{O(gN/√log N)}, and extends TSP to log W ≤ h n^{2/3}.

Three negative results. No weight compression that ignores the solution set can reach the window, even randomized, so Frank–Tardos cannot be combined with the window theorem. It does make [JMNW] strongly subexponential. Within the represent-and-compress framework, (log N)^{1/8} is optimal: compression by explicit sums multiplies folds, and each extra unit of fold is paid for in copies. Subset Sum is equivalent under 2^{o(n)} reductions to exact-weight 3-SAT, Knapsack, bicriteria minimum-weight 3-SAT and exact-weight sparse k-CSP. Under Weak ETH its exponent is min(n, ℓ)^{1±o(1)}.

For counting, approximate counting of minimum-weight solutions within a factor 1 + ε is subexponential for arbitrary binary weights. Exact counting is possible in the few-values regime.

## Cited inputs and conventions

- **[JMNW]** arXiv:2612.27184: Theorem 1.1 (weighted sparse CSP), Theorem 2.1 (sparse CSP decision in 2^{O(n/√log n)}), Lemmas 2.2–2.10, Lemma 3.1 (TSP sparsification keeping a minimum-weight tour), Lemma 4.1.
- **[KKN]** arXiv:2612.05927: Theorem 2.2 and Appendix A (the sparse CSP engine from Boolean tensor contraction), Lemma 5.5 (the tour encoding, with z = O(n^{1/3}) groups).
- The refutations of the Exponential Time Hypothesis: OpenAI, *The Exponential Time Hypothesis is False* (October 2026), Theorem D.1 (deterministic Boolean tensor contraction); Anthropic, *A 2^{o(n)} time algorithm for 3-SAT* (2026). We use them as established results. **Weak ETH**: for every δ > 0, 3-SAT on n variables has no 2^{O(n^{1−δ})} algorithm. It is not refuted, and we use it only as a named hypothesis.
- Earlier packages in this repository, cited by name: *BitScalingWeightedCSPAuditAndCoveringBound* (size-form decision and exact counting, Proposition 2.1; Theorem A; the covering lower bound cov_K ≥ 2^{N/(4K)}, Proposition 3.1); *SemiringsAndCancellationInSubexponentialTSP* (the window theorem, Theorem 1; the exponent transfer law); *TSPFineGrainedAndParameterisedLandscape* (Theorem B: TSP with log W ≤ c·n^{2/3} at the Hamiltonicity rate; Theorem R: exponents 1/8 and 1/16); *WhichProblemsBecomeSubexponentialAfterTSP*; *WeakETHClassAndCountingBarriersAfterSubexponentialTSP* (Proposition 1S: Weak ETH ⇒ no 2^{O(n^{1−δ})} Subset Sum; the no-all-witness sparsification bound).
- A. Frank, É. Tardos, *An application of simultaneous Diophantine approximation in combinatorial optimization*, Combinatorica 7 (1987) [FT]. M. Sipser (STOC 1983) and L. Stockmeyer (STOC 1983), approximate counting with hashing; M. Jerrum, L. Valiant, V. Vazirani (TCS 1986). M. Brehm, Y. Ishai, N. Resch (ITC 2026), Theorem 21 [BIR]: linear-size pairwise-independent hash circuits. R. Impagliazzo, R. Paturi, F. Zane (JCSS 2001) and C. Calabro, R. Impagliazzo, R. Paturi (2006) [IPZ/CIP]: sparsification. R. Karp (1972) and the standard 3-SAT → Subset Sum reduction. E. Horowitz, S. Sahni (1974). K. Bringmann (SODA 2017), Õ(n + T) Subset Sum. Chebyshev's bound π(2x) − π(x) ≥ x/(3 ln x) for large x.

**Conventions.** A *sparse CSP* has N visible Boolean variables, possibly auxiliary variables, constraints of arity ≤ (size)^{9/10} evaluable in polynomial time, and size S = #variables + Σ|scopes| = O(N). F ⊆ {0,1}^N is the projection of its solution set onto the visible variables. The *engine* is the size-form decision and exact counting algorithm: 2^{O(S/√log S)}·poly for size S (*BitScalingWeightedCSPAuditAndCoveringBound*, Proposition 2.1, which rests on OpenAI Theorem D.1 through [KKN, Appendix A]). An *adder tree* for a linear form Σ u_i x_i with values below 2^β uses groups of ≤ g visible variables, a constraint "β fresh bits = group sum" per group, and a binary tree of β-bit adders (arity 3β). It adds ≤ 2⌈N/g⌉β auxiliary variables and O(N + (N/g)β) scope, and every auxiliary value is determined by x (*SemiringsAndCancellationInSubexponentialTSP*, Theorem 1). The same tree works modulo a prime p, with β = ⌈log₂ p⌉ ([JMNW], Lemma 2.4).

## Results (most important first)

| # | Statement | Status |
|---|---|---|
| 1 | **Few values, any length.** If w takes at most V distinct values on F and log₂ V ≤ cN^{9/10}, then min-weight sparse CSP (value, a minimiser, and the exact number of minimisers) is solved in 2^{O(N/√log N)}·poly(N, log W). There is no bound on log W beyond log log W ≤ cN^{9/10}. Method: reduce w modulo a random prime of cN^{9/10} bits and enumerate residue classes | PROVED MODULO the engine and Chebyshev's prime bound (deterministic, by trying every prime in the interval; Remark 5) |
| 1a | Same with w = 2^B w_hi + w_lo, where w_hi has ≤ 2^{cN^{9/10}} values on F and w_lo has ≤ cN^{9/10} bits | PROVED MODULO as 1 |
| 1T | **TSP whose tours take ≤ 2^{c n^{2/3}} distinct weights**, for arbitrary binary weights, at the Hamiltonicity rate 2^{O(n(log log n)²/√log n)}. Examples: edge weights from a set of d ≤ cn^{2/3}/log n arbitrary integers; w = Σ_{k≤d} λ_k u_k with integer λ_k of any length and b-bit u_k, d(b + log n) ≤ cn^{2/3} | PROVED MODULO [JMNW, Lemma 3.1], the [KKN] encoding as used in Theorem B of *TSPFineGrainedAndParameterisedLandscape*, the engine |
| 2 | **Factored real weights and Pareto sets.** For w = Σ_{k≤d} λ_k u_k with real λ_k and b-bit integer u_k, put β = b + ⌈log₂ N⌉ + 2. If dβ ≤ cN^{9/10}, min-weight sparse CSP with counting runs in 2^{O(N/√log N)}, on a real RAM for the λ part. The image Φ(F) ⊆ Z^d, and hence the exact Pareto set of d short objectives with multiplicities, is computed in the same time. When the u_k have disjoint supports (for example, d distinct real weight values), the time is 2^{O(dβ + N/√log N)} | PROVED MODULO the engine |
| 3 | **Sliced window.** Weights of ℓ bits are handled exactly (value, minimiser, count) in 2^{O(max(N, (Nℓ)^{10/19})/√log N)}. So the √log rate is kept up to ℓ = O(N^{9/10}), the general-weight rate (log N)^{1/8} is beaten up to ℓ = N^{9/10}(log N)^{57/80}, and the time stays subexponential for ℓ = o(N^{9/10}(log N)^{19/20}). **TSP:** log W ≤ h·n^{2/3} gives 2^{O(n(h + (log log n)²)/√log n)} | PROVED MODULO the engine (and, for TSP, the inputs of 1T) |
| 4 | **Oblivious compression is impossible.** A weight compressor that does not look at F must keep every comparison on two-point and "at most one" sparse CSPs. Then for w = (1, 2, …, 2^{N−1}) it outputs weights of ≥ (N−1)/3 − 1 bits with probability ≥ 1/6, even if randomized, and ≥ N − 1 bits if deterministic. So Frank–Tardos (O(N³) bits) cannot be combined with the window (N^{9/10} bits). Any compression route to the window must adapt to F | PROVED |
| 4a | **Strongly subexponential TSP.** After strongly polynomial Frank–Tardos preprocessing, the bit-scaling algorithm of [JMNW] runs in 2^{o(n)} bit operations with no dependence on W. The same holds for weighted sparse CSP | PROVED MODULO [FT], [JMNW] |
| 5 | **Approximate counting of optima, arbitrary weights.** The number Z of minimum-weight solutions of a sparse CSP with arbitrary binary weights can be approximated within 1 + ε in 2^{O(ε^{−1} N log log N/(log N)^{1/8})}·poly(log W). All minimisers can be listed in Z·2^{O(N log log N/(log N)^{1/8})}. Near-uniform sampling of minimisers is possible at the same cost | PROVED MODULO [JMNW] (size form), [BIR], Sipser–Stockmeyer, Jerrum–Valiant–Vazirani |
| 6 | **The exact-target layer.** The following are equivalent: Subset Sum ∈ 2^{o(n)}; exact-weight 3-SAT ∈ 2^{o(n)}; exact-weight k-SAT ∈ 2^{o(n)} for every k; exact-weight sparse k-CSP (k fixed) ∈ 2^{o(n)}; and, for ℓ = O(n)-bit numbers, 0-1 Knapsack and bicriteria minimum-weight k-SAT ∈ 2^{o(n)}. Exact-weight directed Hamiltonian cycle on 3n vertices contains Subset Sum on n items. Under Weak ETH, Subset Sum with n items and ℓ-bit numbers has exponent min(n, ℓ)^{1±o(1)}. Minimum-weight k-SAT and TSP are subexponential, so the min/exact gap is exactly Subset Sum | PROVED MODULO [IPZ/CIP] (and Weak ETH for the last clause, via Proposition 1S of *WeakETHClassAndCountingBarriersAfterSubexponentialTSP*) |
| 7 | **The 1/8 barrier of represent-and-compress.** In any scheme that keeps an explicit list of K-fold representatives, refreshes it with samplers over sumsets of certified sets, and shrinks it with explicit-sum compression, the per-round exponent is ≥ Ω(N/(log N)^{1/8}) up to log log factors. Reaching the (log N)^{1/4} ceiling needs a compression step that does not multiply folds, or a certificate whose copy count does not multiply. Only one optimal solution has to stay covered, and the error does not accumulate. This helps Monte Carlo constructions but not the exponent | OBSTRUCTION (in the stated cost model); Lemma 7.1 PROVED |
| 8 | Any sparse CSP whose projection is a generic ℓ-bit threshold on N variables, with arity ≤ r, has size Ω(Nℓ/r). This would make the sliced window (3) optimal for direct encodings | CONJECTURE |
| — | Exact counting of minimisers with long weights in 2^{o(N)}; Subset Sum with Θ(n)-bit numbers in 2^{o(n)}; general-weight sparse CSP at the √log rate | OPEN |

---

## 1. Few objective values: hashing modulo a random prime

**Theorem 1.** There is an absolute constant c > 0 with the following property. Let I be a sparse CSP of size S = O(N) with visible variables x ∈ {0,1}^N and integer weights w ∈ Z^N, |w_i| ≤ W. Let V := |{w(x) : x ∈ F}|, and suppose

  log₂ V + log₂(log₂ W + log₂ N + 2) ≤ c N^{9/10} − O(log N).

Then a randomized algorithm computes OPT = min_F w, a minimiser, and #{x ∈ F : w(x) = OPT} in time 2^{O(N/√log N)}·poly(N, log W). The returned value is always the weight of a returned feasible solution, so it is ≥ OPT. It equals OPT with probability ≥ 2/3, and so does the count.

*Proof.* Put m := ⌊cN^{9/10}⌋ and draw a prime p uniformly from (2^{m−1}, 2^m]. Primality testing is polynomial in m.

*The residue instance.* Build I_p: I plus a modular adder tree computing ρ(x) := w(x) mod p into m root bits. Use groups of size g = ⌊N^{9/10}/2⌋ with constants w_i mod p. The tree adds ≤ 2⌈N/g⌉m ≤ 8N^{1/10}·cN^{9/10} ≤ N auxiliary variables for c ≤ 1/8, has arity ≤ g + m ≤ (size)^{9/10}, and adds O(N) to the size. Each auxiliary value is determined by x. So I_p is a sparse CSP whose solutions are in bijection with F, and its root carries ρ(x).

*Residue enumeration.* Let Res := ρ(F) ⊆ Z_p. Find Res by depth-first search over the m root bits: at a node with a fixed prefix, ask the engine whether I_p with these unary constraints is satisfiable, and descend only into satisfiable children. This uses ≤ 2m|Res| ≤ 2m·2^m queries. For each r ∈ Res, find some x_r ∈ F with ρ(x_r) = r by self-reduction (N queries) and compute w(x_r) exactly. Output OPT′ := min_r w(x_r) and a minimiser x_{r′}.

*Correctness.* Let x* be a minimiser and r* := OPT mod p. Call p *good* if no value v ∈ w(F) with v ≠ OPT satisfies v ≡ OPT (mod p). If p is good, every x in class r* has w(x) = OPT, so w(x_{r*}) = OPT. Every w(x_r) is ≥ OPT, so OPT′ = OPT. For counting, ask the engine for the exact number of solutions of I_p with root constraint "ρ = r*". The auxiliaries are determined by x, so this number is #{x ∈ F : w(x) ≡ OPT} = #{x ∈ F : w(x) = OPT} when p is good.

*Probability.* Each nonzero difference v − OPT has absolute value < 2^{L} with L := log₂ W + log₂ N + 2. So it has fewer than L/(m−1) prime factors in (2^{m−1}, 2^m]. There are ≤ V − 1 differences, and ≥ 2^{m−1}/(3m) primes in the interval for large m (Chebyshev). Hence Pr[p bad] ≤ (V−1)·(L/(m−1))·3m/2^{m−1} ≤ 7VL/2^m ≤ 1/3 under the hypothesis, after adjusting c. The output is the weight of an actual feasible solution, so repetitions with the minimum taken give one-sided amplification.

*Time.* There are 2^{O(m)}·N = 2^{O(N^{9/10})} queries, each on an instance of size O(N), so each costs 2^{O(N/√log N)}. ∎

**Remarks.**
1. Only isolation of the optimal *value* is needed, not injectivity on all of w(F). That is why V enters linearly rather than quadratically.
2. If the hypothesis fails, the output is still a feasible upper bound. Running [JMNW] in parallel and taking the better answer loses nothing.
3. *Relation to the covering lower bound.* *BitScalingWeightedCSPAuditAndCoveringBound* (Proposition 3.1) shows that K-sum representations need 2^{N/(4K)} representatives on some sparse CSPs, whatever the weights. Theorem 1 uses no representation of near-optimal sets. Its hypothesis restricts the weights relative to F, not F itself. On the instances of Proposition 3.1 (F = E₀^m), any weights taking few values on F are covered by Theorem 1.
4. *Relation to the remark on random primes in WeakETHClassAndCountingBarriersAfterSubexponentialTSP (§1.5).* That remark says reduction modulo a random prime needs ≥ n bits to avoid false solutions among 2^n candidates. Theorem 1 makes this quantitative: what matters is the number of distinct objective values on F, not the number of solutions, and up to 2^{cN^{9/10}} values the method works.
5. *Determinism.* Instead of drawing p, run the procedure for every prime p ∈ (2^{m−1}, 2^m]. There are 2^{O(m)} = 2^{O(N^{9/10})} of them. Output the minimum of the returned values: each is the weight of a feasible solution, and a good prime returns OPT. For the count, output min_p c_p, where c_p := #{x ∈ F : w(x) ≡ OPT (mod p)}. Every c_p counts all minimisers, so c_p ≥ Z, with equality for a good p. The probability bound above shows that a good prime exists. With the deterministic engine (OpenAI Theorem D.1 is deterministic), Theorem 1 is therefore deterministic, at the same cost 2^{O(N/√log N)}. The same applies to Corollary 1a and, given deterministic sparsification, to Theorem 1T.

**Examples (all at the √log rate, all PROVED MODULO Theorem 1).**
- *Few distinct weights.* If the w_i take ≤ d distinct values of arbitrary length, then V ≤ (N+1)^d, and d ≤ c′N^{9/10}/log N suffices.
- *Integer low rank.* If w = Σ_{k≤d} λ_k u_k with λ_k ∈ Z of any length and |u_k(i)| < 2^b, then V ≤ (2N2^b)^d, and d(b + log N) ≤ c′N^{9/10} suffices.
- *Sparse solutions.* If every x ∈ F has at most s ones, then V ≤ Σ_{i≤s} C(N,i) ≤ (N+1)^s, so s ≤ c′N^{9/10}/log N suffices for arbitrary weights. This covers minimum-weight solutions of size ≤ s in packing and matching-type sparse CSPs with arbitrary binary weights.

**Corollary 1a (few-valued high part, short low part).** Let w = 2^B w_hi + w_lo with 0 ≤ w_lo(i) < 2^B, B ≤ cN^{9/10}, and let w_hi take ≤ V values on F with log V within the bound of Theorem 1. Then min_F w, a minimiser and the number of minimisers are computed in 2^{O(N/√log N)}·poly.

*Proof.* Choose p as in Theorem 1 for w_hi, so that the class of w_hi(x*) is good for some minimiser x*. Add to I_p an exact adder tree for w_lo (β = B + log N + 1 bits, O(N) extra size). For each residue r of w_hi, use binary search with the window theorem on the root of the w_lo tree, restricted to ρ = r. This finds y_r minimising w_lo in class r. Compute w(y_r) exactly and output min_r w(y_r). Each candidate is the true weight of a feasible solution. In the good class every x has w_hi = w_hi(x*), so w(y_{r*}) ≤ w(x*) = OPT. Counting is analogous, with the root constraint "w_lo = value". ∎

Theorem 1 is Corollary 1a with B = 0. The window theorem is Corollary 1a with w_hi = 0.

### 1T. TSP with few tour weights

**Theorem 1T.** Let G be a directed graph on n vertices with integer edge weights of arbitrary length, and let V be the number of distinct weights of Hamiltonian cycles of G. If log₂ V + log₂ log₂(nW) ≤ c n^{2/3}, a minimum-weight tour is found with probability ≥ 2/3 in time 2^{O(n(log log n)²/√log n)}·poly(n, log W).

*Proof.* Follow the proof of Theorem B in *TSPFineGrainedAndParameterisedLandscape*, replacing exact group sums by residues. Apply [JMNW, Lemma 3.1] with r = ⌈log² n⌉. It lists 2^{O(n log log n/log² n)} subgraphs, one of which contains a minimum-weight tour of G. Its weights are used only inside the listing, and long weights cost poly(log W). Every tour of a subgraph is a tour of G, so V bounds the number of tour weights there too. Next, do the [KKN] out-degree branching (2^{O(n/log n)} branches) and the block-count guesses (2^{O(n^{2/3} log² n)}). This gives instances J with N₀ = O(n(log log n)²) variables, z = O(n^{1/3}) groups Q_h and visit constraints C′_h, from whose scope the tour edges with head in Q_h are computable (properties E1–E3 there).

Draw p with m = ⌊cn^{2/3}⌋ bits. For each group h, add m bits y_h and extend C′_h to C″_h := C′_h ∧ [y_h = Σ{w(e) mod p : tour edge e with head in Q_h} mod p]. Add a modular adder tree over the z group residues. The extension adds O(zm) = O(c·n) variables. The arity of C″_h is O(n^{2/3} log² n) + m ≤ N^{9/10}, and the tree arity is 3m. So the instance remains a sparse CSP of size O(n(log log n)²), and its root carries w(tour) mod p.

In each instance, enumerate the residues of tour weights (≤ 2m·2^m queries), extract a tour for each residue, and compute its exact weight. Over all instances, output the lightest tour found. Every output is a real tour. If p is good for the optimal value (probability ≥ 2/3, by the argument of Theorem 1 with V tour weights and L = log₂(nW) + 1), then the instance containing an optimal tour yields a tour of weight OPT from the class of OPT mod p. The instance count is 2^{O(n/log n)}, the per-instance query count is 2^{O(n^{2/3})}, and the per-query cost is 2^{O(n(log log n)²/√log n)}. ∎

*Examples.*
- If edge weights take d distinct (arbitrarily long) values, a tour's weight is determined by its count vector, so V ≤ (n+1)^d. Then d ≤ c′n^{2/3}/log n gives the Hamiltonicity rate.
- If w(e) = M·a(e) + b(e), with a, b of ≤ c′n^{2/3}/2 bits and M arbitrary, the weights have rank 2.
- Neither case is covered by Theorem B, which needs log W ≤ cn^{2/3}. Neither is covered by Theorem R at this rate, which gives 2^{O(n log log n/(log n)^{1/16})}.

---

## 2. Factored real weights and Pareto sets

**Theorem 2.** Let I be a sparse CSP on N visible variables, and let w = Σ_{k=1}^d λ_k u_k with λ_k ∈ R and u_k ∈ Z^N, |u_k(i)| < 2^b. Put β := b + ⌈log₂ N⌉ + 2 and Φ(x) := (u_1·x, …, u_d·x) ∈ Z^d.
(a) If dβ ≤ cN^{9/10}, then Y := Φ(F) is computed explicitly, together with the exact multiplicities #Φ^{−1}(y) ∩ F for y ∈ Y, in 2^{O(N/√log N)}·poly time. Consequently min_F w, a minimiser and the number of minimisers are obtained with |Y|·d further real-RAM operations (additions, comparisons and multiplications of reals by integers).
(b) If the supports of the u_k are pairwise disjoint and dβ ≤ cN, the same holds in 2^{O(dβ + N/√log N)}·poly. For example, d distinct real weight values give 2^{O(d log N + N/√log N)}, which is the √log rate for d ≤ N/(log N)^{3/2}.

*Proof.* (a) Add one exact adder tree per form u_k (values in (−N2^b, N2^b), so β bits in offset binary). Each tree adds ≤ 2⌈N/g⌉β auxiliary variables with g = ⌊N^{9/10}/2⌋, so all d trees add ≤ 8dβN^{1/10} = O(N) under the hypothesis. Arities are ≤ g + β and 3β. Enumerate the dβ root bits by depth-first search with satisfiability queries. This uses ≤ 2dβ|Y| ≤ 2dβ·2^{dβ} = 2^{O(N^{9/10})} queries. For each y ∈ Y, one counting query with root constraint "Φ = y" gives the multiplicity, since auxiliaries are determined by x. Finally, w(x) = λ·Φ(x), so min_F w = min_{y∈Y} λ·y. The minimisers are Φ^{−1}(argmin) ∩ F, with total count the sum of the multiplicities.
(b) With disjoint supports, the trees together add ≤ 2(N/g + d)β variables. That is O(N) when dβ ≤ cN, and |Y| ≤ 2^{dβ}. ∎

*Remarks.*
- The real coefficients never enter the CSP; only the integer forms do. This is a partial answer to the real-weights question (§5.8 of *BitScalingWeightedCSPAuditAndCoveringBound*): real weights of bounded rank, or with few distinct values, are solved on a real RAM at the √log rate. General real weights remain OPEN.
- *Pareto sets.* For d short objectives u_1, …, u_d with dβ ≤ cN^{9/10}, Y is the full image, so the exact Pareto frontier of (u_1·x, …, u_d·x) over F, with the number of solutions at every frontier point, is computed in 2^{O(N/√log N)}. This contrasts with the bicriteria obstruction for Θ(N)-bit weights (§5.3 of *BitScalingWeightedCSPAuditAndCoveringBound*; §6 below). The dividing line is the total bit length dβ, not the number of objectives.
- For TSP, Theorem 1T covers integer λ. For rational λ, clear denominators. For real λ, the sparsification of [JMNW, Lemma 3.1] would have to run over an ordered abelian group. Its proof (rank-based representative sets, after Bodlaender–Cygan–Kratsch–Nederlof) uses weights only through addition and comparison, but we have not checked it line by line, so we do not claim the real-coefficient TSP case.

---

## 3. The sliced window

**Theorem 3.** Let I be a sparse CSP of size O(N) with ℓ-bit non-negative weights, and put S* := C·max(N, (Nℓ)^{10/19}) for a suitable absolute constant C. Then OPT, a minimiser and the number of minimisers are computed in 2^{O(S*/√log S*)}·poly time.

*Construction.* Pad I with dummy variables to size S ≥ S*, and let a := ⌊S^{9/10}/4⌋ (assume a ≥ 2 log N). Split [N] into ⌈N/a⌉ groups G of size ≤ a, and split every weight into ⌈ℓ/a⌉ slices of a bits: w_i = Σ_c 2^{ca} w_{i,c} with 0 ≤ w_{i,c} < 2^a.
- *Slice-group sums.* For each pair (G, c), add a + ⌈log₂ a⌉ bits s_{G,c} and the constraint s_{G,c} = Σ_{i∈G} w_{i,c} x_i. Its arity is ≤ 2a + log a ≤ S^{9/10}.
- *Slice totals.* For each c, add a binary adder tree over the groups. Its values are < N2^a, so it has a + log N + 1 bits and node arity ≤ 3(a + log N + 1) ≤ S^{9/10}.
- *Recombination.* The total is Σ_c 2^{ca}T_c. Write T_c = L_c + 2^a H_c with L_c < 2^a and H_c < 2N. Add digit variables d_c (a bits) and carries k_c (log N + 2 bits), with constraints L_c + H_{c−1} + k_{c−1} = d_c + 2^a k_c. Each has arity O(a + log N).
- *Test.* A lexicographic comparison of the digits (d_c) with θ, through a chain of status bits, gives "total ≤ θ". For counting, use "total = θ".

*Size.* Slice-group sums add (ℓ/a)(N/a)(a + log a) = O(Nℓ/a) auxiliaries, and each x_i lies in ⌈ℓ/a⌉ constraints, adding O(Nℓ/a) scope. The slice trees add (ℓ/a)·2(N/a)(a + log N) = O(Nℓ/a). Recombination and the test add O(ℓ). So the total size is O(N + Nℓ/S^{9/10} + ℓ). For S ≥ C·max(N, (Nℓ)^{10/19}) with C large this is ≤ S, because Nℓ/S^{9/10} ≤ S iff S^{19/10} ≥ Nℓ. Pad the instance up to size exactly S. All auxiliaries are determined by x.

*Algorithm.* Binary search over θ (ℓ + log N + 1 queries), self-reduction for a minimiser, and one counting query with "total = OPT". Each query costs 2^{O(S/√log S)}. ∎

*Comparison.* Padding alone, with one unsliced adder tree, needs ℓ ≤ S^{9/10}/4, that is S ≥ (4ℓ)^{10/9}. For ℓ = N^{9/10}h this costs N·h^{10/9}, against N·h^{10/19} for the sliced tree. The √log rate holds for ℓ = O(N^{9/10}). The rate beats (log N)^{1/8} (Theorem R of *TSPFineGrainedAndParameterisedLandscape*) when (Nℓ)^{10/19} ≤ N(log N)^{3/8}, that is ℓ ≤ N^{9/10}(log N)^{57/80}.

**Corollary 3T (TSP).** Directed TSP with log W ≤ h·n^{2/3} (h ≥ 1, h ≤ n) runs in 2^{O(n(h + (log log n)²)/√log n)}·poly. This is subexponential for h = o(√log n). It beats the general-weight bound 2^{O(n log log n/(log n)^{1/16})} for h ≤ (log n)^{7/16}/log log n.

*Proof.* Use the construction of Theorem B (*TSPFineGrainedAndParameterisedLandscape*) with exact group sums of λ = log₂(2nW + 1) ≤ hn^{2/3} + O(log n) bits. It adds zλ = O(hn) auxiliaries. Pad to size S = Θ(n(h + (log log n)²)). The group constraint arity O(n^{2/3} log² n) + λ and the tree arity 3λ are ≤ S^{9/10} for h ≤ n. The remaining steps are those of Theorem B. ∎

---

## 4. Weight compression: oblivious routes fail, adaptive ones exist

A *weight compressor* maps w ∈ Z^N to a random w′ ∈ Z^N without access to F. It is *argmin-preserving on a class 𝓕* if, for every F ∈ 𝓕 and every w, Pr[argmin_F w′ ⊆ argmin_F w] ≥ 2/3.

**Theorem 4.** Let 𝓕 contain all two-point sets {y, z} ⊆ {0,1}^N and the set U := {0, e_1, …, e_N}. Both are solution sets of sparse CSPs. Let w := (1, 2, 4, …, 2^{N−1}). Then any argmin-preserving compressor outputs, with probability ≥ 1/6, a vector w′ with max_i |w′_i| ≥ 2^{(N−1)/3 − 1}. A deterministic compressor always outputs max_i |w′_i| ≥ 2^{N−2}.

*Sparse CSP encodings.* {y, z} uses one auxiliary bit σ and constraints x_i = (σ ? z_i : y_i) of arity 2. U ("at most one 1") uses a chain of auxiliary prefix-OR bits with constraints of arity 3.

*Proof.* On U the unique minimiser of w is 0. Preservation means argmin_U w′ = {0}, that is, w′_j > 0 for all j. Call this event P; Pr[P] ≥ 2/3. For 2 ≤ i ≤ N let F_i := {e_i, 1_{[i−1]}}. Under w the unique minimiser is 1_{[i−1]}, since 2^{i−1} − 1 < 2^{i−1}. Preservation means A_i := [w′_i > Σ_{j<i} w′_j], with Pr[A_i] ≥ 2/3. Let I := {i : A_i}. Then E|I| ≥ (2/3)(N−1). With k := (N−1)/3, the bound E|I| ≤ k + (N−1−k)Pr[|I| ≥ k] gives Pr[|I| ≥ k] ≥ 1/2. Hence Pr[P ∧ |I| ≥ k] ≥ 1/2 − 1/3 = 1/6. On this event, list I as i_1 < i_2 < …. Positivity and integrality give w′_{i_1} ≥ 1 and w′_{i_{s+1}} > Σ_{j<i_{s+1}} w′_j ≥ Σ_{r≤s} w′_{i_r}, so w′_{i_s} ≥ 2^{s−1} by induction. Hence max w′ ≥ 2^{k−1}. A deterministic compressor has A_i for all i and P, which gives the chain over all i ≥ 2: w′_N ≥ 2^{N−2}. ∎

**Consequences.**
- The window needs ≤ N^{9/10}/4 bits. By Theorem 4, no F-oblivious compression reaches it for general weights, randomized or not, and this already holds on two-point and "at most one" instances. Frank–Tardos [FT] compresses to O(N³) bits, oblivious to F and preserving the whole order on {0,1}^N. Order-equivalent integer weights with O(N log N) bits exist by Cramer's rule on {−1, 0, 1} systems with the Hadamard bound. Neither can be combined with the window theorem, which settles the question of combining Frank–Tardos with the window negatively.
- Adaptive compressions to O(1)-bit weights always exist (for a minimiser x*, the weights 1 − 2x*_i make x* the unique minimiser), but finding one is as hard as the problem. So a compression route must use F in an essential way. Theorems 1 and 2 are adaptive in a weak sense: they use the image w(F), never a compressed weight vector.

**Proposition 4a (strongly subexponential).** Directed TSP with arbitrary integer weights can be solved by a strongly polynomial preprocessing step followed by 2^{O(n log log n/(log n)^{1/16})} bit operations, with no dependence on W. The same holds for weighted sparse CSP at rate (log N)^{1/8}.

*Proof.* Apply [FT] to the edge-weight vector w ∈ Z^m (m ≤ n²) with M := n + 1. This gives w̄ with ‖w̄‖_∞ ≤ 2^{O(m³)} and sign(w·b) = sign(w̄·b) for every b ∈ Z^m with ‖b‖₁ ≤ n. For two tours H, H′, the vector b = χ_H − χ_{H′} has ‖b‖₁ ≤ 2n. So apply [FT] with M := 2n + 1, which preserves the order of tours, including ties. [FT] is strongly polynomial. Run the algorithm of Theorem R (*TSPFineGrainedAndParameterisedLandscape*) on w̄. Its cost is poly(n, log ‖w̄‖)·2^{O(n log log n/(log n)^{1/16})} = poly(n)·2^{O(n log log n/(log n)^{1/16})}. For CSPs, use b = x − y with ‖b‖₁ ≤ N. ∎

---

## 5. Counting optimal solutions with long weights

**Theorem 5.** Let I be a sparse CSP of size O(N) with weights in {0, …, W}, and let Z := #argmin_F w.
(a) For 0 < ε ≤ 1, a number Ẑ with Z/(1+ε) ≤ Ẑ ≤ (1+ε)Z is computed with probability ≥ 2/3 in time 2^{O(ε^{−1} N log log N/(log N)^{1/8})}·poly(N, log W).
(b) All minimisers can be listed in Z·N·2^{O(N log log N/(log N)^{1/8})}·poly(log W).
(c) A minimiser whose distribution is within total variation ε of uniform on argmin_F w can be sampled in 2^{O(N log log N/(log N)^{1/8})}·poly(N, log W, 1/ε).

*Tool (min-test).* Let T(J) denote the weighted sparse CSP algorithm in size form (Theorem A of *BitScalingWeightedCSPAuditAndCoveringBound*, rate (log N)^{1/8} after Theorem R). Every value it returns comes with a solution that we verify, so the returned value is always ≥ the true minimum and equals it with probability ≥ 2/3. Taking the minimum over O(log(1/η)) runs gives the true minimum with probability ≥ 1 − η. For a sparse-CSP-encodable restriction Q of size O(N) on the visible variables, we get the predicate [min_{F∩Q} w = OPT] = [argmin_F w ∩ Q ≠ ∅] at this cost, with one-sided error.

*Proof.* (a) For m = 0, …, N, take a pairwise-independent h_m : {0,1}^N → {0,1}^m computed by a linear-size GF(2) circuit [BIR], and let Q_m := {x : h_m(x) = 0^m}. Encoding the circuit adds O(N) auxiliary variables and arity-3 constraints, so F ∩ Q_m is a sparse-CSP projection of size O(N) with the same N weighted variables. If Z ≥ 2^{m+2}, Chebyshev's inequality with pairwise independence gives Pr[argmin ∩ Q_m = ∅] ≤ 2^m/Z ≤ 1/4. If Z ≤ 2^{m−2}, Pr[argmin ∩ Q_m ≠ ∅] ≤ Z/2^m ≤ 1/4. Take, for each m, the majority over O(log N) independent trials, and let m̂ be the largest m reported nonempty. Then |m̂ − log₂ Z| ≤ 3 with probability ≥ 5/6, which is a factor-8 approximation.

For 1 + ε, apply this to the k-fold disjoint product I^{⊗k}, with weights repeated, for k := ⌈3/ε⌉. Its minimisers are (argmin_F w)^k, so their number is Z^k. A factor-8 approximation of Z^k gives Z within 8^{1/k} ≤ e^{0.7ε} ≤ 1 + ε (for ε ≤ 1). The product has kN weighted variables and size O(kN), so each min-test costs 2^{O(kN log log N/(log N)^{1/8})}.

(b) Branch on x_1, x_2, … and keep a prefix iff the min-test on F ∩ {prefix} is positive. The search tree has Z leaves and depth N, so it makes ≤ 2NZ tests. Amplify each test to error 1/(10NZ·N); Z ≤ 2^N, so O(N) repetitions suffice.

(c) Combine (a) with self-reducibility, by the Jerrum–Valiant–Vazirani reduction from almost-uniform sampling to approximate counting. The restrictions are prefixes, which keep the instance a sparse CSP with the same weights. ∎

**What remains open, and why.**
- Exact counting for long weights would need either a partition of the near-optimal sets, or signed representatives with collapsing inclusion–exclusion. The covering layer is idempotent (*SemiringsAndCancellationInSubexponentialTSP*, §3(b)), and the number of representatives is forced to be 2^{Ω(N/K)} on some instances (*BitScalingWeightedCSPAuditAndCoveringBound*, Proposition 3.1).
- Theorem 1 gives exact counts in the few-values regime, and Theorem 3 for ℓ ≤ N^{9/10}g^{19/10} at rate g.
- *For TSP*, Theorem 5 does not transfer. Sparsification keeps only some optimal tour, and no subexponential family of sparse subgraphs contains all Hamiltonian cycles of a dense digraph (*WeakETHClassAndCountingBarriersAfterSubexponentialTSP*, result 2). Even approximate counting of optimal tours is OPEN. Theorem 1T counts optimal tours only inside one sparsified subgraph.

---

## 6. The exact-target layer: Subset Sum

Write SS(n, ℓ) for Subset Sum with n items of ℓ bits, and XW-k-SAT for *exact-weight k-SAT*: given a k-CNF φ on n variables, weights w ∈ Z^n and a target T, decide whether some x ⊨ φ has w(x) = T. Exact-weight sparse k-CSP is defined the same way, for constraints of arity ≤ k and O(n) constraints. "∈ 2^{o(n)}" means time 2^{o(n)}·poly(input length).

**Theorem 6.**
(i) SS ∈ 2^{o(n)} ⇔ XW-3-SAT ∈ 2^{o(n)} ⇔ XW-k-SAT ∈ 2^{o(n)} for every fixed k ⇔ exact-weight sparse k-CSP ∈ 2^{o(n)} for every fixed k.
(ii) For ℓ = O(n): SS(n, ℓ) ∈ 2^{o(n)} ⇔ 0-1 Knapsack with n items and ℓ-bit numbers ∈ 2^{o(n)} ⇔ bicriteria minimum-weight k-SAT ("∃x ⊨ φ with w₁(x) ≤ θ₁ and w₂(x) ≤ θ₂", ℓ-bit weights) ∈ 2^{o(n)}.
(iii) Subset Sum on n items reduces to exact-weight directed Hamiltonian cycle on 3n vertices.
(iv) Under Weak ETH, for every δ > 0 and every ℓ with n^{δ} ≤ ℓ, SS(n, ℓ) has no 2^{O(min(n,ℓ)^{1−δ})}·poly(n) algorithm. With the O(n2^ℓ) dynamic program and the 2^{n/2} meet-in-the-middle bound, the exponent of SS(n, ℓ) is min(n, ℓ)^{1±o(1)}.

*Proof.* (i) "⇐": Subset Sum is XW-k-SAT with the empty formula.
"⇒": first for sparse instances. Let φ be a k-CNF with n variables and m = O(n) clauses. Use the textbook reduction in base B := 2k: one digit per variable and one per clause. Variable i has items v_i (digit 1 at position i, digit 1 at each clause containing x_i, and the weight w_i placed above all digits, at B^{n+m}·w_i) and v′_i (digit 1 at position i and at each clause containing ¬x_i, weight 0). Each clause gets k − 1 slack items with digit 1 at that clause. The target has digit 1 at each variable position, digit k at each clause, and T·B^{n+m} on top. No digit carries, since column sums are ≤ 2k − 1 < B. A subset hits the target iff it picks exactly one of v_i, v′_i (an assignment x), every clause has ≥ 1 true literal (the slack fills up to k but never covers 0 true literals), and w(x) = T. There are 2n + (k−1)m = O(n) items with ℓ + O(n) bits. A constraint of arity k is written as ≤ 2^k clauses of width k on the same variables, with no new variables, so exact-weight sparse k-CSP reduces in the same way.
For arbitrary density, sparsify. For every ε > 0, sol(φ) = ∪_{i≤2^{εn}} sol(ψ_i), with k-CNFs ψ_i of ≤ c(k, ε)n clauses, listable in 2^{εn}·poly [IPZ/CIP]. Exact-weight satisfiability of φ is the disjunction over i. If SS runs in 2^{δ(n)n} with δ → 0, the total is 2^{εn + δ(Cn)Cn} with C = O(c(k, ε)). Letting ε → 0 slowly gives 2^{o(n)}.
(ii) Knapsack and bicriteria contain SS: take both weight vectors equal to a, with thresholds giving a·x ≤ T and a·x ≥ T. This is §5.3 of *BitScalingWeightedCSPAuditAndCoveringBound* and §6 of *WhichProblemsBecomeSubexponentialAfterTSP*. Conversely, two inequalities a·x ≤ C and v·x ≥ V become equalities with binary slack items (2^0, …, 2^{ℓ+⌈log n⌉}, two families). Stacking the two equalities in base B′ > 2^{ℓ+log n+2} gives one Subset Sum instance with n + O(ℓ + log n) items. For ℓ = O(n) this is linear. Bicriteria k-SAT adds the clause digits of (i) and sparsification as in (i).
(iii) For item i, create vertices u_i, p_i, q_i (with u_{n+1} := u_1) and arcs u_i→p_i, p_i→q_i, q_i→u_{i+1} of weight 0, and u_i→q_i of weight a_i, q_i→p_i and p_i→u_{i+1} of weight 0. The only arcs leaving {p_i, q_i} go to u_{i+1}, and the only arcs entering come from u_i. Also u_i has out-degree 1 in a Hamiltonian cycle. So every Hamiltonian cycle traverses each gadget as u_i p_i q_i u_{i+1} (weight 0) or u_i q_i p_i u_{i+1} (weight a_i), and every choice gives a Hamiltonian cycle. Hence tour weights are exactly the subset sums.
(iv) Proposition 1S of *WeakETHClassAndCountingBarriersAfterSubexponentialTSP* gives: under Weak ETH, SS(n, Θ(n)) has no 2^{O(n^{1−δ})} algorithm. Its proof sparsifies 3-SAT to n^{1+o(1)} clauses and applies the reduction above, whose numbers have Θ(#items) bits. For ℓ < n, pad an instance of n′ := Θ(ℓ) items and Θ(ℓ) bits with n − n′ zero items. A 2^{O(ℓ^{1−δ})}·poly(n) algorithm would solve the hard instances in 2^{O(n′^{1−δ})}·poly, as long as n ≤ 2^{ℓ^{1−δ}}. The upper bounds are 2^ℓ·poly (dynamic programming; Õ(n + T) by Bringmann) and 2^{n/2}·poly (Horowitz–Sahni). ∎

**Reading.**
- *BitScalingWeightedCSPAuditAndCoveringBound* (§5.4) shows minimum-weight k-SAT with arbitrary binary weights is subexponential at every density. Theorem 6(i) shows the exact-weight version is Subset Sum. So the "ordered versus exact" layer of *SemiringsAndCancellationInSubexponentialTSP* (§3(a)) has a complete problem, and that problem is Subset Sum.
- Theorem 6(iii) puts exact-weight TSP above Subset Sum, while minimum-weight TSP is subexponential [JMNW].
- In the window regime ℓ ≤ N^{9/10}/4 all of these are subexponential: by dynamic programming for SS and Knapsack, and by the window theorem with root constraint "= T" for exact-weight sparse CSPs. Theorem 1 adds exact-weight sparse CSPs whose weights take few values on F, using the residue class of T.
- *Reduction to the window?* By Theorem 4, no instance-oblivious compression reaches it. The target-adaptive compression a′ = 2x₀ − 1 exists for a unique solution x₀, but finding it is the problem. Random-prime hashing needs the number of distinct subset sums near T to be ≤ 2^{cn^{9/10}} (Theorem 1). Dense Subset Sum instances have 2^{Θ(n)} distinct sums.

---

## 7. Why represent-and-compress stops at (log N)^{1/8}

### 7.1 Only one optimum must be covered

**Lemma 7.1.** In the bit-scaling algorithm of [JMNW, §2], replace the invariant "A_{j+1} ⊆ ∪_a R_F(a, K)" with "x* ∈ ∪_a R_F(a, K)" for one fixed minimiser x* of w. Replace OPT′_{j+1} := 2OPT′_j + min_a r_a with the same formula, using windows starting at 2(OPT′_j − N). Then OPT_j ≤ OPT′_j < OPT_j + N holds at every round, and OPT′_ℓ = OPT.

*Proof.* Every value found is w^{(j)} of an actual element of F, so OPT′_j ≥ OPT_j. For the upper bound, let y minimise w^{(j)}. Then 2^{ℓ−j}w^{(j)}(x*) ≤ w(x*) ≤ w(y) < 2^{ℓ−j}(OPT_j + N), so w^{(j)}(x*) < OPT_j + N. Since x* is covered, OPT′_j ≤ w^{(j)}(x*). The slack lemma [JMNW, Lemma 2.3] holds with OPT_j replaced by the lower bound OPT′_j − N, at slack 2KN, and the modular window of [JMNW, Lemma 2.4] widens to a modulus P = O(KN). At j = ℓ, OPT′_ℓ ≤ w(x*) = OPT ≤ OPT′_ℓ. ∎

So coverage is needed with failure probability ≤ 1/(10ℓ) per round for the single point x*, not with a union bound over 2^N points. Pairwise-independent sampling then suffices in represent. This only changes polynomial factors (b = O(log ℓ) instead of N log K).

### 7.2 The cost model and the obstruction

The representation in [JMNW] is a **size reset**. Adding the window constraint of round j directly to the instance would add O(N) per round, so ℓ rounds would give size Θ(ℓN). The sliced window (Theorem 3) is this trade-off made optimal. Representation re-expresses the near-optimal set through K copies of the original instance and an explicit list. An explicit list cannot be selected from inside a sparse CSP: "∃a in the list" over 2^{Ω(N/K)} vectors needs constraints of arity Ω(N/K) on every coordinate, which gives scope Ω(N²/K). So the list grows under union, and compress is needed.

*Model.* Each round holds an explicit list Λ ⊆ κ·A_j covering A_j (or x*), with *certificate fold* κ: membership x ∈ R_F(a, κ) is certified by κ copies of the instance. Two operations are available.
- **(R) represent at fold r.** Sample sums z ∈ r·E_a, where E_a is the projection of a query instance with κ copies. The queries have ≥ rκ copies. The output fold is r relative to F, and the list must reach ≥ cov_r(A) entries. On the instances of Proposition 3.1 of *BitScalingWeightedCSPAuditAndCoveringBound* this is ≥ 2^{N/(4r)}. The Gyarmati–Matolcsi–Ruzsa analysis gives (r+1)^{N/r}.
- **(C) compress at fold s.** Form explicit sums of s list elements and remove u when z − u ∈ (rs − r)F. The output fold is rs, and the Jensen analysis bounds the output by poly·(rs+1)^{2N/s}.

The next round's certificate fold is κ′ = rs. Query cost is charged at 2^{Θ(n/√log n)} with n ≥ (#copies)·N.

**Proposition 7.2 (OBSTRUCTION in this model).** Every round costs at least 2^{Ω(min_{r,s} max(N/r, N log(rs)/s, r²sN/√log N))}, using the (R) lower bound and the (C) bound. The minimum is attained at r ≍ s ≍ (log N)^{1/8} and equals N/(log N)^{1/8} up to log log factors. Iterating (R) and (C) in any order, with any per-round parameters, gives no better per-round exponent.

*Proof.* At round j+1, represent runs at fold r_j on instances certified at fold κ_j = r_{j−1}s_{j−1}, so it costs ≥ r_j r_{j−1} s_{j−1} copies. Its list is ≥ 2^{N/(4r_j)}. Compress at s_j leaves the Jensen bound 2^{O(N log(r_j s_j)/s_j)}. For every round to cost ≤ 2^{X} we need r_j, s_j ≥ N/X up to logs, and r_j r_{j−1} s_{j−1}·N/√log N ≤ X. So (N/X)³ ≤ X√log N/N, that is X ≥ N/(log N)^{1/8}. Changing the order (several (R) steps or several (C) steps in a row) multiplies folds further. A round without (C) lets the list grow by a factor ≥ 2^{N/(4r)}, and since ℓ is unbounded (≥ N − 1 bits are needed for some instances by Theorem 4, and ℓ = Θ(N³) after [FT]), some rounds must contain (C). ∎

*What a break needs.* One of the following:
- a compress step whose output fold does not multiply, that is, a covering of A_{j+1} by K-fold representatives computed from an explicit list of K-fold representatives;
- a certificate for t summands whose copy count is o(tK). We checked the natural candidates, such as certifying the sum ta − z ∈ t(K−1)F instead of each summand, or covering t-fold sums directly. Each costs tK copies or reintroduces the same fold product;
- a list that is encodable inside the instance, for example representatives generated by a small circuit from a short seed. Hash-isolated sums are generated this way, but the seeds themselves form a list.

The ceiling (log N)^{1/4} of *BitScalingWeightedCSPAuditAndCoveringBound* (Corollary 3.3) is the value of the same optimisation if both the fold product and the copy product were removed. Whether the gap 1/8 versus 1/4 is real for all algorithms is OPEN. Proposition 7.2 says only that closing it needs a new operation.

---

## 8. A conjecture on threshold encodings

**Conjecture 8.** There are weights w ∈ [0, 2^ℓ)^N (random ones, say) such that every family of sparse CSPs with a common constraint structure and maximum arity r, whose projections are Q_θ = {x : w·x ≤ θ} for all θ, has size Ω(Nℓ/r) when r ≤ ℓ ≤ N.

*Evidence.*
- Fix the structure. Any partition of the variables into two sides with boundary set Z writes Q_θ as a union of ≤ 2^{|Z|} combinatorial rectangles.
- For a cut whose two visible sides each have ≥ ℓ + O(log N) variables with generic weights, choosing θ well gives a fooling set of size 2^{ℓ}/poly(N) on the boundary w·x = θ. So |Z| ≥ ℓ − O(log N) for every such cut. The adder tree and the sliced tree match this at every tree edge.
- The conjecture asks to sum the cut bound over Ω(N/r) essentially disjoint cuts.
- If true, Theorem 3 is optimal for direct encodings, up to the exponent 10/19, which comes from the arity cap 9/10 of OpenAI Theorem D.1. In that case general long weights at the √log rate need an indirect method, such as Theorem 1, Theorem 2 or a new representation.

---

## Changes to earlier entries

- *BitScalingWeightedCSPAuditAndCoveringBound*, open question 2 (long weights at the unweighted rate, "an argmin-preserving weight reduction relative to F"): answered negatively for F-oblivious reductions (Theorem 4), and positively in the few-values, factored and sliced regimes (Theorems 1–3), which use no K-sum representation. Open question 5 and §5.5 (counting optima for long weights): approximate counting PROVED (Theorem 5); exact counting in the few-values regime (Theorem 1); general exact counting still OPEN. §5.8 (real weights): bounded-rank and few-valued real weights solved (Theorem 2).
- *SemiringsAndCancellationInSubexponentialTSP*, open question 3 (t² instead of t³): an obstruction for every scheme of the represent-and-compress form (Proposition 7.2). The question stays open for new operations. Remark after Corollary 1′ (order-preserving compression cannot reach N^{9/10}): extended to randomized and F-oblivious argmin-preserving compression (Theorem 4).
- *TSPFineGrainedAndParameterisedLandscape*, Theorem B: extended to log W ≤ h·n^{2/3} (Corollary 3T) and to tours with few distinct weights (Theorem 1T). Theorem R is made strongly subexponential (Proposition 4a).
- *WhichProblemsBecomeSubexponentialAfterTSP*, open question 1 (Subset Sum): the equivalence class of Theorem 6 and the bit-length dichotomy min(n, ℓ)^{1±o(1)} under Weak ETH, extending Proposition 1S of *WeakETHClassAndCountingBarriersAfterSubexponentialTSP*.
- *WeakETHClassAndCountingBarriersAfterSubexponentialTSP*, §1.5 (random primes need ≥ n bits): sharpened. Random primes of cN^{9/10} bits suffice exactly when the objective has ≤ 2^{cN^{9/10}} values on F (Theorem 1). Its open question 1 (Subset Sum versus exact-weight sparse CSP): exact-weight sparse k-CSP for fixed k is equivalent to Subset Sum (Theorem 6(i)). High-arity exact-weight sparse CSP still only reduces from Subset Sum.

## Open questions

1. **Subset Sum.** Is SS(n, Θ(n)) in 2^{o(n)}? By Theorem 6 this is the same as exact-weight 3-SAT in 2^{o(n)}. Does exact-weight sparse CSP with arity up to N^{9/10} reduce to Subset Sum with O(N) items?
2. **Long weights, unrestricted.** Can min-weight sparse CSP with Θ(N)-bit weights and 2^{Θ(N)} objective values on F be solved at the √log rate? Theorems 1–4 and Conjecture 8 say this needs a method that is neither a K-sum representation, nor oblivious compression, nor direct encoding.
3. **The 1/8 gap.** Is there a fold-preserving compress (§7.2)? Equivalently, can an explicit list of K-fold representatives covering a set A be converted, at cost 2^{Õ(N/K)}, into K-fold representatives covering a given subset A′ ⊆ A defined by a modular window?
4. **Exact counting of optima** for long weights in 2^{o(N)}. A positive answer would need signed or disjoint representations. Approximate counting of optimal tours for TSP, where sparsification loses tours.
5. **Conjecture 8** and its consequence that the sliced window is optimal for direct encodings.
6. **Real weights in general:** is there a 2^{o(N)} real-RAM algorithm for min-weight sparse CSP with arbitrary real weights? Linear decision trees of polynomial depth exist (Kane–Lovett–Moran), and Theorem 2 handles bounded rank.
7. **Beyond 2^{cN^{9/10}} values.** Theorem 1 is deterministic (Remark 5). Can the threshold on the number of values be raised by combining residues with the near-optimal sets of [JMNW]? Only values close to OPT have to be separated, so a bound on the number of values of w on {x : w(x) ≤ OPT + Δ}, for a large Δ, would suffice if the window could be imposed.

## Credits

- A. Jabal Ameli, N. Mohrin, J. Nederlof, S. Wang, *A Subexponential-Time Algorithm for the Traveling Salesperson Problem*, arXiv:2612.27184 (2026). The bit-scaling algorithm, Lemmas 2.2–2.10, 3.1 and 4.1 are theirs.
- T. Koana, S. Kumabe, J. Nederlof, *Subexponential-time algorithms for k-Set Cover and Hamiltonicity via containers*, arXiv:2612.05927 (Theorem 2.2 and Appendix A; Lemma 5.5 tour encoding).
- OpenAI, *The Exponential Time Hypothesis is False* (October 2026), Theorem D.1. Anthropic, *A 2^{o(n)} time algorithm for 3-SAT* (2026).
- A. Frank, É. Tardos (Combinatorica 1987). M. Sipser (STOC 1983); L. Stockmeyer (STOC 1983); M. Jerrum, L. Valiant, V. Vazirani (TCS 1986). M. Brehm, Y. Ishai, N. Resch (ITC 2026). R. Impagliazzo, R. Paturi, F. Zane (JCSS 2001); C. Calabro, R. Impagliazzo, R. Paturi (2006). R. Karp (1972). E. Horowitz, S. Sahni (1974). K. Bringmann (SODA 2017). K. Gyarmati, M. Matolcsi, I. Z. Ruzsa (Combinatorica 2010). H. L. Bodlaender, M. Cygan, S. Kratsch, J. Nederlof (Inf. Comput. 2015). D. Kane, S. Lovett, S. Moran (JACM 2019). P. L. Chebyshev (prime bounds).
- Earlier packages in this repository: BitScalingWeightedCSPAuditAndCoveringBound; SemiringsAndCancellationInSubexponentialTSP; TSPFineGrainedAndParameterisedLandscape; WhichProblemsBecomeSubexponentialAfterTSP; WeakETHClassAndCountingBarriersAfterSubexponentialTSP.
