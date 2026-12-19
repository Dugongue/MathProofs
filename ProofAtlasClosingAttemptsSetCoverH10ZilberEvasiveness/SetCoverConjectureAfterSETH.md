# Set Cover Conjecture after the fall of SETH: reduction to dense instances

> **Update (2026-12-18): this note is superseded. SeCoCo is false.** T. Koana, S. Kumabe and J. Nederlof, *Subexponential-time algorithms for k-Set Cover and Hamiltonicity via containers* (arXiv:2612.05927), compute the minimum size of a k-Set Cover in 2^{O(kn log log n/√log n)} time, which is 2^{o(n)} for every fixed k (indeed whenever k = o(√log n)). That refutes the conjecture outright, so the reduction to uniformly dense instances below (Theorem 6.1) and the dense-regime obstructions (row 9, §7) are moot. The other results stay correct as stated: rows 2–5, the k-Hitting Set bound and the ω = 9/4 tensor-rank observations. They are kept as a record. For the weighted versions see `WhichProblemsBecomeSubexponentialAfterTSP`.

**Status of ProofAtlas problem #154 (Set Cover Conjecture, SeCoCo), as originally written: the problem remains open.** We prove that every k-Set Cover instance in which a constant fraction of the universe has element degree at most c_k·√(log n) can be solved in time O*(2^{(1−Ω(1))n}). The same holds for every instance with at most c_k·n·√(log n) sets. Consequently SeCoCo is equivalent to its restriction to instances in which all but an ε-fraction of the elements have degree above c_k·√(log n). We also show that the tensor-rank route (Björklund–Kaski, Pratt) gets no input from ω = 9/4.

## Results

| # | Statement | Status | Inputs |
|---|-----------|--------|--------|
| 1 | Background: SeCoCo, per-k savings, the Cygan et al. equivalence class, the tensor-rank route | KNOWN | literature (cited in §1) |
| 2 | k-Set Cover with m sets reduces to satisfiability of a 3-CNF with at most (k+12)m + O(log m) variables and clause density at most k+42 | PROVED | elementary |
| 3 | For each fixed k, k-Set Cover is solvable deterministically in poly·2^{O_k(m/√log m)}. In particular it takes 2^{o(n)} time when m ≤ n·g(n) with g = o(√log n), and O*(2^{n/2}) time when m ≤ c_k·n√(log n) | PROVED | the 2026 #k-SAT algorithm (ETH is false) |
| 4 | Split theorem: for any B ⊆ U, k-Set Cover takes time O*(2^{n−|B|}·2^{O_k(M_B/√log M_B)}), where M_B is the number of sets meeting B | PROVED | item 2 + the 2026 #k-SAT algorithm |
| 5 | Low-degree theorem: if at least εn elements have degree ≤ c_k√(log n), the instance is solvable in O*(2^{(1−ε/2)n}) | PROVED | item 4 |
| 6 | Equivalent form: SeCoCo holds iff for every ε some k has no O*(2^{(1−ε)n}) algorithm on the instances with fewer than εn elements of degree ≤ c_k√(log n) | PROVED | item 5 |
| 7 | k-Hitting Set (sets of size ≤ k, parameter = universe size n) is solvable in (n+m)^{O(1)}·2^{O_k(n log log n/√log n)} | PROVED | the 2026 #k-SAT algorithm |
| 8 | ω = 9/4 refutes Strassen's asymptotic rank conjecture, so the Björklund–Kaski/Pratt implication is vacuous. The Pratt tensor T_k satisfies C(3k,k) ≤ R̃(T_k) ≤ 8^k, and its matrix-multiplication restrictions give only R̃(T_k) ≥ Σ_m C(k,m)^ω, which for ω = 9/4 is below C(3k,k) | PROVED | ω = 9/4 (2026); Pratt, arXiv 2311.02774 |
| 9 | Dense regime (m ≫ n√log n, and almost all degrees ≫ √log n): no black-box use of the subexponential #k-SAT algorithm is known; two concrete obstructions | OPEN as originally stated; moot, since SeCoCo is refuted by Koana–Kumabe–Nederlof (arXiv:2612.05927) via containers | — |

Throughout, O* hides factors polynomial in the input length, log is natural unless stated, and k is fixed.

---

## 1. Background (KNOWN)

**Definitions.** An instance of *k-Set Cover* is (U, F, t), where U is a universe of n elements, F is an explicitly listed family of m distinct subsets of U, each of size at most k, and t is an integer. The question is whether some subfamily of at most t members of F covers U. The *degree* of u ∈ U is deg(u) = |{S ∈ F : u ∈ S}|.

**SeCoCo** (Cygan, Dell, Lokshtanov, Marx, Nederlof, Okamoto, Paturi, Saurabh, Wahlström, "On problems as hard as CNF-SAT", arXiv 1112.2275; randomized form as in Krauthgamer–Trabelsi, "The Set Cover Conjecture and Subgraph Isomorphism with a Tree Pattern", arXiv 1711.08041) says the following. For every ε ∈ (0,1) there is a k such that no bounded-error randomized algorithm solves k-Set Cover in O*(2^{(1−ε)n}). The parameter is the **universe size n**. The number of sets m may be as large as Σ_{i≤k} C(n,i).

**Known facts used or contrasted.**
- (K1) For each fixed k, k-Set Cover is solvable in O*(2^{(1−ε_k)n}) for some ε_k > 0 that tends to 0 with k (Koivisto, "Partitioning into sets of bounded cardinality", IWPEC 2009). SeCoCo concerns uniformity in k.
- (K2) Cygan et al. (arXiv 1112.2275, abstract and §1) prove that SETH is equivalent to the conjectured hardness of Hitting Set, Set Splitting and NAE-SAT, each parameterized by the number of elements or variables. They do **not** prove Set Cover equivalent to SETH. They show that Steiner Tree (parameter: number of terminals), Connected Vertex Cover, Set Partitioning and Subset Sum (parameter: number of bits of the target) are as hard as Set Cover. They also show that a 2^{εn} algorithm with ε < 1 for counting set covers modulo 2 would refute SETH. All of these are one-directional "SETH ⇒ …" or "SeCoCo ⇒ …" statements. A refutation of SETH therefore says nothing about SeCoCo through them.
- (K3) Björklund–Kaski, "The asymptotic rank conjecture and the set cover conjecture are not both true" (arXiv 2310.11926, STOC 2024), and Pratt, "A stronger connection between the asymptotic rank conjecture and the set cover conjecture" (arXiv 2311.02774). Pratt (Def. 1.4) defines T_k = Σ X_S Y_T Z_U, with the sum over ordered partitions S ⊔ T ⊔ U = [3k] into three parts of size k. Its dimension is N = C(3k,k).
  - Pratt Thm. 1.9 solves balanced tripartitioning in time ((R̃(T_k)+ε)·27^k·C(3k,k)/…)^{n/k}.
  - Pratt Cor. 1.10: the asymptotic rank conjecture implies s-Set Cover in time (3/2^{2/3}+ε)^n.
  - Pratt Cor. 1.11: SeCoCo implies R̃(T_k) > (8−ε)^k for all large k.
  - Pratt Cor. 1.12: SeCoCo implies R(T_k) ≥ (2/(9k))·8^k for every k.
  - Pratt §1.1 notes that the asymptotic rank conjecture implies ω = 2.

**The 2026 fact used.** We use the 2026 result of OpenAI ("The Exponential Time Hypothesis is False", 25 Oct 2026, Theorem 1.1). For each fixed k there is a deterministic algorithm that counts the satisfying assignments of a k-CNF with N variables and M clauses. It runs in (N+M)^{O_k(1)}·2^{O_k(N log log N/√log N)} time. For every fixed D, on inputs with M ≤ DN it runs in (N+M)^{O_{k,D}(1)}·2^{O_{k,D}(N/√log N)} time (proved in its Appendix D.2). We call this **Theorem E**. Testing whether the count is positive decides satisfiability.

---

## 2. A linear-size 3-CNF for k-Set Cover in the set variables (PROVED)

**Lemma 2.1 (adder tree).** Let m ≥ 1 and 0 ≤ t' ≤ m. There is a fan-in-2 Boolean circuit with at most 10m + O(log² m) gates whose output is 1 exactly when x_1 + … + x_m ≤ t', on inputs x ∈ {0,1}^m.

*Proof.* Arrange the inputs as the leaves of a balanced binary tree of depth L = ⌈log₂ m⌉. Missing leaves are omitted, and a node with a single child passes the child's value through with no gates. A node at height j+1 receives two numbers, each at most 2^j and so written in j+1 bits. It adds them with a ripple-carry adder of j+1 full adders. A full adder uses 5 fan-in-2 gates: sum = a⊕b⊕c, carry = (a∧b)∨(c∧(a⊕b)). There are at most ⌈m/2^{j+1}⌉ ≤ m/2^{j+1} + 1 nodes at height j+1. The total is therefore at most Σ_{j≥0} 5(j+1)(m/2^{j+1} + 1) ≤ 10m + 5Σ_{j<L}(j+1) = 10m + O(log² m). The root holds w = Σx_i in L+1 bits. Comparing an (L+1)-bit number with the constant t' takes O(L) gates: scan from the most significant bit, keeping "already smaller" and "still equal" flags. ∎

**Lemma 2.2 (encoding).** Let (W, G, t') consist of a finite set W, a family G of m ≥ 1 subsets of a ground set, and an integer t' ≥ 0. Write deg_G(u) = |{S∈G : u∈S}| and assume Σ_{u∈W} deg_G(u) ≤ k·m. One can build, in polynomial time, a 3-CNF Φ with the following properties.
- Φ is satisfiable iff some at most t' members of G cover W.
- Φ has at most (k+12)m + O(log² m) variables.
- Φ has at most (k+42)m + O(log² m) clauses.

*Proof.* If some u ∈ W has deg_G(u) = 0, output the empty clause. Otherwise take a variable x_S for each S ∈ G.
- For u ∈ W with d = deg_G(u) ≤ 3, write the clause ∨_{S∋u} x_S, repeating a literal if needed.
- For d ≥ 4, with sets S_1,…,S_d containing u, use fresh variables z_1,…,z_{d−3} and the d−2 clauses (x_{S_1}∨x_{S_2}∨z_1), (¬z_1∨x_{S_3}∨z_2), …, (¬z_{d−3}∨x_{S_{d−1}}∨x_{S_d}).

  These clauses are satisfiable by some z exactly when some x_{S_i} = 1. If x_{S_i} = 1, set z_j = 1 for j < i−1 and z_j = 0 otherwise. If all x are 0, the clauses force z_1 = … = z_{d−3} = 1 and violate the last clause.
- Add the circuit of Lemma 2.1 on the inputs (x_S) with threshold t'. Give each gate g with inputs a, b a variable v_g and the at most 4 clauses of width ≤ 3 expressing v_g = op(a,b) (Tseitin). Add the unit clause (v_out).

Given x, the gate variables are forced, and the auxiliary z exist iff every element is covered. Hence Φ is satisfiable iff some x with Σx_S ≤ t' covers W.

Counting: the variables number at most m + Σ_u d_u + 10m + O(log² m) ≤ (k+12)m + O(log² m). The clauses number at most Σ_u d_u + 4(10m + O(log² m)) + 1 ≤ (k+41)m + O(log² m). ∎

---

## 3. Sparse instances (PROVED)

**Theorem 3.1.** For each fixed k there is a constant C_k and a deterministic algorithm that solves k-Set Cover with n elements and m sets in time (n+m)^{O_k(1)}·2^{C_k·m/√log m}, for m ≥ 2.

*Proof.* Apply Lemma 2.2 with W = U, G = F and t' = min(t, m). The degree condition holds because Σ_u deg(u) = Σ_S |S| ≤ km. The resulting 3-CNF has N ≤ (k+12)m + O(log² m) variables and at most D_k·N clauses with D_k = k+42 (since N ≥ m). Pad with unused variables to N ≥ 20. Apply the fixed-density case of Theorem E with clause width 3 and D = D_k. ∎

**Corollary 3.2.**
- (a) If g(n) = o(√log n), then for each k the restriction of k-Set Cover to instances with m ≤ n·g(n) is solvable in 2^{o(n)} time.
- (b) For each k there is c_k > 0 such that instances with m ≤ c_k·n√(log n) are solvable in O*(2^{n/2}).

*Proof.* x ↦ x/√log x is increasing for x ≥ 2. If m < n, the exponent is O(n/√log n). Otherwise m/√log m ≤ n·g(n)/√log n, which is o(n). For (b), take c_k = 1/(2C_k). ∎

So any family of instances witnessing SeCoCo must have m ≥ Ω_k(n√log n) sets. The trivial bound is 2^m, which only handles m ≤ (1−ε)n.

---

## 4. The split theorem (PROVED)

**Theorem 4.1.** Fix k. Let (U, F, t) be a k-Set Cover instance and B ⊆ U, with A = U \ B. Define:
- F_A = {S ∈ F : S ⊆ A},
- F_B = {S ∈ F : S ∩ B ≠ ∅},
- M_B = max(2, |F_B|).

The instance can be decided deterministically in time (n+m)^{O_k(1)}·2^{|A|}·2^{C_k·M_B/√log M_B}.

*Proof.* For Y ⊆ A let f(Y) be the least number of members of F_A whose union contains Y (∞ if none). The values f(∅) = 0 and

  f(Y) = min { 1 + f(Y \ S) : S ∈ F_A, min(Y) ∈ S }

give f for all 2^{|A|} sets Y in O(2^{|A|}·m·n) time. This is correct because some chosen set must contain the least element of Y, and the remaining sets must cover Y \ S. For Z ⊆ A let h(Z) be the least number of members of F_B whose union contains B ∪ Z.

*Claim:* the least size of a cover of U equals min_{Z⊆A} ( f(A\Z) + h(Z) ).

(≥) Let 𝒞 be a cover and split it into 𝒞_B = 𝒞 ∩ F_B and 𝒞_A = 𝒞 ∩ F_A. These are disjoint and exhaust 𝒞, because a set not meeting B lies in A. Put Z = A ∩ ∪𝒞_B. Then 𝒞_B covers B ∪ Z, since every element of B is covered only by sets meeting B. Also 𝒞_A covers A \ Z. So |𝒞| ≥ h(Z) + f(A\Z).

(≤) A cover of B ∪ Z from F_B together with a cover of A \ Z from F_A covers U.

The algorithm therefore loops over the 2^{|A|} sets Z ⊆ A. If f(A\Z) ≤ t, it decides whether h(Z) ≤ t − f(A\Z). This is the instance of Lemma 2.2 with W = B ∪ Z, G = F_B and t' = t − f(A\Z). Here Σ_{u∈W} deg_{F_B}(u) ≤ Σ_{S∈F_B}|S| ≤ k|F_B|. Each call costs poly·2^{C_k M_B/√log M_B} by Theorem E, exactly as in Theorem 3.1. The answer is YES iff some call succeeds. ∎

Theorem 3.1 is the case B = U.

---

## 5. Instances with many low-degree elements (PROVED)

**Theorem 5.1.** For each k let C_k be the constant of Theorem 4.1 and put c_k = 1/(4√2·(k+1)·C_k). For every ε ∈ (0,1] there is a deterministic algorithm with the following guarantee. On every k-Set Cover instance in which at least εn elements have degree ≤ c_k√(log n), it runs in O*(2^{(1−ε/2)n}).

*Proof.* Let B be the set of elements of degree ≤ c_k√(log n), so |B| ≥ εn, and apply Theorem 4.1. Then |F_B| ≤ Σ_{u∈B} deg(u) ≤ c_k|B|√(log n). Put M* = max(M_B, c_k εn√(log n)). Since x/√log x is increasing, the second exponent is at most C_k M*/√log M*. For n large, M* ≥ √n, so √log M* ≥ √((log n)/2). Hence C_k M*/√log M* ≤ √2·C_k·c_k·|B| = |B|/(4(k+1)) ≤ |B|/4. The total exponent is at most (n − |B|) + |B|/4 ≤ n − (3/4)εn, which gives O*(2^{(1−ε/2)n}). Small n is handled by a table. ∎

---

## 6. An equivalent form of SeCoCo (PROVED)

For a k-Set Cover instance I let λ_k(I) be the number of its elements of degree ≤ c_k√(log n), with c_k from Theorem 5.1. Call I **ε-heavy** if λ_k(I) < εn, i.e. more than (1−ε)n elements have degree above c_k√(log n).

**Theorem 6.1.** SeCoCo holds iff the following statement SeCoCo⁺ holds: for every ε ∈ (0,1) there is a k such that no bounded-error randomized algorithm solves k-Set Cover on ε-heavy instances in O*(2^{(1−ε)n}).

*Proof.*
- (SeCoCo⁺ ⇒ SeCoCo) An algorithm for all instances is in particular an algorithm for ε-heavy ones.
- (SeCoCo ⇒ SeCoCo⁺) Suppose SeCoCo⁺ fails. Then there is ε such that for every k some algorithm A_k solves the ε-heavy instances in O*(2^{(1−ε)n}). For any k and any instance I, compute λ_k(I) in polynomial time. If I is ε-heavy, run A_k. Otherwise run the algorithm of Theorem 5.1, in O*(2^{(1−ε/2)n}). This solves every k-Set Cover instance in O*(2^{(1−ε/2)n}) with the same error probability, for every k. So SeCoCo fails with ε/2. ∎

**Remarks.**
- Combined with Theorem 3.1, the hard core of SeCoCo has m ≥ (1−ε)c_k·n·(log n)^{1/2} sets. It is "uniformly dense": almost every element lies in ≳ √(log n) sets.
- The standard reductions from SAT to Set Cover produce instances with bounded degree on most of the universe (gadget elements). No such reduction can be a route to hardness at the 2^{(1−ε)n} scale any more.

---

## 7. The dual problem is subexponential (PROVED)

**Proposition 7.1.** For each fixed k, k-Hitting Set can be decided deterministically in (n+m)^{O_k(1)}·2^{O_k(n log log n/√log n)}. Its instances are an n-element universe, m sets of size ≤ k, and an integer t; the question is whether some set of ≤ t elements meets every member.

*Proof.* Take variables y_u (u ∈ U) and the monotone clause ∨_{u∈S} y_u for each set S, which has width ≤ k. Add the Tseitin encoding of the circuit of Lemma 2.1 on (y_u) with threshold t. The result is a max(k,3)-CNF with n + O(n) variables and m + O(n) clauses. It is satisfiable iff a hitting set of size ≤ t exists. Apply Theorem E, general-density case. ∎

This is the contrast that matters. Here the parameter n indexes the **variables** of a bounded-width CNF, as in Cygan et al.'s SETH-equivalent class (K2). In SeCoCo the parameter indexes the **clauses**, which have unbounded width, and the variables are the m sets. Dualizing turns k-Set Cover into Hitting Set with bounded *element frequency* parameterized by the number of sets, not by n.

---

## 8. The tensor-rank route and ω = 9/4 (PROVED)

We use the 2026 result (OpenAI math release of 24 Nov 2026) that the matrix-multiplication exponent is ω = 9/4.

**Proposition 8.1.** Strassen's asymptotic rank conjecture is false. Hence the hypothesis of Björklund–Kaski's main theorem and of Pratt's Cor. 1.10 fails, and those implications say nothing about SeCoCo.

*Proof.* The matrix multiplication tensor ⟨2,2,2⟩ ∈ C^4⊗C^4⊗C^4 is concise and tight, and its asymptotic rank is 2^ω. The conjecture asserts asymptotic rank 4 for it, i.e. ω = 2 (Pratt, §1.1). ∎

What remains of the route is unconditional. By Pratt's Cor. 1.11–1.12, SeCoCo fails if R̃(T_k) ≤ (8−δ)^k for some δ > 0 and large k, or if R(T_k) < (2/(9k))·8^k for some k. We place R̃(T_k) and record what ω contributes.

**Proposition 8.2.** C(3k,k) ≤ R̃(T_k) ≤ 8^k.

*Proof.* The lower bound holds because T_k is concise of dimension C(3k,k).

For the upper bound, let W = x_1y_0z_0 + x_0y_1z_0 + x_0y_0z_1. Then W = lim_{δ→0} δ^{-1}[(x_0+δx_1)(y_0+δy_1)(z_0+δz_1) − x_0y_0z_0], so W has border rank ≤ 2, and asymptotic rank equals asymptotic border rank (Bürgisser–Clausen–Shokrollahi, *Algebraic Complexity Theory*, Lemma 15.27, as cited by Pratt). Hence R̃(W) ≤ 2. The support of W^{⊗3k} is the set of index triples (a,b,c) ∈ ({0,1}^{3k})^3 with a_i+b_i+c_i = 1 for all i, i.e. ordered partitions of [3k] into supp a, supp b, supp c. Setting to zero every variable whose index does not have weight k leaves exactly T_k. So T_k is a restriction of W^{⊗3k} and R̃(T_k) ≤ 2^{3k}. ∎

**Lemma 8.3 (matrix-multiplication restrictions of T_k).** Split [3k] = I ⊔ J ⊔ L with |I| = |J| = |L| = k. Then T_k restricts to ⊕_{m=0}^{k} ⟨C(k,m), C(k,m), C(k,m)⟩.

*Proof.* For P ⊆ I, Q ⊆ J and R ⊆ L with |P| = |Q| = |R| = m, put:
- S(P,Q) = P ∪ (J\Q),
- T(Q,R) = Q ∪ (L\R),
- U(R,P) = R ∪ (I\P).

Each has size k. The maps are injective: S∩I = P and S∩J = J\Q, and similarly for the others. Keep only these variables, over all m. Take X_{S(P,Q)}, Y_{T(Q',R')} and Z_{U(R'',P'')}, with possibly different sizes. They form a support term of T_k iff the three sets partition [3k]:
- on I, P and I\P'' must partition I, so P'' = P;
- on J, J\Q and Q' must partition J, so Q' = Q;
- on L, R' = R''.

So the surviving support is exactly {(S(P,Q), T(Q,R), U(R,P))}, which is the support of ⊕_m⟨C(k,m),C(k,m),C(k,m)⟩ with index pairs (P,Q), (Q,R), (R,P). All coefficients are 1. ∎

**Corollary 8.4.** R̃(T_k) ≥ Σ_{m=0}^{k} C(k,m)^ω. With ω = 9/4 this is less than C(3k,k) for every k ≥ 1. So these restrictions combined with ω = 9/4 add nothing beyond conciseness.

*Proof.* Restriction is monotone for border rank and Kronecker powers of a direct sum of matrix multiplications are again such direct sums. Schönhage's asymptotic sum inequality (Bürgisser–Clausen–Shokrollahi, Ch. 15) then gives

  (Σ_m C(k,m)^ω)^s ≤ R̲(T_k^{⊗s})

for every s. Take s-th roots.

For the comparison, max_m C(k,m) ≤ 2^k gives Σ_m C(k,m)^{9/4} ≤ 2^{5k/4}·Σ_m C(k,m) = 2^{9k/4}. The entropy bound gives C(3k,k) ≥ (27/4)^k/(3k+1). The ratio r^k/(3k+1) with r = (27/4)/2^{9/4} ≈ 1.419 is increasing for k ≥ 3 and exceeds 1 at k = 10, so the inequality holds for k ≥ 10. For 1 ≤ k ≤ 9 it is checked directly (Enumeration-only data). ∎

**Conclusion of §8.** The 2026 value ω = 9/4 removes the conditional implication and yields only lower bounds on R̃(T_k). SeCoCo's negation via Pratt would need an *upper* bound R̃(T_k) ≤ (8−δ)^k in the window [C(3k,k), 8^k] ≈ [6.75^k, 8^k]. No established fact supplies one.

By the same asymptotic sum inequality, the value ω = 9/4 does confine matrix multiplications inside T_k^{⊗s}: any ⊕_i⟨q_i,q_i,q_i⟩ obtained from T_k^{⊗s} by restriction or degeneration has Σ_i q_i^{9/4} ≤ 8^{ks}. In particular a single ⟨q,q,q⟩ has q ≤ 2^{4ks/3}, strictly below the dimension bound q ≤ C(3k,k)^{s/2} ≈ 2.598^{ks}.

---

## 9. What is missing, and why (OPEN)

The problem remains open in the dense regime: m ≥ c_k n√(log n), with all but εn elements of degree > c_k√(log n). Two concrete obstructions explain why Theorem E does not reach it as a black box.

1. **Variable count.** Every encoding above has one Boolean variable per set (or per set-element incidence). The cost of Theorem E is governed by the number of variables, or wires in its tensor-network form (Appendix D, Theorem D.1: Cs edges, degree ≤ s^{9/10}). A network that "sees" each set S of the complete k-uniform family inside some vertex's port set needs total port count ≥ C(n,k)/C(s^{9/10},k)·s^{9/10}. For k ≥ 2 and s = O(n polylog n) this is n^{1+Ω(1)}.
2. **Counting versus deciding.** Inclusion–exclusion avoids set variables. The number of t-subfamilies covering U is Σ_{Y⊆U}(−1)^{n−|Y|}C(a(Y),t), where a(Y) = |{S∈F : S⊆Y}|. Theorem D.1 evaluates sums of this kind only modulo 2^{P_0} with P_0 = O(s). A positive cover count can be divisible by 2^{Θ(n log n)}, and the isolation lemma would need weights of size Θ(m·t), far beyond the O(s) precision and truncation degree allowed. An isolation procedure with O(n) total weight for set covers would close this gap.

**Precise open questions.**
- (Q1) Is there a sparsification lemma for k-Set Cover? That is: does some ε > 0 exist such that, for every k, one can map an instance in O*(2^{(1−ε)n}) time to a disjunction of instances on universes of size ≤ n with o(n√log n) sets each? By Theorem 3.1 this would refute SeCoCo.
- (Q2) Is R̃(T_k) ≤ (8−δ)^k for some δ > 0 and all large k?
- (Q3) Does Theorem D.1 of the 2026 paper extend to the ring Z/pZ for a prime p > 2, or to precision P_0 = O(n log n) at cost 2^{o(n)}? Either would let inclusion–exclusion plus isolation bypass the variable count.

---

## Enumeration-only data

C++ programs beside this report (g++ -O2 -std=c++17, each finishes in under one second). They are sanity checks, not proofs.
- `check.cpp`:
  - The split identity of Theorem 4.1 on 3000 random instances (n ≤ 8, m ≤ 10, k ≤ 3, random B), comparing min_Z f(A\Z)+h(Z) with brute-force optimum: 0 mismatches.
  - Lemma 8.3 for k = 1..4, counting support triples of T_k among the restricted variables: 2, 10, 56, 346, each equal to Σ_m C(k,m)^3 as predicted.
- `ineq.cpp`: Σ_m C(k,m)^{9/4} < C(3k,k) for k = 1..12. For example, k = 9 gives 155735 < 4686825.

## Relation to earlier work

The 2026 refutation of ETH (OpenAI) states consequences for k-SAT, colourings, matchings and Max-k-SAT. It does not mention Set Cover. Cygan et al. (arXiv 1112.2275) separated the SETH class (parameter = variables of bounded-width CNF) from the Set Cover class (parameter = universe). Items 3–7 show precisely how far the subexponential #k-SAT algorithm penetrates the Set Cover class:
- all instances with o(n√log n) sets;
- all instances with a constant fraction of degree-O(√log n) elements;
- the dual Hitting Set problem entirely.

They reduce SeCoCo to its uniformly dense core (Theorem 6.1). The tensor-rank connection is due to Björklund–Kaski (arXiv 2310.11926) and Pratt (arXiv 2311.02774). Proposition 8.1 and Lemma 8.3 / Corollary 8.4 record that the 2026 value ω = 9/4 falsifies their hypothesis and gives no upper-bound input. No earlier entry on Set Cover exists in the project's public repository.
