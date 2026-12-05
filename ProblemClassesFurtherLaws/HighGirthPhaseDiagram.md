# Weak-ETH high-girth phase diagram, counting, and the backdoor exchange rate

Status: informal written proofs, unaudited. Citations marked (recall) were not re-read. Priority: checked against this repository (6e1aee1, no hits beyond HypoWorlds mentions of Weak ETH), research/ (no backdoor notes) and one literature search (Lampis, arXiv 2407.09683, SODA 2026; see §5).

## 0. Notation

All formulas are mixed 2/3-CNF with distinct literals per clause. N = number of occurring variables. Incidence graph G: bipartite on variables and clauses, forests have girth ∞.

- **s\*** = inf{ρ : width-≤3 SAT in time 2^{O(s^ρ)}poly}, s = number of literal occurrences (size exponent).
- **e\*** = the same with s replaced by the number of variables (Weak ETH ⇔ e\* = 1).
- Sparsification (Brunner et al., Lemma 2.2, via the package): s\* ≤ e\* ≤ g(s\*) := s\*(1+C)/(1+Cs\*). So s\* < 1 ⇔ e\* < 1.
- **F(θ,γ)**: occurrence ≤ 3, at most N^θ variables in ternary clauses, girth ≥ N^γ.
- **F⁺(θ,γ)**: F(θ,γ) and also at most N^θ variables of occurrence 3. The package's family is F⁺(1/a, 1−1/a) (avg occurrence ≤ 2+N^{1/a−1} is exactly "≤ N^{1/a} degree-3 variables").
- e(θ,γ), e⁺(θ,γ) = inf{ρ : 2^{O(N^ρ)}poly algorithm on the family}. #-versions: #s\*, #e etc.
- **c(G)** = cyclomatic number E − V + (#components).

## 1. Decision phase diagram

### Lemma 1 (cyclomatic kernel). PROVED.
Every occurrence-≤3 formula φ with cyclomatic number c can be transformed in polynomial time into an equisatisfiable occurrence-≤3 formula φ' of size O(c+1), whose ternary variables are a subset of φ's.

*Proof.* (i) **Prune.** A leaf variable x (one clause C): set x to satisfy C, delete C and x. A leaf clause (unit (l)): set l, delete clauses containing l, drop ¬l from others (an empty clause means UNSAT). Both moves preserve satisfiability, never raise degrees, never create cycles. Repeat until G is a 2-core. Components that are bare cycles are 2-CNF: solve them and delete.
(ii) **Kernel.** In the 2-core every vertex has degree 2 or 3. Width = degree, because literals are distinct. Let H be the multigraph on the degree-3 vertices, whose edges are the maximal threads of degree-2 vertices. From 2E = 3|V(H)| + 2(#deg-2) we get |V(H)| = 2(c'−1) and |E(H)| = 3(c'−1) per component, with c' ≤ c.
(iii) **Contract threads.** Take a thread a – y₁ – … – b between kernel vertices. Put u = a if a is a variable, else u = y₁; define v at the b end the same way. Between u and v there are only 2-clauses and degree-2 variables, which occur nowhere else. Compose the relations: ∃w[(l₁(u)∨l₂(w)) ∧ (l₃(w)∨l₄(v))] is the resolvent l₁∨l₄ when l₂, l₃ are opposite literals, and the full relation when they are equal. So the whole interior projects to one 2-clause on (u,v), a unit (if u = v), or nothing. Replacing it keeps every variable at occurrence ≤ 3 and preserves satisfiability exactly, by existential elimination of variables private to the thread.
Result: O(|E(H)|) = O(c) variables and clauses. ∎

### Lemma 2 (girth bounds cyclomatic number). PROVED modulo a cited bound (recall).
If G has max degree 3, V vertices and girth g, then c ≤ O((V/g)·log V).

*Proof.* Join components by bridges; this changes neither g nor c. Apply Bollobás–Szemerédi (recall: a graph with n vertices and n+k edges has girth ≤ 2(n/k+1)(log k + log log k + 4)) with k = c−1.
Alternative route: in the kernel H with thread lengths ℓ (total Λ ≤ 3N), keep the lightest |V(H)| + ⌈(c−1)/2⌉ edges. Each kept edge has length ≤ 2Λ/(c−1), and the kept graph has average degree ≥ 2.5. So by Alon–Hoory–Linial (recall) it has a cycle of O(log c) edges. ∎
Only c ≤ N^{1−γ+o(1)} is used below.

### Theorem 1 (exact diagram for the package's family). PROVED, unconditional.
For θ ∈ (0,1] and γ ∈ [0,1):

  **e⁺(θ,γ) = s\* · min(θ, 1−γ).**

*Upper bound.* Degree-3 vertices are the occurrence-3 variables (≤ N^θ) and the ternary clauses (≤ N^θ, since each ternary variable has ≤ 3 occurrences). From 2E − 2V = #deg3 − #deg1 we get c ≤ O(N^θ). Lemma 2 gives c ≤ Õ(N^{1−γ}). Lemma 1 then gives an instance of size O(min(N^θ, N^{1−γ}·log N)), which we solve with the size-exponent algorithm.
*Lower bound, θ+γ ≤ 1.* This is the package's Tovey construction with path length ℓ = s^{t}, so N = s^{1+t}, k = #deg3 = s = N^θ and girth 2ℓ = 2N^{1−θ} ≥ N^γ. An exponent-ρ algorithm gives size exponent ρ/θ, so e⁺ ≥ θs\*.
*Lower bound, θ+γ > 1.* Monotonicity gives F⁺(θ,γ) ⊇ F⁺(1−γ,γ), so e⁺ ≥ (1−γ)s\*. ∎

**Answers to goal 1.**
- **Is girth free?** Girth is free exactly on θ+γ ≤ 1. That half-plane is precisely what the Tovey path construction reaches: k·ℓ ≤ N with ℓ ≥ N^γ forces θ+γ ≤ 1.
- **Beyond the line**, girth caps the cyclomatic number at Õ(N^{1−γ}). The effective θ becomes 1−γ and θ no longer matters.
- **Exchange rate.** It is 1:1 between θ and 1−γ on the line, with slope s\* in each regime. The package is the single point (1/a, 1−1/a) on the kink line, where its "ρ < 1/a" is s\*·θ < θ.

### Theorem 2 (broad family F). PROVED.
Let E(β) be the exponent, in k, of occurrence-≤3 formulas with ≤ k ternary variables and size ≤ k^β. Then

  **e(θ,γ) = θ · E((1−γ)/θ),**

where:
- E(β) = βs\* for β ≤ 1;
- E(β) = e₂ for β ≥ 2, where e₂ is the variable exponent of "k-variable 3-CNF, ≤ k ternary clauses, arbitrary 2-CNF";
- E is nondecreasing, E(β)/β is nonincreasing (rename k' = k^{β'/β}), and s\* ≤ e₂ ≤ e\*.

*Upper bound.* The Lemma 1 kernel has ≤ k ternary variables and size O(c) ≤ k^{(1−γ)/θ}·polylog. Polylog factors are absorbed because E is continuous: E(β) ≤ E(β') ≤ (β'/β)E(β).
For β ≥ 2, use the package's projection instead. Its output has ≤ k ternary clauses (because 3m₃ ≤ 3k) and ≤ 4k² binary clauses.
*Lower bound.* Take an R_β instance with size S ≤ k^β, and copy each variable around a cycle of paths of length ℓ (Tovey). This gives ≤ 3k ternary variables, N = O(Sℓ) and girth 2ℓ. Pad with isolated implication cycles of length ≥ ℓ up to N = Θ(k^{1/θ}), and take ℓ = N^γ. The constraint Sℓ ≤ N holds because S ≤ k^β = N^{1−γ} up to constants.
For E(2) ≥ e₂, copy a P₂ instance to occurrence 3. Its size is O(k²) and it has O(k) ternary variables. ∎

Consequences:
- **Regimes.** On θ+γ ≥ 1, e = (1−γ)s\* (girth binds). On 2θ+γ ≤ 1, e = θe₂ (θ binds, girth free). The wedge between these two lines interpolates.
- **Corollary (Weak-ETH dichotomy).** If Weak ETH holds then s\* = e₂ = 1, so e ≡ e⁺ ≡ min(θ, 1−γ). If it fails then e⁺ < min(θ, 1−γ) and e < min(θ, 1−γ) at every point. The package's equivalence is one point of this dichotomy.
- **OPEN: is e₂ = s\*?** Projected dense 2-CNF on k variables needs Ω(k²/log k) edges for a generic projected order, by counting posets, even with auxiliary vertices. So equality would have to come from branching (sparsification-type), not compression.

### Phase-diagram laws. PROVED.
- **Axis type.** Both axes are honest **restrictions**, not dials: the ternary count and the girth (by BFS) are both polynomial-time recognisable. e is monotone in the order (θ↑, γ↓), as law L1 requires.
- **Level sets.** {e⁺ ≥ r} is a quadrant. Its boundary is an L-shaped, extremal 1-Lipschitz graph over the antidiagonal, consistent with L2.
- **The kink.** The kink line θ+γ = 1 runs parallel to the diagonal in order coordinates (θ, −γ). It is therefore **not** a phase boundary: it is the locus of corners of the level sets, where the binding restriction switches.
- **Homogeneity.** e = θE((1−γ)/θ) is the perspective function of E, homogeneous of degree 1 in (θ, 1−γ). Every non-smooth locus is a ray from the apex (θ,γ) = (0,1). So **this natural two-knob family has no interior critical point** (relevant to the synthesis's "best next thread 4").
- **Where homogeneity comes from.** The padding flow ℓ ↦ λℓ fixes k and N/g and acts as a homothety toward the apex.

## 2. Change of domain and counting

### Framing in ProblemClasses §4. PROVED, routine.
- **Tovey lengthening as an adjoint pair.** L = T_ℓ (thread lengthening) preserves ⊕ = disjoint union. On a target with implication relation M, h(T_ℓX, A) = h_w(X, R_ℓA), where R_ℓ replaces each consistency edge by the weight matrix M^ℓ, so R_ℓ = (M ↦ M^ℓ).
- **No loss for the standard Boolean target.** Cycle closure kills every non-constant pattern, since (M^ℓ)₁₀ = 0. In general the loss is ℓ-th-root cancellation; for example, swap² = id² identifies "≠" with "=" under T₂.
- **The backward projection is not of this type.** It is the existential pushforward ∃_{V∖K}, the left adjoint of weakening. In the Boolean semiring the image stays in 2-CNF: a pp-projection of majority-closed relations is majority-closed.
- **Counting changes the semiring.** In ℕ the pushforward is Σ, and the image w(σ) = #extensions leaves the unweighted class. "Projection preserves decision, not counts" is precisely that the semiring map ℕ → 𝔹 (support) does not commute with pulling back to unweighted #CSP.

### Theorem 3 (counting analogue on F⁺). PROVED.

  **#e⁺(θ,γ) = #s\* · min(θ, 1−γ).**

*Lower bound.* Tovey copying is parsimonious (unique extension). Disjoint sparsification preserves counts (Calabro–Impagliazzo–Paturi, recall).
*Upper bound.*
1. **Weighted kernel.** Run Lemma 1 with weights. Pendant trees become unary weight vectors by tree dynamic programming. A tree hanging off a kernel clause keeps its attaching variable as an extra occurrence-1 variable carrying a unary weight. Threads become 2×2 transfer matrices: products of 2-clause matrices J − E_{ab}, with tree weights folded in. The result is weighted #CSP on O(c) variables, with entries < 2^{N+2}.
2. **Gadgets mod p.** For a prime p ≤ poly(N), realise each weight w mod p by a 3-CNF gadget with O(log p) variables and exactly (w mod p) solutions on each (u,v) branch. Use a comparator z < w' guarded by the endpoint literals, with functional (Tseitin) auxiliaries so extensions are unique.
3. **Count.** The unweighted count of the gadget instance is ≡ #φ (mod p). Its size is O(c log N).
4. **Reconstruct.** Use primes up to O(N), whose product exceeds 2^{N+2}, and CRT. The time is 2^{O((c log N)^{#s\*+ε})}·poly. ∎

### Kills.
- **No count-preserving projection to k variables.** #φ can reach 2^{N−k} > 2^k.
- **The weights are not O(1)-gadget weights.** The thread (u∨y₁)(y₁∨y₂)… has the Fibonacci matrix as its transfer matrix. The ratios F_{ℓ+1}/F_{ℓ−1} are pairwise distinct, so no finite gadget set realises all of them, even up to scalars. The weights are genuinely weighted and carry Θ(N^γ) bits. Theorem 3 survives only because O(log N)-bit residues suffice.
- **The counting analogue fails for the broad family F.** With k = 0, Tovey-lengthened #2SAT lies in F(θ,γ) for every θ. Hence #e(θ,γ) ≥ (1−γ)·#s\*₂, independent of θ, while the upper bound is (1−γ)#s\*. Under a #ETH-type bound for #2SAT/#IS on cubic graphs (Dell–Husfeldt–Marx–Taslaman–Wahlén, recall), #e = 1−γ: the ternary/binary distinction disappears entirely for counting. (Note: the HypoWorlds archive treats fixed-width counting #ETH as false, so in project terms read this as "#s\*₂-scaled".) The extra F⁺ condition, bounding the occurrence-3 binary variables, is exactly what the counting direction needs.

## 3. General exchange rate: hardness carried by non-polymorphic constraints

Setting: finite-domain Γ = Γ_easy ∪ Γ_hard, poly-size instances, K = variables touching Γ_hard, |K| = k. This is the **deletion-backdoor** form: the easy part may touch K. Exponent is measured in k.

### Theorem 4 (NU projection). PROVED.
Suppose Pol(Γ_easy) contains an m-ary near-unanimity operation. Then the instance is equivalent, in polynomial time, to a k-variable instance of CSP(Γ_hard ∪ Π_{m−1}), with O(k^{m−1}) added constraints of arity m−1. Here Π_{m−1} is the set of (m−1)-ary relations pp-definable from Γ_easy. Conversely, every such k-variable instance is a legal instance: the pp-definitions add auxiliary variables that touch only easy constraints, and those are free. Hence

  exponent_k(Γ_easy ∪ Γ_hard, deletion) = variable exponent of CSP(Γ_hard ∪ Π_{m−1}).

For Boolean majority (2-CNF) with unrestricted occurrence, this is **= e\*** exactly.

*Proof.*
- R_B = pr_K Sol(B) is pp-definable, hence preserved by the NU.
- By Baker–Pixley, R_B is the conjunction of its projections to (m−1)-subsets of K.
- Each projection is computed by solving B ∧ (x_S = t). NU is idempotent, so the constants are preserved, and NU gives bounded strict width (Jeavons–Cohen–Cooper, recall), so each such instance is solved in polynomial time.
- For m = 3 on the Boolean domain this is exactly the package's projection.
∎

### Theorem 5 (sharpness). PROVED, given the Baker–Pixley converse (recall).
"Every projection of every Γ_easy-instance is a conjunction of bounded-arity pp-definable constraints on K, with no auxiliaries" holds iff Pol(Γ_easy) has an NU. Reason: the pp-definable relations are exactly the subpowers of the polymorphism algebra, and Baker–Pixley characterises an NU term by (m−1)-decomposability of all subpowers.

### Theorem 6 (semilattice/Horn easy part). The (2−ε)^k form is KNOWN (Lampis 2407.09683, Thm 22); the exponent form is PROVED by the same reductions.
For Horn easy part, the deletion- or strong-backdoor exponent in k equals c\*, the exponent of poly-size CircuitSAT in its number of inputs.
- (≤) For fixed σ ∈ {0,1}^K, Horn satisfiability is a polynomial-size least-model circuit.
- (≥) Use backdoor pairs (x_i, x̄_i) with the hard clause (x_i ∨ x̄_i) and the Horn clause (¬x_i ∨ ¬x̄_i). Encode the NNF of ¬C by forward Horn rules: AND as (a∧b → g); OR as (a → g), (b → g). Add the unit (¬z_out). Then the formula is satisfiable iff ∃σ: least model has z_out = 0, iff ∃σ: C(σ) = 1.

Succinctness kill: the projection of (a_i → z_i), (b_i → z_i), (∧z_i → c) is (∧_i (a_i ∨ b_i)) → c. Its CNF on K has 2^n irredundant prime clauses. So bounded width alone does **not** give the exchange rate. Improving Horn backdoors means improving CircuitSAT, which has circuit-lower-bound consequences in Williams' framework (recall). Improving 2-CNF deletion backdoors is just 3-SAT, and the unconditional ETH-false bound transfers to it.

### Theorem 7 (strong vs deletion 2-CNF backdoors). The (2−ε)^k form is KNOWN (Lampis Thm 15, via annotated s-t (non-)reachability and Immerman–Szelepcsényi); the exponent form is PROVED.
For a strong 2-CNF backdoor (each clause has ≤ 2 literals outside K), the residual 2-CNF B_σ is unsatisfiable iff an implication cycle y ⇝ ¬y ⇝ y exists using edges activated by K-literals. That is a poly-size nondeterministic branching program in σ. Conversely, the clauses (¬u ∨ v ∨ ¬ℓ), (s), (¬t) encode non-reachability, and NL/poly = coNL/poly closes the loop.
So the strong-backdoor exponent is b\* (NBP-SAT), with e\* ≤ b\* ≤ c\*. The *deletion* form (the package's) drops to e\* because the K-literals do not gate the 2-clauses, so the projection is a fixed 2-CNF.

### Theorem 8 (Mal'cev/affine easy part). PARTIAL.
The projection is an affine subspace A ⊆ F₂^K: compact, ≤ k equations, but of arity up to k. Parametrising A by d ≤ k free coordinates turns the instance into SAT for AND∘OR₃∘XOR on d inputs, and conversely. This is an exact identification. The exponent lies in [e\*, min(1, 2e\*)]: Tseitin chains add ≤ k²/4 auxiliaries. **The exact rate is OPEN.** A generic subspace has no sparse basis, so the 2e\* bound is what naive encoding gives.

### Counting version of the general theorem. KILLED.
#2SAT is #P-complete, so with k = 0 the easy part alone is hard. For counting, "easy" must mean affine (Creignou–Hermann, recall), not NU. The F⁺ counting result (Theorem 3) works only because bounded cyclomatic number makes the 2-CNF part tree- or thread-like.

### Summary trichotomy (deletion backdoor of size k, decision)

| Easy part's polymorphism | Projection onto K | Exponent in k |
|---|---|---|
| NU (2-CNF) | bounded-arity, O(k^{m−1}) constraints | = k-variable CSP; Boolean = e\* |
| Mal'cev (XOR), few subpowers but no NU | compact, unbounded arity | ∈ [e\*, min(1, 2e\*)] (OPEN) |
| Semilattice (Horn), no few subpowers | 2^{Ω(k)} clauses | = c\* (CircuitSAT) |

## 4. Novelty statement

- **Classical background.** Backdoors to 2-CNF/Horn give 2^k·poly (Williams–Gomes–Selman 2003; Gaspers–Szeider survey arXiv 1110.6387; no polynomial kernel for 2CNF/Horn backdoor evaluation unless NP ⊆ coNP/poly, per that survey).
- **Lampis 2024/SODA 2026.** Proves the SETH-regime equivalences "Horn backdoor ≡ CircuitSAT" and "strong 2-SAT backdoor ≡ annotated reachability / log-pathwidth modulator". Theorems 6–7 here are their exponent-regime transcriptions; credit Lampis.
- **Not found in that paper or the survey:**
  - the deletion-backdoor projection identity (Theorem 4) and its Baker–Pixley sharpness (Theorem 5);
  - the NU / Mal'cev / semilattice trichotomy;
  - the two-knob girth phase diagram (Theorems 1–2), with its homogeneity and no-critical-point corollary;
  - the counting results (Theorem 3 and the F-kill).
  
  The underlying moves (projection of 2-SAT, Baker–Pixley, thread contraction) are each classical, so the new content is the exact exponent bookkeeping and the characterisation, not new techniques.
- **To check before publishing:** the QBF-backdoor paper arXiv 2604.15927 (HORN / 2-SAT / AFFINE backdoors) for any overlap with Theorem 8; Lampis's unread sections (Thms 27–32).

## 5. Sources
- [Lampis, Circuits and Backdoors: Five Shades of the SETH, arXiv 2407.09683](https://arxiv.org/abs/2407.09683)
- [Gaspers–Szeider, Backdoors to Satisfaction, arXiv 1110.6387](https://arxiv.org/pdf/1110.6387)
- [QBF backdoors to HORN/2-SAT/AFFINE, arXiv 2604.15927](https://arxiv.org/pdf/2604.15927.pdf) (not read)
- WeakETHHighGirth package (Dugongue/MathProofs).
