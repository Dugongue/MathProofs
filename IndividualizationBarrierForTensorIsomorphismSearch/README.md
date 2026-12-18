# The individualization barrier for tensor isomorphism: sharp q^(n-1) query complexity of search-to-decision, and NP-completeness of subspace-constrained isomorphism

> **Correction (2026-12-18).** The upper bound in Theorem A(b) finishes by solving for the isomorphism from B directly, which reads the hidden tensor and is not available in the model where the lower bound is proved, so "Θ(q^(n1−1))" is not a theorem in a single model. The lower bound only needs M normal, so it holds with SL of the *largest* side. Corrected: in the marked-query model, finding an isomorphism of a rigid 3-tensor takes Θ̃(q^(n3−1)) queries, and Θ̃(q^(max(n,m)−1)) for almost all alternating spaces and class-2 exponent-p groups. Proof and the answer to open question 2 (alternating rigidity holds exactly for 3 ≤ m ≤ N − 3): see [RandomAlternatingSpacesAreRigidFromDimensionThree](../RandomAlternatingSpacesAreRigidFromDimensionThree/), Theorem C. Theorem B (subspace-constrained isomorphism is NP-complete) is unaffected.

## Headline

**Theorem A.** In the model used by every known search-to-decision and counting-to-decision reduction for Tensor Isomorphism (TI), the algorithm sees the first tensor and reaches the second only through queries of the form "is there an isomorphism carrying marking x to marking y?". Over F_q, in format n1 x n2 x n3 with n1 <= n2 <= n3, finding an isomorphism takes Θ(q^(n1-1)) queries. The lower bound (q^(n1)-1)/(q-1) times the success probability, up to an exponentially small error, holds for almost every first tensor and a uniformly random target. The upper bound is (n1+1)(q^(n1)-1)/(q-1).

**Theorem B.** The natural escape route is binary search on subspaces: ask whether some isomorphism sends a vector into a given subspace. That problem is NP-complete over every finite field, even when both tensors are the unit tensor. So it is not polynomial-time Turing reducible to TI unless the polynomial hierarchy collapses to its second level.

Together the two results explain why the Grochow–Qiao reductions cost q^(O(n)) (arXiv 2306.16317, Theorem 1.5 and Section 7.3; the journal version is "On p-group isomorphism: search-to-decision, counting-to-decision, and nilpotency class reductions via tensors", Theorems A and B). They also explain the authors' remark there that a poly(n, log q) reduction seems out of reach with current techniques. The exponent is optimal for every reduction built from gadgets and individualization. The obstruction is the minimal index (q^n-1)/(q-1) of a proper subgroup of SL_n(F_q), where for graph isomorphism the corresponding bound is the index n of a point stabilizer in A_n.

Status: informal write-up for review, not independently audited. The main bound is sharp but holds in a restricted (oracle-access) query model; it does not settle whether a polynomial-time search-to-decision reduction exists by other means.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | General oracle lower bound: for any finite group action, success probability is at most T·[Aut(A):Z]/μ(M) + \|Aut(A)\|/\|ZM\| | PROVED |
| 2 | μ(SL_{n1}×SL_{n2}×SL_{n3}(F_q)) = (q^{n1}-1)/(q-1) for 5 <= n1 <= n2 <= n3 (and outside six small exceptions in general) | PROVED (cites the minimal-degree theorem for PSL_n(q)) |
| 3 | Rigidity: if n1n2 >= 2(n1+n2+n3)+16, a uniformly random A has Aut(A) = Z with probability >= 1 - 9q^(-13) | PROVED |
| A | Sharp threshold: query complexity of TI search in the marked model is between (p - ε)(q^{n1}-1)/(q-1) and (n1+1)(q^{n1}-1)/(q-1) | PROVED |
| B | Subspace-constrained isomorphism is NP-complete over every F_q (even for A = B = unit tensor, and for coordinate subspaces). It lies in P^TI when q is fixed and dim W = O(log n). It is not in P^TI unless PH = Σ2 | PROVED |
| C | The same bounds for alternating matrix space isometry (p-groups of class 2 and exponent p, matrix model), per instance in terms of [PsAut(A):Z] | PROVED per instance; sharpness PARTIAL (missing: existence of alternating spaces with [PsAut:Z] = q^(o(n))) |

Throughout, F = F_q, V_i = F^{n_i}, Ω = V1⊗V2⊗V3, G = GL(V1)×GL(V2)×GL(V3) acting by g·A = (g1⊗g2⊗g3)A, Aut(A) = Stab_G(A), Iso(A,B) = {g : gA = B}. Let Z = {(aI, bI, cI) : abc = 1}. It is central and acts trivially, so Z ⊆ Aut(A) for every A. Let M = SL(V1)×SL(V2)×SL(V3). For a finite group K, μ(K) is the least index of a proper subgroup (μ(1) = ∞).

### The marked-oracle model

A *marking* is a triple (X, x, y) with X a finite G-set and x, y ∈ X. The marked oracle for the pair (A, B) answers

  O_{A,B}(X, x, y) = 1 iff there is g ∈ Iso(A,B) with g·x = y.

A *marked search algorithm* receives A, n_i and q explicitly, with unbounded computation and randomness. It makes T adaptive queries to O_{A,B} and outputs h ∈ G. It succeeds if hA = B. Nothing about B is available except the oracle answers.

This model contains every known reduction of search or counting to decision for TI-complete problems:

- individualizing vectors, lines, flags and frames (Grochow–Qiao, arXiv 1907.00309, Theorem C and Section 3.4);
- restriction to Levi, parabolic, monomial and diagonal subgroups (arXiv 2306.16317, Theorem 1.14, Lemma 4.7 and Theorem 1.15);
- the step-by-step monomial individualization of 2306.16317, Lemma 7.7. There the B-side marking is the set of standard lines and the A-side marking is its image under the trial matrix R.

A gadget reduction converts a marked query into one plain TI query, so query counts in this model are exactly the oracle-call counts of gadget reductions. The analogue for graphs (S_n acting, markings in S_n-sets) contains individualization–refinement and Mathon's counting reduction.

---

### 1. General lower bound (PROVED)

**Theorem 1.** Let a finite group G act on a finite set Ω. Let Z be a central subgroup acting trivially and M a normal subgroup of G. Fix A ∈ Ω. Let g0 be uniform in G and B = g0·A. Any marked search algorithm making T queries succeeds with probability at most

  T·[Aut(A):Z]/μ(M) + |Aut(A)|/|ZM|.

*Proof.* Put H = ZM, a normal subgroup. Fix the algorithm's random coins (averaging over them at the end). Condition on the coset g0H = dH. Then g0 = ds with s uniform in H.

*The answer to a query.* Since Iso(A, g0A) = g0·Aut(A), the answer to (X, x, y) is [y ∈ g0 Aut(A) x] = [s^{-1}y' ∈ Aut(A)x], where y' = d^{-1}y. Because Z ⊆ Aut(A) is central, Aut(A)x is a union of Z-orbits. Write X̄ = X/Z. The group G acts on X̄, and Z acts trivially on it.

Case (i): M fixes the class ȳ' in X̄, that is, My' ⊆ Zy'. Then for s = zm in H, s^{-1}y' = m^{-1}z^{-1}y' lies in Zy'. Hence the answer equals [y' ∈ Aut(A)x], which does not depend on s.

Case (ii): Stab_M(ȳ') is a proper subgroup of M. The H-orbit of ȳ' equals its M-orbit and has size [M : Stab_M(ȳ')] >= μ(M). For uniform s ∈ H, the class of s^{-1}y' is uniform on that orbit. The answer is 1 iff that class lies in the image of Aut(A)x in X̄. That image is the orbit of x̄ under Aut(A)/Z and has at most [Aut(A):Z] elements. So the answer is 1 with probability at most [Aut(A):Z]/μ(M).

*Adaptivity.* With d fixed, define the default run: answer every case-(i) query by its s-independent value and every case-(ii) query by 0. The default run is a fixed sequence of at most T queries ending in a fixed output h_d.

By induction on the query index, the real run equals the default run for every s for which all case-(ii) queries of the default run have true answer 0. By the union bound, the probability of the complementary event is at most T[Aut(A):Z]/μ(M). On the event itself the output is h_d. It is correct iff dsA = h_dA, that is, s ∈ d^{-1}h_d Aut(A). That set has at most |Aut(A)| elements, so this happens with probability at most |Aut(A)|/|H|. Averaging over d and the coins proves the bound. ∎

**Remark (graphs).** For S_n acting on graphs, take Z = 1 and M = A_n. Then μ(A_n) = n for n >= 5, and Theorem 1 gives only a linear lower bound. Individualization meets it with O(n^2) queries. The gap between graphs and tensors is exactly the gap between μ(A_n) = n and μ(SL_n(q)) ≈ q^(n-1).

### 2. Minimal index for products of special linear groups (PROVED)

**Lemma 2.** (a) For finite groups K1, K2, μ(K1×K2) = min(μ(K1), μ(K2)).

(b) For n >= 2 and (n,q) ∉ E = {(2,2),(2,3),(2,5),(2,7),(2,9),(2,11),(4,2)}, μ(SL_n(q)) = (q^n-1)/(q-1).

(c) Consequently, if n1 <= n2 <= n3 and no (n_i, q) lies in E, then μ(M) = (q^{n1}-1)/(q-1). This holds in particular whenever n1 >= 5.

*Proof.* (a) The inequality <= holds because K1' × K2 is a subgroup of index μ(K1), and symmetrically. For >=, let L be a proper subgroup of K = K1×K2, and identify K1 with K1×1, which is normal in K.

- If K1 is not contained in L, then K1L is a subgroup. Then [K:L] >= [K1L : L] = [K1 : K1∩L] >= μ(K1).
- If K1 ⊆ L, then L = K1 × L2 with L2 the projection of L to K2, and L2 is proper. Then [K:L] = [K2:L2] >= μ(K2).

(b) The stabilizer of a line has index (q^n-1)/(q-1), so μ(SL_n(q)) is at most that. For (n,q) ∉ {(2,2),(2,3)}, the group SL_n(q) is perfect. Let L be a proper subgroup and C the center. If LC = SL_n(q), then SL_n(q) = [LC, LC] = [L, L] ⊆ L, which is a contradiction. So LC/C is proper in PSL_n(q), and [SL_n(q) : L] >= [PSL_n(q) : LC/C] >= μ(PSL_n(q)).

The least degree of a nontrivial transitive permutation representation of PSL_n(q) is (q^n-1)/(q-1) except for (n,q) ∈ {(2,5),(2,7),(2,9),(2,11),(4,2)}. This is Galois for n = 2 and Cooperstein (Israel J. Math. 30, 1978) in general; see Kleidman–Liebeck, *The Subgroup Structure of the Finite Classical Groups*, Table 5.2.A.

(c) Combine (a) and (b), using that (q^n-1)/(q-1) increases with n. ∎

### 3. Rigidity of random tensors (PROVED)

For h ∈ GL_n(F), let s(h) be the least number of generators of F^n as an F[x]-module, with x acting as h. Then s(h) = n iff h is scalar.

**Lemma 3a (fixed-space bound).** For g = (g1, g2, g3) ∈ G and each i,

  dim Fix(g) <= s(g_i)·Π_{j≠i} n_j.

*Proof (i = 1; the others are symmetric).* View A as the map Â: V1* → V2⊗V3. Then (gA)^ = (g2⊗g3) Â g1^T. So gA = A iff Â is an F[x]-module map from (V1*, g1^{-T}) to (V2⊗V3, g2⊗g3). A module map is determined by the images of a generating set. The module (V1*, g1^{-T}) needs as many generators as (V1, g1): duality preserves the invariant factors, and F[g1] = F[g1^{-1}].

Hence dim Fix(g) <= s(g1)·n2n3. ∎

**Lemma 3b (counting near-scalar matrices).** #{h ∈ GL_n(F_q) : n - s(h) <= r} <= 2q^{1+2nr}.

*Proof.* Write F^n ≅ ⊕_{j=1}^{s} F[x]/(d_j) with d_1 | … | d_s and s = s(h). Let P be an irreducible factor of d_1, of degree e. Each summand contributes at least e to dim ker P(h), so dim ker P(h) >= se.

- If e = 1, then P = x - λ with λ ∈ F_q, and rank(h - λ) <= n - s <= r. Matrices of rank at most r factor as XY with X of size n×r and Y of size r×n, so there are at most q^{2nr} of them. With q choices of λ this gives at most q^{1+2nr}.
- If e >= 2, then s <= n/2, so r >= n/2 and q^{n^2} <= q^{2nr}.

Adding the two cases gives the bound. ∎

**Lemma 3.** Let n1 <= n2 <= n3, N = n1n2n3 and D = n1n2 - 2(n1+n2+n3) >= 16. For uniform A ∈ Ω,

  Pr[Aut(A) ≠ Z] <= 9q^{-13},  and  E[Aut(A):Z] <= 1 + 9q^{-13}.

For cubes this holds as soon as n >= 8.

*Proof.* Pr[Aut(A) ≠ Z] <= Σ_{g∉Z} Pr[gA = A] = Σ_{g∉Z} q^{-codim Fix(g)}.

- *Scalar triples outside Z* (at most (q-1)^3 of them) multiply A by abc ≠ 1. So Fix(g) = 0, and the total contribution is at most q^{3-N}.
- *Otherwise* r := max_i (n_i - s(g_i)) >= 1. By Lemma 3a applied to the index attaining r, codim Fix(g) >= r·n1n2. By Lemma 3b, at most Π_i 2q^{1+2n_i r} = 8q^{3+2r(n1+n2+n3)} triples have all n_i - s(g_i) <= r. So the profile r contributes at most 8q^{3-rD} <= 8q^{3-16r}, and the sum over r >= 1 is below 8.01q^{-13}.

The total is at most 9q^{-13}. For the expectation, E|Aut(A)| = |Z| + Σ_{g∉Z} Pr[gA = A]; divide by |Z|. ∎

### Theorem A: the sharp threshold for TI (PROVED)

**Theorem A.** Let n1 <= n2 <= n3 with n1 >= 5, and put μ = (q^{n1}-1)/(q-1).

(a) *Lower bound.* For every A, every marked search algorithm that makes T queries and succeeds with probability p (over its coins and a uniform g0, with B = g0A) satisfies

  T >= (p - |Aut(A)|/|ZM|)·μ/[Aut(A):Z].

If n1n2 >= 2(n1+n2+n3)+16, then by Lemma 3 a fraction at least 1 - 9q^{-13} of all A have Aut(A) = Z. For those A, T >= (p - 1/[ZM:Z])·(q^{n1}-1)/(q-1), where 1/[ZM:Z] <= 1/|PSL_{n1}(q)|. Averaging over A instead gives T >= (p - 9q^{-13} - o(1))·μ.

(b) *Upper bound.* There is a deterministic marked search algorithm that uses at most (n1+1)(q^{n1}-1)/(q-1) queries and poly(n1, n2, n3, log q) time per query. It always succeeds when A ≅ B.

So for success probability 1/2 the query complexity lies between about (1/2)q^{n1-1} and (n1+1)·2q^{n1-1}.

*Proof.* (a) Apply Theorem 1 with Lemma 2(c).

(b) Let u_i = e_i for i <= n1 and u_{n1+1} = e_1 + … + e_{n1}. Keep the following invariant: there is some g ∈ Iso(A,B) with g1⟨u_j⟩ = ℓ_j for all j < i. At stage i, query the G-set of i-tuples of lines of V1 with the markings x = (⟨u_1⟩, …, ⟨u_i⟩) and y = (ℓ_1, …, ℓ_{i-1}, ℓ), letting ℓ run over the (q^{n1}-1)/(q-1) lines. By the invariant some ℓ answers 1; keep it as ℓ_i.

After stage n1+1 there is g* ∈ Iso(A,B) carrying the projective frame (⟨u_j⟩) to (ℓ_j). Pick v_j ∈ ℓ_j and solve v_{n1+1} = Σ c_j v_j. The solution is unique, with all c_j ≠ 0, because the ℓ_j form a frame. Define g1 by g1e_j = c_j v_j. Any two maps sending a projective frame to the same frame differ by a scalar, so g*_1 = c·g1. Then (g1, c g*_2, g*_3) is again an isomorphism, because scalars pass between tensor factors.

It remains to find (g2, g3) with g2 A'_k g3^T = B_k for all k. Here the A'_k are the mode-1 slices of (g1, I, I)A. This is simultaneous equivalence of matrix tuples, an isomorphism problem for modules over the Kronecker path algebra. It is solvable in deterministic polynomial time over finite fields (Chistov–Ivanyos–Karpinski, ISSAC 1997; Brooksbank–Luks, J. Algebra 2008).

The query count is at most (n1+1)(q^{n1}-1)/(q-1). ∎

**Remarks.**

- Marked line queries become single plain TI queries of linear size through the restriction gadgets of Grochow–Qiao (2306.16317, Lemma 4.7 and Theorem 1.14). Their own Lemma 7.7 uses the unit-tensor gadget and pays an extra 2^n·q^(O(n)) for the resulting monomial ambiguity (their Proposition 7.8). Part (a) shows that the q^(n1) factor per step in their Lemma 7.7 cannot be removed by any gadget design.
- In the Cayley-table model of p-groups, q^(n) is polynomial in the group order. This matches the polynomial-time Cayley-table reductions of Grochow–Qiao (2306.16317, Theorem 1.5) and the repository note GrochowResearchSynthesis (CLASS-TWO-BLACK-BOX, all class-two groups). The barrier is specific to succinct inputs.
- The lower bound holds even for uniformly random A. This contrasts with the repository note ExactAverageTensorSearch: direct computation finds isomorphisms of uniform tensors in average time q^(n/2+O(√n)), while any reduction that only talks to a decision oracle through gadgets needs about q^(n-1) calls.

### Theorem B: subspace-constrained isomorphism is NP-complete (PROVED)

**SCI_q.** Given A, B ∈ Ω, u ∈ V1 and a spanning set of a subspace W ≤ V1, decide whether some g ∈ Iso(A,B) has g1u ∈ W.

**Theorem B.**

(i) SCI_q is NP-complete for every q, and also with q part of the input. It stays NP-complete with A = B the unit tensor D_N = Σ_i e_i⊗e_i⊗e_i, and with W restricted to coordinate subspaces span(e_{j+1}, …, e_n), which are the queries of a coordinate-wise binary search.

(ii) For fixed q and dim W <= c·log(n1n2n3), SCI_q ∈ P^{TI_{F_q}}.

(iii) If SCI_q ∈ P^{TI_{F_q}} in general, then NP ⊆ coAM, so PH = Σ2^p.

*Proof.*

*Membership in NP.* Guess g, which has polynomial size, and check it.

*The unit tensor.* Aut(D_N) = {(Pd1, Pd2, Pd3) : P a permutation matrix, d_i diagonal, d1d2d3 = I}. This is Bürgisser–Ikenmeyer (Prop. 4.1), restated as Proposition 4.8 of 2306.16317. A field-independent check: the mode-1 slice space of D_N is the space 𝔇 of diagonal matrices. Any automorphism satisfies g2 𝔇 g3^T = 𝔇. The rank-one elements of 𝔇 are the multiples of the E_ii, so g2 E_ii g3^T = c_i E_{π(i)π(i)}. This forces g2 = Pd2 and g3 = Pd3 with the same permutation, and comparing coefficients gives g1 = Pd1 with d1d2d3 = I.

Choosing d2 = d1^{-1} and d3 = I shows that the mode-1 projection is the whole monomial group. Hence the orbit of u_k = e_1 + … + e_k is exactly the set of vectors of Hamming weight k, and SCI(D_N, D_N, u_k, W) is "does the code W contain a word of weight exactly k?".

*Exact weight is NP-hard over every field.* Reduce from Exact Cover by 3-Sets: a universe U with |U| = 3t and 3-sets S_1, …, S_r. Put s = r+1. Let C ⊆ F^{r+s} consist of the vectors (x, y) with

- Σ_{j : e ∈ S_j} x_j = y_1 for every e ∈ U, and
- y_1 = … = y_s.

Take k = t+s.

- (⇒) An exact cover gives the word (indicator of the cover, all-ones), which has weight t+s.
- (⇐) Let w ∈ C have weight t+s. If y_1 = 0, then wt(w) = wt(x) <= r < t+s, which is impossible. So y = (c, …, c) with c ≠ 0, and wt(x) = t. Every e ∈ U then satisfies Σ_{j∋e} x_j = c ≠ 0, so e lies in some chosen set. Since t sets of size 3 cover all 3t elements, they are disjoint: the instance has an exact cover.

This proves the first two claims of (i).

*Coordinate subspaces.* g1u ∈ W for some g ∈ Iso(A,B) iff g'1u ∈ h^{-1}W for some g' ∈ Iso(A, (h^{-1}, I, I)B). Choose h with h^{-1}W a coordinate subspace.

(ii) Here W has (q^d-1)/(q-1) = n^{O(1)} lines. For u ≠ 0 we have g1u ∈ W iff g1⟨u⟩ is one of these lines, and each line test is a marked line query, hence one TI query by the gadget above. The case u = 0 is decided by one TI call.

(iii) Over F_q, TI ∈ NP ∩ coAM (Grochow–Qiao, 1907.00309, Remark 3.4). AM ∩ coAM is low for AM (Schöning, JCSS 1989), so P^{AM∩coAM} ⊆ AM ∩ coAM. Then NP ⊆ P^{TI} ⊆ coAM, which gives PH = Σ2^p (Boppana–Håstad–Zachos, IPL 1987). ∎

Theorem B is a dichotomy. Constraining the image of a vector to a line (or to a subspace of logarithmic dimension for fixed q) is a TI question. Constraining it to a subspace of polynomial dimension is NP-complete. Binary search over a subspace chain, which would give poly(n log q) search, therefore needs exactly the NP-hard queries.

### C. Alternating matrix spaces and p-groups (PROVED per instance; sharpness PARTIAL)

Take G = GL(V)×GL(W) acting on Λ²V⊗W by (R, T), with dim V = n and dim W = m, and let Z = {(aI, bI) : a²b = 1} and M = SL(V)×SL(W). Theorem 1 then gives, for every alternating space A,

  T >= (p - |PsAut(A)|/|ZM|)·μ(M)/[PsAut(A):Z],  with μ(M) = (q^{min(n,m)}-1)/(q-1) under Lemma 2.

The analogue of Theorem A(b) uses (n+1)(q^n-1)/(q-1) line queries in V. The scalar ambiguity in R is absorbed into T, and T is then found by linear algebra. Through the Baer correspondence this applies to p-groups of class 2 and exponent p in the matrix-group model, at the level of their commutator tensors.

*Missing step:* a rigidity statement like Lemma 3 for alternating spaces, that is, alternating spaces with [PsAut:Z] = q^(o(n)). Lemma 3a gives codim >= (m - s(T))·C(n,2) when T is not scalar. When T is scalar it gives no useful bound on the eigenspaces of Λ²R for near-scalar R.

## What is new relative to the sources

- Theorem 1: no lower bound in any model for search-to-decision or counting-to-decision for TI, AMSI or p-groups appears in Grochow–Qiao Parts I and IV, the Arvind–Torán survey, or our earlier notes. It is new, as is the minimal-index characterization of the barrier.
- Lemma 2: a standard reduction to the minimal-degree theorem. The product lemma and its use here are ours.
- Lemma 3: an explicit rigidity bound for random 3-tensors over every F_q via the module-generator count. We have not found it stated with these constants.
- Theorem A: new. It shows that the q^(n) factor of Grochow–Qiao Lemma 7.7 is optimal for gadget reductions and gives a matching (n+1)(q^n-1)/(q-1) frame algorithm.
- Theorem B: new. It differs from our earlier NP-completeness of lex-leaders for 3-TI: here the object is the subspace-constrained transporter. The exact-weight reduction is a self-contained, field-independent version of Berlekamp–McEliece–van Tilborg.
- C: new per-instance bound; sharpness open.

## Enumeration-only data

- `fixcheck.cpp` (C++, g++ -O2 -std=c++17, under 2 s) tests Lemma 3a, dim Fix(g) <= min_i s(g_i)·Π_{j≠i} n_j. It covered 24,300 random triples (biased toward near-scalar matrices) over F_2, F_3 and F_5 in all formats with sides in {1,2,3}. There were 0 violations, and equality held in 11,517 cases.
- `x3ccheck.cpp` brute-forces the exact-weight reduction of Theorem B on 800 random instances (|U| = 6, r ∈ {3,4}) over F_2 and F_3. It found 152 YES instances and 0 mismatches.

## Open questions

1. **Beyond marked queries.** Can poly(n1n2n3·log q) search-to-decision for TI over F_q use non-gadget queries, for example the perturbation queries [A + E' ≅ B + E] with E, E' of rank one, which are not marked-isomorphism tests? Theorem A says such queries are necessary. Is there an A for which the perturbation-isomorphism relation on rank-one tensors splits an SL-orbit into pieces of comparable size?
2. **Alternating rigidity.** For m >= 3 and n large, does a uniformly random alternating space in Λ²F_q^n⊗F_q^m have PsAut = Z with probability 1 - o(1)? A yes answer would make part C sharp, giving Θ(p^(n-1)) for p-groups of class 2 and exponent p in the matrix model.
3. **Counting in a hidden-instance model.** Let A be accessible only through O_{A,A}. Is the query complexity of |Aut(A)| also Θ(q^(n1-1))? Mathon-style chains need orbit sizes in modes 2 and 3 after mode 1 is fixed. The best upper bound we see is (n3+1)(q^{n3}-1)/(q-1).
4. **Sharp constant.** Is the true marked query complexity for rigid A equal to (1+o(1))·(q^{n1}-1)/(q-1), that is, can the factor n1+1 in Theorem A(b) be removed?
5. **Logarithmic subspaces with q in binary.** Is SCI_q NP-hard when dim W = 2 and q is part of the input?
