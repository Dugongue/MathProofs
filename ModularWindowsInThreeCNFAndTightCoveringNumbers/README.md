# Modular windows in 3-CNF with linear size, and tight covering numbers for K-sum representations

Status: Informal, for review.

**Summary.** We settle two open questions left in *BitScalingWeightedCSPAuditAndCoveringBound*, a package about the bit-scaling method of Jabal Ameli, Mohrin, Nederlof and Wang (arXiv:2612.27184) for weighted sparse CSPs and TSP. (1) A modular window [Σ v_i x_i mod P ∈ I] on N Boolean variables with an ℓ-bit modulus has a fan-in-2 Boolean circuit, and hence a parsimonious 3-CNF encoding, of size O(N(1 + ℓ/log N) + ℓ²). For P = poly(N) this is O(N), not Θ(N log N). A counting argument shows the size is optimal up to a constant factor whenever ℓ ≤ N/log N. So the closure axiom (G3) of that package's Theorem G holds for 3-CNF taken as a closed class, and the remark that high arity is needed for (G3) is withdrawn. (2) The maximum K-sum covering number of a sparse-CSP solution set is 2^{Θ(N log k/k)}. So the log k in the sampler's upper bound is real. The ceiling for the method, Corollary 3.3 of that package, improves accordingly to 2^{Ω(N (log log N)^{1/2}/(log N)^{1/4})}.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Every modular window on N variables with modulus P < 2^ℓ has a fan-in-2 circuit of size O(N(1 + ℓ/log N) + ℓ²). For P ≤ N^c the size is O_c(N). | PROVED |
| 1′ | Hence (Tseitin) it has a 3-CNF encoding with O(N(1 + ℓ/log N) + ℓ²) auxiliary variables and clauses, in which the auxiliary values are determined by x. | PROVED |
| 1″ | Threshold gates [Σ w_i x_i ≥ θ] with ℓ-bit integer weights have circuits and 3-CNF encodings of size O(N(1 + ℓ/log N) + ℓ). | PROVED |
| 2 | Lower bound: for every P ≥ 2 with ℓ = ⌈log₂ P⌉ ≤ N/2, some window [Σ v_i x_i ≡ 0 mod P] needs Ω(N + Nℓ/log N) clauses in every 3-CNF encoding, with any number of auxiliary variables. So result 1′ is tight for ℓ ≤ N/log N. | PROVED |
| 3 | Theorem G (closure axioms) holds for the class of 3-CNF formulas, with size = number of variables plus clauses. | PROVED (given Theorem G of the earlier package) |
| 4 | For every k ≥ 2 and N a multiple of 32k, there is a sparse CSP with N/(32k) constraints of arity 32k on disjoint blocks whose solution set F has cov_k(F) ≥ 2^{N(3 log₂ k + 4)/(32k)}. With the sampler bound O(N(k+1)^{N/k}), the maximum covering number is 2^{Θ(N log k/k)}. | PROVED |
| 5 | Ceiling for the method: in the cost model of Corollary 3.3 of the earlier package, the time is ≥ 2^{Ω(N (log log N)^{1/2}/(log N)^{1/4})} for every choice of K. | PROVED (in that cost model) |

Logarithms are to base 2.

---

## 1. Modular windows and threshold gates in linear size

**Setting.** Let N ≥ 16, P ≥ 2, ℓ := ⌈log P⌉, v ∈ {0, …, P−1}^N and I ⊆ Z_P an interval. The window is W(x) := [Σ_i v_i x_i mod P ∈ I] for x ∈ {0,1}^N. Circuits have fan-in 2 over {∧, ∨, ¬}. We use three standard facts:

- (F1) *Counting.* The binary value of the number of ones among s bits can be computed with O(s) gates (a tree of full adders; each full adder takes three bits of equal weight and returns a sum bit and a carry bit, so it removes one bit).
- (F2) *Multi-operand addition.* The sum of q numbers of w bits each can be computed with O(qw + w + log q) gates (carry-save reduction to two numbers, then one ripple-carry adder).
- (F3) *Comparison with a constant* of w bits costs O(w) gates, and so does a w-bit multiplexer.

**Theorem 1.** W has a circuit of size O(N·(1 + ℓ/log N) + ℓ²).

*Proof.* Put r := ⌊log N − 3 log log N⌋. Then r ≥ (log N)/4 for N ≥ 16 and 2^r ≤ N/(log N)³. Write each v_i in base 2^r: v_i = Σ_{g<G} 2^{gr} d_{i,g} with digits d_{i,g} ∈ [0, 2^r) and G := ⌈ℓ/r⌉ ≤ 4ℓ/log N + 1.

*Stage A (digit classes).* For each g < G and each d ∈ [1, 2^r), let C_{g,d} := {i : d_{i,g} = d}. For fixed g these classes are disjoint subsets of [N]. Compute n_{g,d} := Σ_{i ∈ C_{g,d}} x_i by (F1). This costs O(Σ_d |C_{g,d}|) = O(N) for each g, so O(GN) in all. Each n_{g,d} has at most log N + 1 bits.

*Stage B (digit sums).* For each g compute T_g := Σ_d d·n_{g,d}. Expanding each constant d in binary, T_g is the sum of at most r·2^r shifted copies of the numbers n_{g,d}, each of at most log N + 1 + r ≤ 3 log N bits. By (F2) this costs O(r 2^r log N) = O(2^r log² N) = O(N/log N) for each g, so O(GN/log N) in all. Note T_g < N·2^{2r}, so T_g has at most 3 log N bits.

*Stage C (reduction mod P).* Now Σ_i v_i x_i = Σ_g 2^{gr} T_g = Σ_{g,t} 2^{gr+t} b_{g,t}, where b_{g,t} is bit t of T_g. Let c_{g,t} := 2^{gr+t} mod P, a constant below P. Then S′ := Σ_{g,t} c_{g,t} b_{g,t} is congruent to the window sum mod P. It is a sum of q ≤ 3G log N numbers of ℓ bits, each equal to a constant times a bit, so by (F2) it costs O(qℓ). Since 0 ≤ S′ < qP, the residue S′ mod P is S′ − jP for the unique j < q with 0 ≤ S′ − jP < P. Computing all q differences, the q comparisons and the selection costs O(qℓ) by (F2) and (F3). The final test "residue ∈ I" is two comparisons with constants, O(ℓ). Stage C costs O(qℓ) = O(Gℓ log N) = O(ℓ² + ℓ log N).

*Total.* O(GN + GN/log N + ℓ² + ℓ log N). Since G = O(1 + ℓ/log N) and ℓ log N ≤ N + ℓ² (if ℓ ≤ N/log N then ℓ log N ≤ N, otherwise ℓ log N ≤ ℓ²), the total is O(N(1 + ℓ/log N) + ℓ²). ∎

*Remark.* The saving over the natural Θ(N log N) adder-tree encoding comes from Stage A. Only 2^r ≈ N/log³ N distinct digit values exist, so all multiplications by constants happen after counting, on the counts and not on the N inputs. This is Lupanov's representation idea, splitting the weight matrix into blocks of rows with few distinct column patterns. We have not found Theorem 1 stated in the literature, but it may be folklore. A web search on threshold circuit size turned up polynomial-size depth-two constructions and Lupanov's work on threshold elements, and nothing of this form.

**Corollary 1′ (3-CNF).** Introduce one variable z_γ per gate γ. Encode z = a ∧ b by (¬z ∨ a), (¬z ∨ b), (z ∨ ¬a ∨ ¬b), z = a ∨ b dually, and z = ¬a by two 2-clauses. Add the unit clause on the output gate. The result is a 3-CNF φ(x, z) with |z| = size and at most 3·size + 1 clauses. For each x there is exactly one z with φ(x, z) if W(x) = 1, and none otherwise. So the encoding is parsimonious, which matters for counting engines. For P ≤ N^c it uses O_c(N) auxiliary variables. ∎

**Corollary 1″ (threshold gates).** Let w ∈ Z^N with |w_i| < 2^ℓ and θ ∈ Z. Replacing x_i by 1 − x_i when w_i < 0 shifts θ and makes all weights nonnegative. Run Stages A and B. Then compute the exact sum Σ_g 2^{gr} T_g: these are G numbers with at most ℓ + log N bits each, which costs O(G(ℓ + log N)) by (F2). Finish with one comparison with θ. The total is O(N(1 + ℓ/log N) + ℓ), and Tseitin gives the same bound in 3-CNF. ∎

**Theorem 2 (lower bound).** Let P ≥ 2, ℓ = ⌈log P⌉ and ℓ ≤ N/2. If for every v ∈ Z_P^N the relation Z(v) := {x : Σ v_i x_i ≡ 0 mod P} has a 3-CNF encoding Z(v) = {x : ∃y φ_v(x, y)} with at most c clauses, then c ≥ max(N/3, (N − ℓ)(ℓ − 1)/(6 log N + 10)).

*Proof.* (a) Take v = (1, …, 1). Flipping any x_i changes the sum by ±1 ≢ 0, so Z(v) depends on every x_i. Every x_i must then occur in φ_v, and since a clause has at most 3 literals, c ≥ N/3.

(b) *Many distinct relations.* Let q := ℓ and fix v_j := 2^{j−1} mod P for j ≤ q. Let the remaining v_i (i > q) be arbitrary. For i > q, consider the set Y_i := {y ∈ {0,1}^q : e_i + (y, 0) ∈ Z(v)}. It consists of the y whose binary value val(y) satisfies val(y) ≡ −v_i mod P. It is nonempty because val takes every value in [0, 2^q) ⊇ [0, P). So Z(v) determines v_i mod P for every i > q, and there are at least P^{N−q} distinct relations Z(v).

(c) *Few formulas.* Auxiliary variables that occur in no clause can be dropped, so φ_v has at most N + 3c variables. A clause is chosen from at most (2(N + 3c) + 2)^3 options, if we allow a padding symbol so that formulas with fewer clauses are counted too. So at most (2N + 6c + 2)^{3c} relations have encodings with ≤ c clauses. If c ≥ N² the claim holds, because ℓ ≤ N. Otherwise 2N + 6c + 2 ≤ 9N², and 3c·log(9N²) ≥ (N − ℓ) log P ≥ (N − ℓ)(ℓ − 1). This gives the bound. ∎

So for ℓ ≤ N/log N, the optimal worst-case 3-CNF size of ℓ-bit modular windows is Θ(N(1 + ℓ/log N)). The same counting gives Ω(Nℓ/log N) gates for fan-in-2 circuits.

**Corollary 3 (Theorem G for 3-CNF).** Take the class 𝒞 of 3-CNF formulas with a designated set of visible variables, and let s be the number of variables plus clauses. Then the axioms (G1)–(G4) of Theorem G in *BitScalingWeightedCSPAuditAndCoveringBound* hold with a constant c depending on the exponent of P:

- (G1) Fixing a variable adds a unit clause.
- (G2) Column sums: each coordinate constraint Σ_{i≤k} x^i_r = c_r is a count of k bits followed by an equality test, which takes O(k) gates by (F1) and (F3). So O(kN) for all coordinates. For the binary-encoding variant, make the count outputs visible.
- (G3) Modular windows: Corollary 1′.
- (G4) XOR gates encode with four 3-clauses each.

(G0) holds with the deterministic #3-SAT algorithm of the OpenAI refutation of the Exponential Time Hypothesis (October 2026), which runs in 2^{O(n log log n/√log n)} with n ≤ s. So Theorem G applies to 3-CNF as a closed class. ∎

The first bullet of the earlier package's §4 remarks said bounded-arity encodings of (G3) use Θ(N log N) auxiliary variables, which at the √log rate is fatal. That remark is withdrawn: they need only O(N). This does not change any rate in the earlier packages. Their min-weight k-SAT results already went through sparse CSPs (§5.4 of that package). What changes is that the whole [JMNW] pipeline can stay inside 3-CNF. Corollary 1″ also gives a bounded-arity proof of the O(n)-wire threshold-gate encoding (Corollary 5.1 there) for weights of O(log n) bits, and O(nℓ/log n) wires for ℓ-bit weights.

---

## 2. Covering numbers of K-sum representations

**Definitions** (from the earlier package). For E ⊆ {0,1}^N and k ≥ 1, kE is the set of sums of k elements of E in Z^N, and R_E(a, k) := {x ∈ E : a − x ∈ (k−1)E}. The covering number cov_k(E) is the least |𝒜| with 𝒜 ⊆ kE and E = ∪_{a∈𝒜} R_E(a, k). Proposition 3.1 there gives a sparse-CSP solution set with cov_k ≥ 2^{N/(4k)}, and the sampler gives cov_k(E) ≤ O(N(k+1)^{N/k}) for every E.

**Lemma 4 (large B_k sets in the cube).** Let k ≥ 2, b := 32k and m₀ := (2k)^4. There are m₀ distinct vectors in {0,1}^b such that distinct k-multisets of them have distinct sums in Z^b.

*Proof.* Draw v_1, …, v_{m₀} independently and uniformly from {0,1}^b. Suppose two distinct k-multisets have equal sums. Removing their common part leaves disjoint nonempty multisets C, D of a common size j ≤ k, with multiplicities c_i, d_i > 0 and Σ_C c_i v_i = Σ_D d_i v_i. Let s := |supp C| + |supp D|, so 2 ≤ s ≤ 2k.

*Probability for one pair (C, D).* The coordinates are independent. In each coordinate the event says that Σ_{i} a_i X_i = 0, where the s coefficients a_i ∈ {c_i, −d_i} are nonzero integers and the X_i are independent uniform bits. Substituting X_i = (1 + ε_i)/2 turns this into the event that Σ a_i ε_i equals one fixed value. By the Erdős form of the Littlewood–Offord inequality (P. Erdős, Bull. AMS 51, 1945), its probability is at most C(s, ⌊s/2⌋)·2^{−s} ≤ s^{−1/2}. The last inequality follows from C(2n, n) ≤ 4^n/√(πn) and, for odd s = 2n + 1, from C(2n+1, n)/2^{2n+1} ≤ C(2n, n)/4^n. So the pair is bad with probability at most s^{−b/2}.

*Number of pairs with support size s.* Choose the support in at most m₀^s ways and split it between C and D in at most 2^s ways. Given the side sizes and j, the multiplicities on each side form a composition of j, at most 2^{j−1} each. The size j takes at most k values. So there are at most k·2^s·4^k·m₀^s ≤ k·16^k·m₀^s pairs.

*Union bound.* The expected number of bad pairs is at most Σ_{s=2}^{2k} 2^{log k + 4k + h(s)}, where h(s) := 4s log(2k) − 16k log s comes from m₀^s·s^{−b/2}. The function h is convex in s, so on [2, 2k] its maximum is at an endpoint. We have h(2) = 8 log(2k) − 16k and h(2k) = −8k log(2k), and h(2) ≥ h(2k) for k ≥ 2. So the sum is at most 2k·2^{log k + 8 log(2k) − 12k} = 2^{10 log k + 9 − 12k}. This is < 1 for every k ≥ 2: it equals 2^{−5} at k = 2, and the exponent decreases with k. So some outcome has no bad pair. In particular the case C = {u}, D = {w} shows the v_i are distinct. ∎

**Theorem 4.** Let k ≥ 2 and let N = 32k·m. There is a sparse CSP on N variables, consisting of m constraints of arity 32k on disjoint blocks, each given by a table of (2k)^4 rows, whose solution set F satisfies

  cov_k(F) ≥ (16k³)^m = 2^{N(3 log k + 4)/(32k)}.

Hence max_F cov_k(F) = 2^{Θ(N log k/k)} over sparse-CSP solution sets, uniformly in k ≥ 2 (with the arity 32k ≤ N^{9/10}).

*Proof.* Let E₀ be the set from Lemma 4, impose x_β ∈ E₀ on each block β, and put F := E₀^m. Let a ∈ kF and x ∈ R_F(a, k), so a = x + y_2 + … + y_k with y_i ∈ F. On each block, a_β is the sum of the k-multiset {x_β, y_{2,β}, …, y_{k,β}} ⊆ E₀. By Lemma 4 the multiset is determined by a_β, and x_β is one of its at most k distinct members. So |R_F(a, k)| ≤ k^m, and

  cov_k(F) ≥ |F|/k^m = ((2k)^4/k)^m = (16k³)^m.

The upper bound is the sampler's, 2^{N log(k+1)/k + O(log N)}. The ratio of the two exponents is bounded by an absolute constant. ∎

So the log k in the exponent is real. This answers open question 3 of *BitScalingWeightedCSPAuditAndCoveringBound* up to the constant in the exponent: the lower bound constant is 3/32 against 1 for the upper bound.

**Corollary 5 (sharper ceiling).** In the cost model of Corollary 3.3 of the earlier package, membership in R_F(a, K) is certified by K copies of the instance, and a query on n variables costs 2^{Θ(n/√log n)}. Any run that maintains [JMNW]'s invariant with K-sums then takes time

  ≥ 2^{max(c·N log K/K, c·KN/√log N)} ≥ 2^{Ω(N (log log N)^{1/2}/(log N)^{1/4})}

for every K ≥ 2. The first term comes from Theorem 4 and Corollary 3.2 there, and the second from the query cost.

*Proof.* The two terms balance at K²/log K = Θ(√log N), that is, at K = Θ((log N)^{1/4}(log log N)^{1/2}). There log K = Θ(log log N), and both terms equal Θ(N (log log N)^{1/2}/(log N)^{1/4}). For smaller K the first term is larger, and for larger K the second is. ∎

This improves the earlier ceiling 2^{Ω(N/(log N)^{1/4})} by a factor (log log N)^{1/2} in the exponent. The achieved rate (log N)^{1/8} is unchanged, and so is the gap to the ceiling.

---

## 3. Effect on earlier packages

- *BitScalingWeightedCSPAuditAndCoveringBound*:
  - Open question 4 (bounded arity) is **settled positively**: O(N) auxiliary variables suffice for P = poly(N) (Corollary 1′). This is tight (Theorem 2).
  - The (G3) remark in §4 is withdrawn, and Theorem G applies to 3-CNF (Corollary 3).
  - Open question 3 (tight covering numbers) is **settled** up to the constant in the exponent: 2^{Θ(N log k/k)}, so the log k is real (Theorem 4).
  - Corollary 3.3 improves to Corollary 5.
- *TSPFineGrainedAndParameterisedLandscape*, open question 2, second half ("a better covering bound than (t+1)^{N/t}"): the answer is **no** in the worst case, up to the constant in the exponent, by Theorem 4.
- *SubexponentialCountingEngineInGeneralForm*, open question 3 (threshold gates in the engine): this was already answered for the tensor engine by Corollary 5.1 of the first package. Corollary 1″ gives the same O(n) wires in bounded arity (3-CNF) for O(log n)-bit weights.

## 4. Remaining open questions

1. The constant in Theorem 4. Is max cov_k = 2^{(1+o(1)) N log k/k}? Better B_k sets in {0,1}^b would need size about k^{b/k}, which is the volume bound.
2. Theorem 1 for ℓ ≫ N/log N, where the ℓ² term of Stage C dominates. Is there an O(Nℓ/log N) circuit for all ℓ?
3. The (log N)^{1/8} versus ceiling gap (now (log N)^{1/4}/(log log N)^{1/2}): can t-sums be represented with O(K) rather than O(tK) copies?
4. Long weights, counting optima, real weights, and polynomial space (questions 2 and 5 and §5.8 of the earlier package) are untouched.

## Credits

- A. Jabal Ameli, N. Mohrin, J. Nederlof, S. Wang, *A Subexponential-Time Algorithm for the Traveling Salesperson Problem*, arXiv:2612.27184 (2026): the bit-scaling method, K-sum representations and the invariant used in Corollary 5.
- OpenAI, *The Exponential Time Hypothesis is False* (October 2026): the deterministic #k-SAT algorithm used for (G0).
- P. Erdős, *On a lemma of Littlewood and Offord*, Bull. AMS 51 (1945).
- O. B. Lupanov: the representation (block) method for circuit synthesis, used in Stage A.
- G. S. Tseitin: the clause encoding of circuits.
- K. Gyarmati, M. Matolcsi, I. Z. Ruzsa (Combinatorica 2010): the sumset covering behind the sampler bound.
- Earlier packages in this repository: BitScalingWeightedCSPAuditAndCoveringBound; TSPFineGrainedAndParameterisedLandscape; SemiringsAndCancellationInSubexponentialTSP; SubexponentialCountingEngineInGeneralForm.

Authored by AI; not verified by humans.
