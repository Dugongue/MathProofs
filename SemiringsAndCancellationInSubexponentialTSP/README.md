# Semirings and Cancellation in Subexponential TSP

**Status: Informal, for review.**

This is a crossover with A. Jabal Ameli, N. Mohrin, J. Nederlof and S. Wang, *A Subexponential-Time Algorithm for the Traveling Salesperson Problem*, arXiv:2612.27184 (16 Dec 2026, CC BY 4.0), cited below as [JMNW]. [JMNW] gives a randomized O\*(2^{O(n log log n/(log n)^{1/36})}) algorithm for directed TSP with binary integer weights (their Theorem 1.2). It goes through a weighted sparse CSP algorithm (their Theorem 1.1), which reduces to the unweighted sparse CSP decision algorithm (their Theorem 2.1, running time 2^{O(n/√log n)}). Theorem 2.1 is their reformulation of the refutations of the Exponential Time Hypothesis by OpenAI (2026) and Anthropic (2026), following Theorem 2.2 of Koana–Kumabe–Nederlof. All of these are cited results here. [JMNW] observe that the algebraic-cancellation algorithms for Hamiltonicity (Björklund; Koana–Kumabe) do not carry over to TSP because the min-sum semiring has no additive inverses. Their method replaces cancellation by bit-scaling and additive-combinatorial covering.

**Summary.** We pin down where cancellation sits in the [JMNW] method and what each part costs.

1. Bit-scaling and covering are needed only for long weights. If every weight has at most N^{9/10}/4 bits, a binary adder tree plus binary search reduces minimum-weight sparse CSP to O(N + log W) unweighted queries at the unweighted rate. So TSP with weights below 2^{n^{9/10}/5} runs in 2^{O(n (log log n)^{1/2}/(log n)^{1/4})}, deterministically if Theorem 2.1 is deterministic.
2. Re-optimising the parameters of [JMNW] gives the general-weight exponents (log N)^{1/8} for weighted CSP and (log n)^{1/16} for TSP, in place of 1/18 and 1/36. More generally, an engine with saving f becomes saving f^{1/4} after the method.
3. The method has three layers that rest on three different algebraic structures:
   - the covering layer is idempotent (union in the Boolean semiring), which is why counting fails there;
   - the weight-control layer is ordered (a one-sided bound, Lemma 2.3 of [JMNW]), which is why exact-target problems fail there;
   - the evaluation layer is a ring (residues mod P in a window where Z → Z/P is injective), and that is where the cancellation now sits.
4. Semiring homomorphisms formalise the "no additive inverse" remark. There are exactly two homomorphisms from the tropical semiring on N to the Boolean semiring, none from any additively idempotent semiring to any nonzero ring, and none in the other direction. The lowest-degree valuation N[y] → tropical is a homomorphism, but on Z[y] it fails exactly when cancellation occurs. This explains why ring algorithms give only pseudo-polynomial weighted versions.
5. Monotone and tropical circuit lower bounds stay unconditional: Jerrum–Snir show (min,+) circuits for TSP have exponential size. They are consistent with [JMNW] because the algorithm reads weights bit by bit and reduces them mod P. Comparison-based linear decision trees, by contrast, already have polynomial depth (Kane–Lovett–Moran).
6. For circuit lower bounds from satisfiability algorithms, the weighted algorithm reopens nothing that the unweighted engine could not reach.

## Results table (most important first)

| # | Statement | Status |
|---|---|---|
| 1 | **Window theorem.** Sparse CSP on N variables, weights in {0..W} with ⌈log₂(NW+1)⌉ ≤ N^{9/10}/4. A minimum-weight satisfying assignment (and the value; the count too, given a counting engine) is found with O(N + log(NW)) calls to the sparse-CSP decision algorithm on ≤ 3N variables: time 2^{O(N/√log N)} with Theorem 2.1. No bit-scaling, no sampling. | PROVED MODULO [JMNW] Thm 2.1 |
| 1′ | **TSP with moderately long weights.** Directed TSP on n vertices with weights < 2^{n^{9/10}/5} in time 2^{O(n √(log log n) / (log n)^{1/4})}. The algorithm is deterministic if Theorem 2.1's algorithm is. With an engine of rate 2^{O(n/f(n))} the bound is 2^{O(n √(log f / f))}. | PROVED MODULO [JMNW] Thm 2.1, Lemmas 3.1, 4.1 |
| 2 | **Exponent transfer law.** The proof of [JMNW] Thm 1.1 with an engine of rate 2^{O(n/f(n))} gives 2^{O(N log f / f^{1/4})}. The cause is a t³ blow-up of variables against the covering loss (log t)/t. With f = √log (Thm 2.1): weighted sparse CSP in 2^{O(N log log N/(log N)^{1/8})} and TSP in 2^{O(n log log n/(log n)^{1/16})}, improving 1/18 and 1/36. For engines 2^{εn}: 2^{O(ε^{1/4} log(1/ε)) N}. The method's hypothesis by itself refutes ETH. | PROVED MODULO [JMNW] Thm 2.1 and Lemmas 2.4–2.10 (constants in Thm 2.1 uniform over the sparse family, as stated there) |
| 3 | **Three-layer anatomy.** (a) Lemma 2.3 of [JMNW] fails for exact-target windows: explicit counterexample with a represented set equal to the whole cube. (b) The covering by representatives is a union of existential projections: counting through it needs inclusion–exclusion of length 2^{\|U\|} or a universal quantifier. (c) The window step is injectivity of Z → Z/P on an interval of length < P. | (a),(c) PROVED; (b) OBSTRUCTION (method-level) |
| 4 | **Homomorphism table.** Hom(T_N, B) = {support, zero-test}; Hom(T_Z, B) = Hom(T_R, B) = {support}; no homomorphism between a nonzero ring and an additively idempotent semiring in either direction. The lowest-degree map N[y]∖0 → T_N is a homomorphism; on Z[y] it is only a valuation, with equality exactly when there is no leading cancellation. Corollary: a "polynomial sieve" Hamiltonicity algorithm becomes a TSP algorithm with an overhead factor Õ(nW) and no better by this route. | PROVED |
| 5 | **Tropical circuits versus algorithms.** (min,+) circuits for directed TSP have exponential size (Jerrum–Snir 1982, unconditional and unaffected). [JMNW] gives Boolean circuits of size 2^{o(n)}·poly(n,b) for b-bit weights. Linear decision trees over the reals have depth poly(n) (Kane–Lovett–Moran). The three models sandwich the truth, and [JMNW] must leave the tropical model through bit access and residues mod P. | PROVED MODULO cited results |
| 6 | **Lower bounds from satisfiability algorithms.** Decision is the W = 0 case of Thm 1.1. A threshold gate of fan-in k has integer weights of O(k log k) bits (Muroga), so a gate with k log k ≤ N^{9/10}/4 is handled by the window theorem at the unweighted rate. The only new gate type is one global threshold gate of fan-in near N, and after the blow-up the weighted engine is weaker (saving f^{1/4}). No target that the wire-count analysis of the unweighted engine excluded (NEXP, NQP, THR∘THR, magnification) is reopened. | OBSTRUCTION PROVED; the one-gate extension is a CONJECTURE (needs a deterministic or randomness-tolerant template) |
| 7 | **Group requirement.** The weight-control step needs a homomorphism w from the index group to Z. Over a torsion group such as (Z/m)^N only w = 0 exists, so the representation has to live in a torsion-free group. Representation is a random transversal of the translates x + (t−1)F inside tF, all in the Boolean group semiring B[Z^N]. | PROVED |
| 8 | **Two cancellation-free mechanisms in [JMNW].** §3 (rank-based representative sets over F₂, after Bodlaender–Cygan–Kratsch–Nederlof) and §2 (bit-scaling with covering) follow the same pattern: **values ordered, indices ring**. Weights are only compared, or reduced in an injective window. Ring operations act on index vectors (F₂^{2^{k−1}}; Z^N; Z/P). | PROVED (structural reading of the proofs) |

Notation: T_N = (N ∪ {∞}, min, +), T_Z and T_R similarly; B = ({0,1}, ∨, ∧). A *sparse CSP* is as in [JMNW]: N variables, constraints of arity ≤ N^{9/10}, total scope O(N) with a fixed constant, each constraint evaluable in N^{O(1)} time. F ⊆ {0,1}^N is the set of satisfying assignments. "Engine of rate f" means a decision algorithm for sparse CSPs on n variables running in 2^{O(n/f(n))}, f nondecreasing. Theorem 2.1 of [JMNW] is rate f = √log n. (A text extraction of the paper loses the square root; the LaTeX source has 2^{O(n/√log n)}.)

---

## 1. Window theorem: moderate weights need no scaling

**Theorem 1.** Let I be a sparse CSP on N variables with weights w_i ∈ {0,…,W}, and let λ := ⌈log₂(NW+1)⌉ ≤ N^{9/10}/4. Then min_{x∈F} w·x, and a minimiser, can be computed with ⌈λ⌉ + N + 1 calls to a sparse-CSP decision algorithm on at most 3N variables. With Theorem 2.1 of [JMNW] the time is O\*(2^{O(N/√log N)}). For an engine of rate f the time is O\*(2^{O(N/f(N))}). With a sparse #CSP counting algorithm, the number of minimisers is obtained the same way.

*Proof.* Every value w·x with x ∈ {0,1}^N lies in [0, NW] ⊂ [0, 2^λ). Partition [N] into g := 2⌈N^{1/10}⌉ groups B of size ≤ N^{9/10}/2. For each group introduce λ fresh Boolean variables s_B and the constraint "s_B is the binary expansion of Σ_{i∈B} w_i x_i". The sum is below 2^λ, so no reduction mod anything is needed. Build a binary tree with these g leaves. For each internal node v introduce λ fresh variables s_v and the constraint "s_v = s_{left(v)} + s_{right(v)}" as λ-bit integers. No overflow occurs, since every partial sum is ≤ NW. At the root add the unary-in-blocks constraint "s_root ≤ θ". Call the result I_θ.

*Sparsity.* New variables: (2g − 1)λ ≤ 4N^{1/10}·N^{9/10}/4 + O(λ) = N + o(N), so n ≤ 3N. Leaf constraints have arity ≤ N^{9/10}/2 + λ ≤ (3/4)N^{9/10}, internal ones 3λ ≤ (3/4)N^{9/10}, and the root λ. All are ≤ n^{9/10}. The added total scope is N + O(gλ) = O(N), so total scope stays O(n) with an absolute change of constant. Each new constraint is evaluated by λ-bit addition or comparison in polynomial time. The original constraints are unchanged and their arities are ≤ N^{9/10} ≤ n^{9/10}. Hence I_θ is a sparse CSP.

*Correctness.* The new variables are functionally determined by x, and I_θ is satisfiable iff ∃x ∈ F with w·x ≤ θ. If I is infeasible (one call with θ = NW), return ∞. Otherwise binary search over θ ∈ [0, NW] finds OPT with ⌈λ⌉ calls. Fix x_1, …, x_N one at a time in I_OPT, keeping satisfiability (N calls). This gives a minimiser. For counting, replace the root constraint by "s_root = OPT". Since auxiliary variables are determined by x, the number of satisfying assignments of the new instance is #{x ∈ F : w·x = OPT}. ∎

**Corollary 1′ (TSP).** Directed TSP on n vertices with integer weights in [0, 2^{n^{9/10}/5}) and n large is solvable in time 2^{O(n √(log log n)/(log n)^{1/4})}. With an engine of rate f the time is 2^{O(n √(log f/f))}. The algorithm is deterministic if the engine is: Lemmas 3.1 and 4.1 of [JMNW] are deterministic listing procedures.

*Proof.* Follow the proof of Theorem 1.2 of [JMNW] with parameter r and replace their Theorem 1.1 by Theorem 1. Lemma 3.1 (with r) lists 2^{O((n/r) log r)} subgraphs with O(nr) edges, one of which contains a minimum-weight tour. Its perturbed weights are used only inside the listing. The CSPs receive the original weights. For 2 ≤ r ≤ log² n, Lemma 4.1 lists 2^{O(nr/log³ n + n^{2/3} log² n)} sparse CSPs per subgraph on N = O(n (log log n)² + nr) variables with n ≤ N. Each satisfying assignment encodes a tour of equal weight, and every tour is encoded. Since N ≥ n, the weight bound gives λ ≤ N^{9/10}/4, so Theorem 1 solves each instance in 2^{O(N/f(N))} = 2^{O(nr/f(n))} when r ≥ (log log n)². The total is 2^{O((n/r) log r + nr/f(n))}. Take r := ⌈√(f(n) log f(n))⌉. With f = √log n, r ≈ (log n)^{1/4}(log log n)^{1/2} lies in [(log log n)², log² n]. Both terms are O(n √(log f/f)). ∎

*Remarks.*
- For long weights, order-preserving weight compression cannot reach N^{9/10} bits in general. The superincreasing weights w_i = 2^{i−1} induce the binary order on {0,1}^N, and any w′ inducing the same order has w′_i > Σ_{j<i} w′_j, hence needs ≥ N − 1 bits. That instance is easy for another reason: it is lexicographic minimisation, solved by N self-reduction queries. Bit-scaling interpolates between these two easy ends: polynomial weights (window) and superincreasing weights (lexicographic).
- For an unconstrained F = {0,1}^N, an exact target with log W ≤ N^{9/10} is Subset Sum, which the pseudo-polynomial dynamic program already solves in 2^{o(N)}. Theorem 1 matters when F is a genuinely constrained family such as tour encodings.

## 2. Exponent transfer law

**Theorem 2.** Suppose sparse CSPs on n variables are decidable in 2^{O(n/f(n))} with f nondecreasing and f(n) → ∞. Then the algorithm of [JMNW, §2] with parameter t and K = t² runs in O\*(2^{O(N (log t)/t + t³N/f(N))}). With t = f(N)^{1/4} the weighted sparse CSP is solved in O\*(2^{O(N log f(N)/f(N)^{1/4})}), and TSP in 2^{O(n log f(n)/f(n)^{1/8})}. For f = √log, from Theorem 2.1 of [JMNW], the exponents are N log log N/(log N)^{1/8} and n log log n/(log n)^{1/16}. These improve the published (log N)^{1/18} and (log n)^{1/36}.

*Proof (accounting only; all correctness is [JMNW]'s).* Collect the per-round costs from [JMNW, §2.3–2.5] as functions of t:
- the cover bound |A_j| ≤ 2^{O(N(log t)/t)} (Lemma 2.6);
- O(N) decision queries per vector on O(KN) = O(t²N) variables (Line 4 and Lemma 2.4);
- represent (Lemma 2.5) on an instance J with n_J = O(t²N) variables, whose sampler queries have Θ(n_J t) = O(t³N) variables, total scope O(n_J t), and arities ≤ t + ⌈log(t+1)⌉, repeated 8L(N+b) times with L = (t+1)^{N/t};
- compress (Lemma 2.6), which makes |D| ≤ |A_j|·8L(N+b) queries on O(KN) variables per iteration, over 2bL² iterations.

Each query on m ≤ O(t³N) variables costs 2^{O(m/f(m))} ≤ 2^{O(t³N/f(N))}, since f is nondecreasing and m ≥ N. All other factors are 2^{O(N(log t)/t)}·poly, and there are ℓ = O(log W) rounds. This gives the first bound. Balancing (log t)/t against t³/f gives t = f^{1/4}.

For TSP, combine with Lemmas 3.1 and 4.1 as in Corollary 1′. The total exponent is (n/r) log r + nr log f/f^{1/4}, and r = f^{1/8} balances it. The published proof uses t = (log N)^{1/18}, so that √log N = Θ(t⁹) and t³N/f ≤ N/t⁶. That is valid but not balanced. ∎

**Corollary 2.1 (constant-exponent engines).** With an engine 2^{εn}, the bound is 2^{O(εt³ + (log t)/t)N}. Taking t = ε^{−1/4} gives 2^{O(ε^{1/4} log(1/ε))N}. The transfer ε ↦ ε^{1/4} is the method's exchange rate.

**Corollary 2.2.** The hypothesis of the method (sparse CSPs in 2^{εn} for every ε > 0, or in 2^{o(n)}) already implies that ETH fails. After the sparsification lemma of Impagliazzo–Paturi–Zane, 3-CNF on n variables is a sparse CSP. So the reduction was vacuous before the ETH refutations. It also cannot turn a fixed-base Hamiltonicity algorithm (Björklund, Koana–Kumabe) into a (2−δ)^n TSP algorithm: it needs a CSP engine closed under the gluing operations of §3 below, not a graph algorithm.

## 3. Three-layer anatomy: idempotent cover, ordered control, ring window

Write R_F(a, K) = {x ∈ F : a − x ∈ (K−1)F} as in [JMNW, §2.1].

**(a) The ordered layer: Lemma 2.3 of [JMNW] needs a one-sided bound.** Lemma 2.3 bounds w(x) for represented x using w(x_i) ≥ OPT_j for *every* x_i ∈ F, which is a one-sided, order-theoretic fact. For an exact-target window A′ = {x ∈ F : |w(x) − θ| ≤ N} the analogue fails.

*Counterexample (PROVED).* Let F = {0,1}^N, let w be any weights with a balanced vector x* satisfying w(x*) = w(**1**)/2 =: θ, and let K = 2. Then x* and its complement **1** − x* both lie in A′, so a = **1** ∈ 2A′. But R_F(**1**, 2) = {x : **1** − x ∈ F} = F is the whole cube, with weights spread over [0, 2θ]. In the min version the same a forces w(**1**) ≤ 2(OPT + N). Every y ∈ F then has w(y) ≥ OPT and w(**1** − y) ≥ OPT, so w(y) ≤ OPT + 2N, and the represented set stays near-optimal. ∎

So the method uses order, not just group structure, on values. For F = {0,1}^N and weights of Ω(N) bits the exact-target problem is Subset Sum. Whether Subset Sum on n items is in 2^{o(n)} is open. Its former ETH-based lower bound is void after the ETH refutations, and the best known worst-case bound is still about 2^{n/2} (Horowitz–Sahni; Schroeppel–Shamir; Nederlof–Węgrzycki for space–time refinements).

**(b) The idempotent layer: covering is a union.** The invariant A_j ⊆ ∪_{a∈𝒜_j} R_F(a, K) is a statement in the Boolean semiring: union of existentially defined sets. Each R_F(a, K) and each finite intersection R_F(a,K) ∩ R_F(a′,K) is a projection of a sparse CSP (use K + K − 1 copies). Counting the union by inclusion–exclusion needs 2^{|𝒜_j|} terms with |𝒜_j| = 2^{Θ(N(log t)/t)}. Disjointification ("x is represented by a and by no earlier a′") needs the complement of a projection, a universal quantifier, which sparse-CSP decision does not provide. This is an OBSTRUCTION for counting optimal solutions with long weights by this method. Not a lower bound. With moderate weights, counting goes through Theorem 1. For TSP it then breaks at the sparsification step, since Lemma 3.1(iii) of [JMNW] preserves *some* optimal tour, not all of them.

**(c) The ring layer: the window.** If S ⊆ Z lies in an interval [c, c+P), reduction mod P is injective on S and order-preserving after subtracting c. [JMNW, Lemma 2.4] uses exactly this with c = 2OPT_j and P = 2KN + N + 1. The tropical question "minimum of S" becomes a question about residues in the ring Z/P. That question is encoded as modular-sum constraints, and the decision engine, which internally uses algebraic cancellation (counting), answers it. Bit-scaling keeps the window width polynomial at every scale (Lemma 2.2: OPT_{j+1} ∈ [2OPT_j, 2OPT_j + N]). Representation keeps every surviving assignment inside the window (Lemma 2.3).

So cancellation has not been removed. It has been confined to a polynomial-width window and to the index space, while the cover layer is idempotent and the control layer is ordered. Each failure mode above is the failure of one layer: counting fails at (b), exact targets at (a), long weights without scaling at (c).

## 4. Semiring homomorphisms

**Proposition 4.1.** Let h : T_N → B be a semiring homomorphism, so h(∞) = 0, h(0) = 1, h(min(a,b)) = h(a) ∨ h(b) and h(a+b) = h(a) ∧ h(b). Then h is the support map (h(a) = 1 iff a < ∞) or the zero test (h(a) = 1 iff a = 0). Both are homomorphisms. For T_Z and T_R only the support map exists.

*Proof.* For a ≤ b, h(a) = h(min(a,b)) = h(a) ∨ h(b), so h is antitone. For n ≥ 1, h(n) = h(1)^{∧n} = h(1). So h is determined by h(1) ∈ {0,1}, giving the two maps. Additivity of the zero test: a + b = 0 iff a = b = 0, and min(a,b) = 0 iff a = 0 or b = 0. For T_Z: h(a) ∧ h(−a) = h(0) = 1 forces h ≡ 1 on Z. The same argument works for R. ∎

**Proposition 4.2.** There is no semiring homomorphism from an additively idempotent semiring S to a nonzero ring R, and none from a ring to such S unless S is trivial.

*Proof.* In R, h(1) = h(1 ⊕ 1) = h(1) + h(1) gives h(1) = 0 = h(0), so R = 0. Conversely, if g : R → S, then g(1) ⊕ g(−1) = g(0) = 0_S. In an idempotent semiring with x ⊕ y = 0, we get x = x ⊕ (x ⊕ y) = x ⊕ y = 0, so g(1) = 0 and S is trivial. ∎

*Reading.* The [JMNW] remark that "the min-sum semiring does not have an additive inverse" becomes Proposition 4.2: a cancellation algorithm over a ring cannot be pushed forward or pulled back to T_N homomorphically. By Proposition 4.1, a Boolean decision about the *same* polynomial sees only "OPT < ∞" and "OPT = 0". Recovering OPT needs *modified instances*, the window filters of Theorem 1 and [JMNW, Lemma 2.4]. Distributive lattices are different. There the threshold maps a ↦ [a ≤ θ] are homomorphisms to B and separate points (Birkhoff–Stone), so lattice-valued (bottleneck) optimisation is O(log) Boolean queries with unary restrictions. This is the retraction phenomenon used for finite bounded distributive lattices in the earlier package [IdempotentSemiringBilinearSystems](../IdempotentSemiringBilinearSystems/). For T_N the threshold maps preserve ⊕ but not ⊗, which is exactly why a knapsack-type filter is needed.

**Proposition 4.3 (valuation).** v : N[y]∖{0} → N, v(f) = min{k : [y^k]f ≠ 0}, extended by v(0) = ∞, is a semiring homomorphism N[y] → T_N. On Z[y], v(fg) = v(f) + v(g) (Z is a domain) and v(f+g) ≥ min(v(f), v(g)), with equality unless the lowest terms cancel.

*Proof.* Coefficients in N cannot cancel. Over Z the lowest coefficients multiply to a nonzero product, and in a sum they can cancel. ∎

**Corollary 4.4 (pseudo-polynomial lift; standard).** Let a Hamiltonicity algorithm decide whether P_G(X) = Σ_{H} c_H(X) ≢ 0 over a field of characteristic p, summing over Hamiltonian cycles with nonzero polynomials c_H in auxiliary variables, using r evaluations at random points. Determinant-sum algorithms of Björklund type have this shape. Substitute X_e ↦ X_e y^{w(e)} and compute modulo y^{nW+1}. The coefficient of y^{OPT} is Σ_{w(H)=OPT} c_H(X), a nonzero polynomial whenever the c_H are distinct monomials, and lower coefficients vanish identically. So Schwartz–Zippel finds OPT with overhead Õ(nW). By Proposition 4.3 the lift is a homomorphism only on positive coefficient sets. The overhead W comes from the degree of y, and no homomorphic route removes it (Proposition 4.2). This is the pseudo-polynomial barrier [JMNW] bypass. *Status:* PROVED for algorithms of the stated sieve shape. Whether the directed Koana–Kumabe algorithm has this shape is not checked here.

## 5. Tropical circuits, decision trees and algorithms

- **Tropical model.** Jerrum and Snir (JACM 1982) prove exponential lower bounds for monotone arithmetic circuits for the permanent and the Hamiltonian-cycle polynomial, and the corresponding bounds for (min,+) circuits solving the assignment problem and TSP. See also Jukna, *Tropical Circuit Complexity* (2023). These are unconditional and unaffected by the ETH refutations. Bellman–Held–Karp is a (min,+) circuit of size O(n² 2^n), so the tropical complexity of directed TSP is 2^{Θ(n)} up to the constant in the exponent.
- **Boolean model.** By Theorem 1.2 of [JMNW], with amplification and Adleman's argument, there are Boolean circuits of size 2^{o(n)}·poly(n, b) computing a minimum tour for all n-vertex instances with b-bit weights. Amplification is one-sided: every returned tour is verified, and the minimum over runs is correct if one run succeeds. For b ≤ n^{9/10}/5 these circuits are uniform and of size 2^{O(n√(log log n)/(log n)^{1/4})} by Corollary 1′ (deterministic if Theorem 2.1 is).
- **Linear decision trees.** Minimising w·χ_H over tours is point location in the arrangement of hyperplanes {w : w·(χ_H − χ_{H′}) = 0}. These are ≤ (n!)² hyperplanes in R^{n²} with coefficients in {−1, 0, 1}. Kane, Lovett and Moran (STOC 2018 / JACM 2019) give linear decision trees of depth polynomial in the dimension and in log of the number of hyperplanes for arrangements with small integer coefficients, so depth poly(n). Meyer auf der Heide (1984) did the same earlier for knapsack.

*Reconciliation (PROVED MODULO the cited results).* The order of strength is: tropical circuits (exponential), then uniform algorithms (2^{o(n)} after [JMNW], superpolynomial unless P = NP, which is open), then linear decision trees (polynomial, non-uniform). [JMNW] cannot be a (min,+) circuit. It leaves that model at two named points: taking the top j bits of a weight (⌊w/2^{ℓ−j}⌋, not tropically computable) and reducing mod P (Lemma 2.4). Inside, it calls a Boolean engine that uses counting. Tropical lower bounds therefore say nothing about algorithms here. The assignment problem already showed this (exponential tropical complexity, polynomial-time Hungarian method). The new fact is that the tropical-VNP-complete Hamiltonian-cycle polynomial now has subexponential bit complexity on binary inputs.

## 6. Lower bounds from satisfiability algorithms

Earlier packages in this repository analysed feeding the unweighted ETH-refuting engines into algorithms-to-lower-bounds theorems ([LimitsOfTheETHRefutingCounterForLowerBounds](../LimitsOfTheETHRefutingCounterForLowerBounds/), [WireCountLowerBoundsFromTensorContraction](../WireCountLowerBoundsFromTensorContraction/), [ThresholdGatesInTheETHCountingEngine](../ThresholdGatesInTheETHCountingEngine/), [MagnificationGapForCountingLowerBounds](../MagnificationGapForCountingLowerBounds/)). The verdict there: the engine is nontrivial only up to about n√log n wires, the only surviving target is Williams' SAT template for wire counts, and NEXP, NQP, THR∘THR and magnification are not reached.

**Proposition 6.1.** Every circuit class C for which Theorem 1.1 of [JMNW] gives a nontrivial C-SAT algorithm already gets one from Theorem 2.1, unless C contains a gate whose CSP encoding needs the weighted objective. Such a gate is a linear threshold gate whose minimal integer weights have more than N^{9/10}/4 bits, so its fan-in k has k log k ≳ N^{9/10} (Muroga: every threshold function on k inputs has integer weights of O(k log k) bits). At most one such gate can be the global objective.

*Proof.* C-SAT is the W = 0 case. A threshold gate of fan-in k with weights of O(k log k) ≤ N^{9/10}/4 bits is encoded by the adder tree of Theorem 1 as constraints inside a sparse CSP. Several such gates are fine as long as their trees have total size O(N). The weighted objective is a single linear form, so only one gate can use it. ∎

**Corollary 6.2 (OBSTRUCTION).** After the t³ blow-up, Theorem 1.1's saving is f^{1/4} ≤ f (Theorem 2), so its wire threshold is lower than the unweighted one. None of the excluded targets reopens. *Conjecture:* the E^NP wire-count bound extends to circuits with one additional top threshold gate of arbitrary fan-in and weights, at saving (log m)^{1/8}/log log m. This needs either a deterministic Theorem 1.1 or a check that the template tolerates the randomness. The earlier wire-count package already handles threshold gates with weights of bit length β at degree O(β + log f). The extension matters only when β exceeds that engine's degree cap.

## 7. The group behind the representation

**Proposition 7.1.** Let G be an abelian group, E ⊆ G finite, w : G → Z a homomorphism, and a ∈ KE with w(a) ≤ K(min_E w + Δ). Then every x ∈ E with a − x ∈ (K−1)E satisfies 0 ≤ w(x) − min_E w ≤ KΔ. If G is torsion, for example G = (Z/m)^N, every homomorphism G → Z is zero.

*Proof.* The first part is the [JMNW] Lemma 2.3 computation, using only additivity of w. For the second, m·w(g) = w(mg) = 0 in Z forces w(g) = 0. ∎

So the covering must take place in a torsion-free index group. In Z^N, Lemma 2.7 (Gyarmati–Matolcsi–Ruzsa) and the box bound |tE| ≤ (t+1)^N give |x + (t−1)E| ≥ |tE|/L. Representation is then a *transversal* of the translates {x + (t−1)E : x ∈ E} inside tE. Random choice gives a transversal of size O(L·N), which is what the sampler of [JMNW, Lemma 2.5] produces approximately. All of this is arithmetic in the Boolean group semiring B[Z^N] (finite subsets, union, Minkowski sum). The earlier package [BooleanGroupSemiringsAndTheIdempotenceWall](../BooleanGroupSemiringsAndTheIdempotenceWall/) found that the torsion-free rank of G, not idempotence, decides the logic of B[G]. The same parameter appears here for a different reason: a nonzero weight homomorphism requires torsion-free rank ≥ 1.

## 8. Values ordered, indices ring

[JMNW] combine a min-sum objective with linear algebra twice:

1. **§3, representative linkages over F₂.** Theorem 3.3 of [JMNW] is Theorem 3.16 of Bodlaender–Cygan–Kratsch–Nederlof. Candidates are processed in increasing weight, and a candidate is kept iff its vector is F₂-independent of those kept so far. This is the matroid greedy algorithm. Weights are only compared, while cancellation acts on vectors in F₂^{2^{k−1}} indexed by matchings. Claim 3.5 of [JMNW] is the exchange argument.
2. **§2, bit-scaling with covering.** Weights are only compared, or reduced mod P inside an injective window (§3(c)). Cancellation acts on assignment vectors in Z^N (a − x ∈ (K−1)F) and inside the decision engine.

In both cases the values live in an ordered monoid and the indices in a ring or group. That is the precise sense in which TSP "bypasses cancellation": the cancellation moves from the value semiring to the index structure.

## Open questions

1. **Counting.** Can the number of optimal solutions of a sparse weighted CSP with arbitrary binary weights be computed in 2^{o(N)}? The cover layer is idempotent (§3(b)). One would need a representation by a *partition*, or signed representatives whose inclusion–exclusion collapses.
2. **Exact targets.** Is Subset Sum on n items in 2^{o(n)}, or in 2^{(1/2−ε)n} worst case, now that its ETH-based lower bound is void? What lower bound replaces it? Via the Weak ETH and a sparsification-free reduction, the best is 2^{n^{1/3−o(1)}}-type, since unsparsified 3-CNF has up to n³ clauses.
3. **Exponent.** Can the t³ blow-up be cut to t² (represent without nesting the K copies inside t copies)? That would give the transfer ε ↦ ε^{1/3}. Can the general-weight TSP exponent reach the moderate-weight rate √(log log n)/(log n)^{1/4}?
4. **Real weights.** Is TSP with real weights on a real RAM (additions and comparisons only) solvable in uniform time 2^{o(n)}? Kane–Lovett–Moran give polynomial-depth non-uniform comparison trees, and [JMNW] needs bit access.
5. **Algebraic analogue.** Is there a ring-side analogue: arithmetic circuits of size 2^{o(n)} for the Hamiltonian-cycle polynomial over Q or F_p? This would not contradict VP ≠ VNP (cited as a 2026 result), which is a superpolynomial separation. Ryser-type circuits have size 2^n·poly.
6. **Determinism.** Is Theorem 2.1 of [JMNW] deterministic as reformulated (the OpenAI #k-SAT algorithm is)? If so, Corollary 1′ is a deterministic subexponential TSP algorithm for all weights below 2^{n^{9/10}/5}.
7. **Polynomial-sieve shape.** Does the directed Hamiltonicity algorithm of Koana–Kumabe have the sieve shape of Corollary 4.4, giving O\*(1.9133^n·W) for TSP?

## Credits

- A. Jabal Ameli, N. Mohrin, J. Nederlof, S. Wang, *A Subexponential-Time Algorithm for the Traveling Salesperson Problem*, arXiv:2612.27184 (2026). All of Theorems 1.1, 1.2, 2.1, Lemmas 2.2–2.10, 3.1–3.2 and 4.1 used above are theirs. Our contributions are the window theorem, the re-balanced accounting, the anatomy, and the homomorphism and model statements.
- OpenAI, refutation of the Exponential Time Hypothesis (deterministic #k-SAT in 2^{O_k(n log log n/√log n)}), October 2026; Anthropic, *A 2^{o(n)} Time Algorithm for 3-SAT* (2026, cited as [2] in [JMNW]).
- T. Koana, S. Kumabe, J. Nederlof (sparsification and the CSP reformulation, Theorem 2.2, Lemmas 3.1, 5.1, 5.5 of their paper); Ajaykrishnan E S, D. Lokshtanov, S. Saurabh, J. Xue, *After ETH: Directed Hamiltonicity in Subexponential Time*, arXiv:2612.06420.
- H. L. Bodlaender, M. Cygan, S. Kratsch, J. Nederlof, rank-based approach (Inf. Comput. 2015).
- K. Gyarmati, M. Matolcsi, I. Z. Ruzsa, sumset inequality (Combinatorica 2010); M. Brehm, Y. Ishai, N. Resch (hash circuits); D. Aharonov, M. Ben-Or, F. Brandão, O. Sattath (isolation lemma).
- A. Björklund, determinant sums (SIAM J. Comput. 2014); T. Koana, S. Kumabe (directed Hamiltonicity 1.9133^n).
- M. Jerrum, M. Snir, monotone arithmetic and (min,+) lower bounds (JACM 1982); S. Jukna, tropical circuit complexity.
- D. Kane, S. Lovett, S. Moran, linear decision trees (STOC 2018 / JACM 2019); F. Meyer auf der Heide (knapsack decision trees, 1984).
- S. Muroga (threshold weights); L. Adleman (BPP ⊆ P/poly); R. Impagliazzo, R. Paturi, F. Zane (sparsification); E. Horowitz, S. Sahni; R. Schroeppel, A. Shamir; J. Nederlof, K. Węgrzycki (Subset Sum); A. Frank, É. Tardos (weight compression); G. Birkhoff, M. Stone (distributive lattices).
- N. Fischer; N. Fischer, C. Jin, Y. Xu (covering arguments for APSP and (min,+)-convolution, cited by [JMNW] as related).
