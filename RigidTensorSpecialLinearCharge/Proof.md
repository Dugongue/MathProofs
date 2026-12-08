# Special-linear isomorphism on the rigid generic core

Status: informal written proofs, for review. Open Question 1.9 of Chen–Grochow–Qiao–Tang–Zhang (arXiv 2306.03135) remains open.

## 0. Setting

F = F_q, G = GL_n(F)^3 acting on T(n×n×n, F) in the standard way, g·T = (g_1, g_2, g_3)∘T. The subgroup Z = {(aI, bI, cI) : abc = 1} acts trivially. Call T **strongly rigid** if Aut(T) = Z. Write δ(g) = (det g_1, det g_2, det g_3) and γ = gcd(n, q − 1).

Input from the companion barrier package TensorStructureQueriesSeeOnlyDeterminants (Lemma R): for n ≥ 8, a uniformly random n×n×n tensor over F_q is strongly rigid with probability at least 1 − 64 q^{−n²+6n+3}.

Input from TorusKernelTensorDeterminants (Proposition 11): for generic tensors, every slice-rank locus is empty, positive-dimensional, or finite of superpolynomial size. So the point-frame reductions of the earlier packages, and Theorem C of TwoCommutativeModeTensorDeterminants, never apply to this core.

This note determines what can and cannot be said about TI_SL on strongly rigid T. That is the distribution "random T", on which every positive result so far is silent.

## 1. The charge on a rigid orbit

**Proposition 1.** Let T be strongly rigid and T′ = g_0·T.
1. Iso(T, T′) = g_0 Z and D_T := δ(Aut T) = {(a^n, b^n, c^n) : abc = 1}. In particular D_T is the same for every strongly rigid T.
2. The charge χ_T(T′) := δ(g_0) D_T ∈ Q := (F^*)^3 / D_T is well defined. T′ ∈ SL_n(F)^3·T iff χ_T(T′) = 1. A prescribed triple d is attained by some transporter iff χ_T(T′) = [d].
3. |Q| = (q − 1)γ². The product map π(d) = d_1 d_2 d_3 is well defined on Q and surjective, and gives an exact sequence 1 → K → Q → F^* → 1 with K ≅ (F^*/F^{*n})² ≅ (Z/γ)².
4. Every strongly rigid G-orbit splits into exactly (q − 1)γ² SL_n(F)^3-orbits, all of the same size, and Q acts simply transitively on them.

*Proof.* 1 is immediate from Aut(T) = Z and the definition of δ. For 2: Iso(T, T′) = g_0 Z, so δ(Iso) = δ(g_0) D_T. Determinant-one transport exists iff 1 ∈ δ(g_0) D_T. For 3: Z ≅ (F^*)² via (a, b) ↦ (a, b, (ab)^{-1}). The map (a, b) ↦ (a^n, b^n, (ab)^{-n}) has kernel {a^n = b^n = 1}, of order γ², so |D_T| = (q − 1)²/γ². Every element of D_T has product (abc)^n = 1, so π factors through Q. Its kernel is {d_1 d_2 d_3 = 1}/D_T ≅ (F^*)²/(F^{*n})². For 4: SL^3 is normal in G, so the SL^3-orbits in G·T correspond to G/(SL^3·Z) ≅ (F^*)³/δ(Z) = Q. ∎

Following the Lang-descent decomposition (package DeterminantChargeLangDescent), π(χ) is the geometric part and K is the Kummer part. For rigid T the Kummer part is trivial exactly when gcd(n, q − 1) = 1.

## 2. Equivalences and self-reducibility on the rigid core

Fix q. Consider the following problems on pairs (T, T′) with T strongly rigid.

- (P1) TI_SL decision.
- (P2) Prescribed-determinant transport, for any given d ∈ (F^*)^3.
- (P3) Charge computation: output χ_T(T′), or "not GL-isomorphic".
- (P4) The distributional problem 𝒟: T uniform among strongly rigid tensors, c uniform in Q, s uniform in SL_n(F)^3, T″ = s·t_c·T for fixed representatives t_c = (diag(c_1, 1, …, 1), diag(c_2, 1, …), diag(c_3, 1, …)); output c.

**Theorem 2.**
(a) Given a TI decision oracle, (P1), (P2) and (P3) are equivalent under deterministic polynomial-time Turing reductions with at most |Q| = (q − 1)γ² queries.
(b) (Worst case on most orbits from average case.) Suppose an algorithm 𝒜 errs with probability ε on 𝒟. Then for all but a √ε fraction of strongly rigid G-orbits (all orbits weighted equally), the following holds: on every pair (T, T′) with T in such an orbit, the randomised algorithm "pick h ∈ G and s ∈ SL^3 uniformly, run 𝒜 on (h·T, s·h·T′), take the majority of k runs" computes χ_T(T′) with error e^{−Ω(k)}, provided |Q|√ε < 1/2.
(c) One call to a TI search oracle on (T, T′) solves (P3): output δ(g) D_T for the returned g.

*Proof.* (a) (P3) ⇒ (P1), (P2) by Proposition 1.2. (P1) ⇒ (P3): for each c ∈ Q ask TI_SL(t_c·T, T′). Exactly one answer is yes when T′ ∈ G·T, since t_c·T has charge c and the classes are disjoint. A TI query first separates the case T′ ∉ G·T. (P2) is (P1) after composing T′ with a fixed matrix triple of determinant d^{-1}.

(b) Write T_1 = h·T and T_1′ = s·h·T′ = (s · h g_0 h^{-1})·T_1. Then T_1 is uniform in the orbit O of T. The transporter s · h g_0 h^{-1} has the determinant triple of g_0, so χ_{T_1}(T_1′) = χ_T(T′) =: c_0. Given T_1, the element T_1′ is uniform in the SL^3-orbit of charge c_0 relative to T_1, since s is uniform and SL^3 acts transitively on that orbit. This is exactly 𝒟 conditioned on (orbit O, charge c_0). All strongly rigid orbits have the same size |G|/|Z|, so 𝒟 is uniform over orbits and charges. If ε_O is the error of 𝒜 on O, then E_O[ε_O] ≤ ε and Markov gives ε_O ≤ √ε for all but a √ε fraction of orbits. On such O the error conditioned on any one charge is at most |Q|√ε < 1/2. The runs are independent, so majority amplifies.

(c) Immediate from Proposition 1. Membership in D_T is a check in a group of constant size. ∎

**Remark.** (b) is the random self-reduction "mix g_0 with random SL elements and random base changes". It turns the worst case on a rigid orbit into the average case on that orbit. It cannot turn decision TI into charge computation. See Section 4.

## 3. What invariants see on the rigid core

**Proposition 3.** Let f be a polynomial on T(n×n×n) that is a semi-invariant of the algebraic group GL_n^3 with character χ_f = det_1^{e_1} det_2^{e_2} det_3^{e_3}. Suppose f(T) ≠ 0 for some T.
1. e_1 = e_2 = e_3 =: e. Hence f(T′) = π(δ(g_0))^e f(T) for T′ = g_0·T: f sees only π(χ)^e.
2. In particular no polynomial semi-invariant separates two SL^3(F)-orbits with the same geometric part. On strongly rigid orbits that is the Kummer part K ≅ (Z/γ)².
3. If gcd(n, q − 1) = 1 and a semi-invariant f with gcd(e, q − 1) = 1 is computable in polynomial time and nonvanishing on a strongly rigid T, then TI_SL(T, ·) is decided by one TI query plus two evaluations of f.

*Proof.* 1. For (a, b, c) ∈ Z(F̄), (a, b, c)·T = abc·T = T, so f(T) = χ_f(a, b, c) f(T) and χ_f is trivial on Z(F̄). Restricting to c = (ab)^{-1} gives a^{n(e_1 − e_3)} b^{n(e_2 − e_3)} = 1 for all a, b ∈ F̄^*, so e_1 = e_2 = e_3. The transformation rule follows. 2. follows from 1 and Proposition 1.3. 3. By Proposition 1.3, Q ≅ F^* via π when γ = 1. Then χ_T(T′) is the unique x ∈ F^* with x^e = f(T′)/f(T). ∎

**Caveats (exact status).** (i) Degree: f(λ·T) = λ^{ne} f(T), so deg f = ne ≥ n. Over a fixed F_q with n ≥ q, a nonzero semi-invariant can vanish on every F_q-point, so nonvanishing on random F_q-tensors is not automatic. (ii) Computability: generating sets of SL_n^3-invariants of three-tensors need exponential degree in every characteristic (Derksen–Makam). No polynomial-time evaluable nonzero SL_n^3-invariant of n×n×n tensors is known to us. A single low-degree invariant can exist (Cayley's first hyperdeterminant has degree n for even n), but we know of no efficient evaluation. (iii) Even with such an f, the Kummer part K of order γ² stays invisible when γ > 1, by item 2.

## 4. Random self-reductions and TI search on rigid random tensors

**Proposition 4 (averaging does not help oracle reductions in the structure-query model).** The determinant-simulation theorem of TensorStructureQueriesSeeOnlyDeterminants (Theorem A, Corollaries B and C) holds for every strongly rigid T. By Lemma R it therefore holds for a uniformly random T with probability 1 − 64 q^{−n²+6n+3}. The random self-reduction of Theorem 2(b) only forms copies h·T and s·h·T′, so it lies in that model. Consequently, for random T:
1. Every TI-oracle reduction for TI_SL in that model that uses no determinant-reading gadget needs at least q^{n−1}/(12γ) queries, also on average over T.
2. Search-to-decision for TI on random rigid instances needs at least q^{n−1}/(5γ) queries in that model, even with a TI_SL oracle.

*Proof.* The cited bounds are stated per strongly rigid T, and composing with the random maps h, s stays inside the model (queries built from copies h·T, h·T′). ∎

**Literature status of average-case TI search.** Proposition 1 and Theorem 2(c) reduce the generic core to TI search on random rigid instances. What is known, from the sources:
- Cubic forms: an average-case algorithm decides isomorphism in time q^{O(n)} for most forms (Grochow–Qiao–Tang, STACS 2021 / Groups Complex. Cryptol. 2022). Trilinear-form equivalence (symmetric and alternating) is TI-complete (same paper).
- Three-tensor isomorphism in the matrix-code form (k = m = n): birthday-type algorithms with about q^{n/2} operations on random instances, under heuristic assumptions (Narayanan–Qiao–Tang, Eurocrypt 2024; Couvreur–Levrat, Crypto 2025, hull-based). For alternating trilinear forms, algebraic and graph-based attacks (Ran–Samardjiska–Trimoska 2024; Ran–Samardjiska 2024) lower the concrete security levels. None is polynomial.
- Average-case hardness of three-tensor and alternating-trilinear-form isomorphism search is the security assumption of the MEDS and ALTEQ signature schemes, and the pseudorandomness assumption of Ji–Qiao–Song–Yun (TCC 2019).

**Corollary 5.**
1. On random rigid T, TI_SL is solved directly, with no oracle, in heuristic time about q^{n/2}: run a matrix-code-equivalence search, then apply Proposition 1. This is far below the in-model oracle bound q^{n−1}/(12γ) of Proposition 4. Coordinate-reading algorithms are thus genuinely stronger than structure queries on the generic core, but this route is not a reduction to TI and is not polynomial.
2. A polynomial-time average-case TI search algorithm would close the generic core: TI_SL on random rigid T would be in polynomial time, with no oracle. No such algorithm is known, and its non-existence is a standard cryptographic assumption. The average-case search route therefore does not close Open Question 1.9 on the generic core with current knowledge.
3. A polynomial-time solution of (P3) on random rigid instances is a polynomial-time computable homomorphic image, of order (q − 1)γ², of the hidden transporter in TI-based group-action schemes. By Proposition 3 its geometric part is what one efficiently computable semi-invariant would reveal. Its Kummer part is invisible to all polynomial semi-invariants. We do not claim that this leakage breaks any scheme.

## 5. The generic core, stated exactly

Combining Sections 1–4: on strongly rigid tensors, which are almost all tensors for n ≥ 8, OQ 1.9 is equivalent (Theorem 2(a)) to computing the Q-valued charge χ_T(T′) with a TI oracle, where |Q| = (q − 1)γ². Within the structure-query model this costs q^{n−1}/poly queries unless a determinant-reading gadget exists (Proposition 4). Outside it, a polynomial-time semi-invariant would give the geometric part (Proposition 3), and only TI-search-type information is known to give the Kummer part. Averaging over T, random self-reduction and the known average-case algorithms do not close the core.

## Weakest step

Corollary 5.1 relies on reported heuristic running times for matrix-code equivalence on random instances. These were not re-derived. The claim needs only that the cited algorithms return an isomorphism on random rigid instances, which is how they are stated. Proposition 4 inherits the weakest step of the barrier package (its Lemma 2, type II). Propositions 1 and 3 and Theorem 2 are elementary.

## References

- X. Chen, J. A. Grochow, Y. Qiao, G. Tang, C. Zhang, arXiv 2306.03135 (Open Question 1.9).
- J. A. Grochow, Y. Qiao, G. Tang, Average-case algorithms for testing isomorphism of polynomials, algebras, and multilinear forms, STACS 2021; Groups Complex. Cryptol. 14 (2022); arXiv 2012.01085.
- A. Narayanan, Y. Qiao, G. Tang, Algorithms for matrix code and alternating trilinear form equivalences via new isomorphism invariants, Eurocrypt 2024; IACR ePrint 2024/368.
- A. Couvreur, C. Levrat, matrix code equivalence via the hull, Crypto 2025; arXiv 2504.01230.
- L. Ran, S. Samardjiska, M. Trimoska, IACR ePrint 2024/364; L. Ran, S. Samardjiska, IACR ePrint 2024/1396.
- Z. Ji, Y. Qiao, F. Song, A. Yun, General linear group action on tensors: a candidate for post-quantum cryptography, TCC 2019.
- H. Derksen, V. Makam, An exponential lower bound for the degrees of invariants of cubic forms and tensor actions, Adv. Math. 2020 (arXiv 1902.10773); Polystability in positive characteristic and degree lower bounds for invariant rings (arXiv 2107.06838).
- Packages of this repository: TensorStructureQueriesSeeOnlyDeterminants (Lemma R, Theorem A), TorusKernelTensorDeterminants (Proposition 11), DeterminantChargeLangDescent, TwoCommutativeModeTensorDeterminants.
