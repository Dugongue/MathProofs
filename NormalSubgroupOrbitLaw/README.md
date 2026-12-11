# The normal-subgroup orbit law: when does a finer orbit problem reduce to the coarser one?

Status: informal, not independently audited. **Open Question 1.9 of Chen–Grochow–Qiao–Tang–Zhang (arXiv 2306.03135: does special-linear tensor isomorphism TI_SL reduce to TI?) remains open.** This package does not settle it; it places it in a general law.

## The problem

A group G acts on a set X and N ⊴ G has abelian quotient A = G/N. When does the finer problem N-ORB ("is y = nx for some n ∈ N?") reduce in polynomial time to the coarser problem G-ORB? Instances across our families:

- GI vs even-GI (S_n ⊵ A_n);
- permutation / monomial code equivalence vs their special versions (sign, determinant);
- TI vs TI_SL (GL_n³ ⊵ SL_n³), alternating forms and class-2 exponent-p groups (GL(V)×GL(W) ⊵ SL×SL), B-systems (≡ 3-TI);
- matrix-tuple equivalence vs its SL version;
- tensors over number fields, where the charge is a norm condition.

## Results

Notation: c(x, y) = π(g₀)π(Stab x) ∈ A/π(Stab x) is the charge of a G-equivalent pair; N-ORB ⟺ c = 1 (Lemma 1).

| # | Statement | Status |
|---|---|---|
| Lemma 1 | Charge: N-ORB(x, gx) ⟺ π(g) ∈ π(Stab x); the charge group depends only on the G-orbit | proved |
| Thm 2 (mark branch) | If G acts faithfully on a set Ω with free exact pins, π is computable from the action on Ω, and subgroup membership in A is in P, then N-ORB ≤_T G-ORB with O(\|Ω\|⁴) queries (search + stabiliser chain) | proved (classical method, new packaging) |
| Cor 2.1 | even-isomorphism ≤ GI, and the same for relational structures of bounded arity | proved (folklore) |
| Cor 2.2 | even permutation code equivalence ≤ PCE over every F_q (pins by column multiplicity) | proved |
| Lemma 2.3 | diagonal automorphisms of a code = invertible vectors constant on the connected components of its column matroid; diagonal equivalence is linear algebra | proved |
| Cor 2.4 | special (det-1) monomial code equivalence ≤ LCE, no factoring of q − 1 | proved |
| Cor 2.5 | TI_SL ≤_T TI with q^{O(n)} queries (pins in all three modes) | proved, modulo the fixed-signature compiler |
| Thm 3 (controller branch) | a gadget with stabiliser exactly N decides N-ORB in one query, without knowing Stab x; controllers are explicit N-structures | proved |
| Prop 3.1 | controllers live in the top exterior power: A_n-invariant relations of arity ≤ n − 2 are S_n-invariant; SL_n-invariant tensors of total arity < n are GL_n-invariant (infinite F) | proved |
| Thm 4 (barrier) | one-sided structure queries, central stabiliser S, no controller, mark index M: advantage ≤ 2Q\|S\|/M, for every (G, N, X) | proved |
| Lemma 4.1 | every proper subgroup of SL_n(q)³ (n ≥ 5) has index ≥ [n]_q = (q^n − 1)/(q − 1) | proved, modulo the classical minimal-index theorem for PSL_n(q) |
| Thm 5 (sharp law for OQ 1.9 in model S₁) | on strongly rigid tensors the structure-query complexity of TI_SL is q^{Θ(n)}: ≥ (q^n − 1)/(8(q−1)³), ≤ q^{O(n)} | proved, lower bound modulo Cor G2 of TensorStructureQueriesSeeOnlyDeterminants |
| Prop 6.1 | special-linear matrix-tuple equivalence (SL_a × SL_b) is in randomised polynomial time (deterministic for small characteristic): transporter = g₀·(adjoint algebra)^×, determinant image via Wedderburn multiplicities + Smith form + d-th power tests | proved, modulo cited module-isomorphism algorithms; two-mode instance of Law 4 of ScalarAbsorptionLawForSpecialLinearOrbitProblems (same round, general quiver version) |
| Prop 6.2 | "reducible ⟹ search-to-decision" is false: GL_n on matrices (det); Galois multiplication tensors over number fields (one norm-chain query, while one-sided search over Q is blocked) | proved from cited packages |
| Prop 6.3 | subgroup membership in A can be the whole difficulty (norm groups), and the orbit oracle can supply it | proved from cited packages |

## The law in one paragraph

A structure-query algorithm learns about the charge through exactly two channels. **Controllers** are gadgets whose stabiliser contains N but is not all of G; one query each. **Marks** are gadgets whose stabiliser does not contain N; each leaks at most |Stab x|/[N : Stab ∩ N]. Controllers are orientation-type or volume-type data: they live in the top exterior power, and no polynomial-size one exists for S_n ⊵ A_n or for GL_n(q)³ ⊵ SL_n(q)³. So the question is decided by the **mark index**. That index is n for S_n, which gives even-GI ≤ GI, and its q-analogue [n]_q for GL_n(q), which gives q^{Θ(n)} queries. **TI_SL vs TI is the q-analogue of even-GI vs GI, and the q-analogue of individualisation costs [n]_q.** Outside the structure-query model there is a third channel, coordinate reading (semi-invariants, algebra-unit transporters, norm chains). It can make the refinement reducible with no search at all. The candidate law "reducible iff search-to-decision plus stabiliser generators" is sufficient (given membership in A), not necessary.

## Classification table

| Family | G ⊵ N, A | Mark index | Small controller? | Verdict |
|---|---|---|---|---|
| graphs, bounded-arity structures | S_n ⊵ A_n, Z/2 | n | no (arity ≥ n − 1 needed) | reducible (Cor 2.1) |
| permutation codes | S_n ⊵ A_n, Z/2 | n | — | reducible (Cor 2.2) |
| monomial codes | Mon_n ⊵ ker det, F_q^× | n (lines) + linear algebra | — | reducible (Cor 2.4) |
| matrix tuples (two modes) | GL_a×GL_b ⊵ SL×SL | — | — | in P via coordinate reading (Prop 6.1) |
| GL_n on matrices; congruence of forms | GL_n ⊵ SL_n | — | — | trivial: det is a semi-invariant |
| 3-tensors over F_q (OQ 1.9), B-systems | GL³ ⊵ SL³, Q of order (q−1)gcd(n,q−1)² on rigid core | [n]_q | none below 2^{n/2}/q (Cor G2) | **open**; model-S₁ complexity q^{Θ(n)} (Thm 5) |
| alternating forms, class-2 exp-p groups | GL(V)×GL(W) ⊵ SL×SL | ≥ min([dim V]_q, [dim W]_q) | not known (Cor G2 is proved for tensors only) | open; q^{O(n)} queries via exact marks (ExactMarkedCommutatorIsomorphism) |
| Galois multiplication tensors over a number field | GL³ ⊵ SL³, K^×/N(L^×) | infinite | conditional controller (norm chain) | reducible, one query, without search (Prop 6.2) |

## Prior art and what is new

- Individualisation, search-to-decision and stabiliser chains: classical. Mathon (Inf. Proc. Lett. 1979) reduced automorphism-group generators to GI. Even-GI ≤ GI is folklore.
- The TI instances of Theorem 4 come from TensorStructureQueriesSeeOnlyDeterminants. Its Corollary G1 and Theorem M1 give sharper constants and a wider model for TI. Theorem 4 is the general-group version, with a short proof.
- Companion packages from the same round: GenericActionWorldsForSpecialLinearTensorIsomorphism proves that transitive GL_n(q)³-sets of size < [n]_q factor through G/N, and builds a one-query exterior-algebra controller of size ≥ 3·2^n. Both are consistent with Lemma 4.1 and Proposition 3.1 here. ScalarAbsorptionLawForSpecialLinearOrbitProblems (Law 4) has the general algebra-unit version of Proposition 6.1.
- Module isomorphism over finite fields: Chistov–Ivanyos–Karpinski (1997), Brooksbank–Luks (2008).
- New here, to our knowledge: the two-channel formulation and Theorem 4 for arbitrary (G, N, X); Proposition 3.1 as the common reason why sign and determinant controllers do not exist; the matching upper bound in Theorem 5 and the q-analogue reading; Corollaries 2.2 and 2.4 with Lemma 2.3; and the counterexamples to the candidate law in Propositions 6.2–6.3. All of these are routine for experts once stated.

## Open questions

1. A controller lower bound for alternating forms and class-2 groups, the analogue of Cor G2.
2. A mixed model: structure queries plus coordinate-derived gadgets. Round-3 CovariantMarkQueriesForTensorSearch handles one-sided covariant marks. Is the two-channel law still exact there?
3. Is there a natural (G, N) over a finite field with polynomial mark index but no polynomial reduction? That would need pins that are not free.
4. Abelian-quotient refinements where A is large and not cyclic-by-small, and (M3) is hard over F_q.

## Credits

X. Chen, J. A. Grochow, Y. Qiao, G. Tang, C. Zhang (OQ 1.9; the fixed-signature compiler); V. Futorny, J. A. Grochow, V. V. Sergeichuk (compiler); R. Mathon; L. Babai and E. M. Luks (individualisation); W. H. Patton and B. N. Cooperstein (minimal degrees of PSL_n(q)); A. L. Chistov, G. Ivanyos, M. Karpinski and P. A. Brooksbank, E. M. Luks (module isomorphism); our packages TensorStructureQueriesSeeOnlyDeterminants, NormChainReductionForSpecialLinearTI, HeightBarrierForTensorSearchOverQ, PinnedSystemEquivalenceIsTensorIsomorphism, ExactMarkedCommutatorIsomorphism, TwoCommutativeModeTensorDeterminants.

Proofs: [Proof.md](Proof.md).
