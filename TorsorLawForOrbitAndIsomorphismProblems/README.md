# The torsor law for orbit and isomorphism problems

**Status:** informal, not independently audited. Theorems 1–4 are proved in `Proof.md` (Theorem 2 is classical in method; Theorem 4 is classical in substance and is written out here in a uniform form). Theorem 5 assembles cited results and is labelled row by row. Conjecture V is a conjecture with evidence.

## 1. Question

Round 1 of this study (FundamentalLawsOfTheManinProgrammeIndex) produced four laws: the full-gate law (I), the feasible ladder (II), the linear-shadow law (III) and the rectangularity/IP frame (IV). Isomorphism and orbit problems — graph isomorphism (GI), tensor isomorphism (TI), its special-linear refinement TI_SL, code equivalence, tensor restriction — were the subject of about thirty earlier packages (the graph/tensor isomorphism runs, the special-linear runs, NormalSubgroupOrbitLaw, ScalarAbsorptionLawForSpecialLinearOrbitProblems, TensorRestrictionDecidabilityLadder, PinnedSystemEquivalenceIsTensorIsomorphism) but were not placed by laws I–IV. Do they fall under I–IV, or do they need a fifth law?

**Answer.** They need one more statement, which we call Law V, but it is a law of the same frame type as Law IV, not a deep new principle. It says that orbit problems are the *group-action instance of the rectangular rung*: transporter sets are torsors, and three consequences follow — counting collapses onto decision, refinement by a normal subgroup costs exactly one membership test in the quotient (the *charge*), and universality appears only after a mode of the action is freed (made non-invertible), and then only if the freed action has at least three modes. The last clause is proved except for one cell, and that cell is the law's falsifiable prediction (Conjecture V).

## 2. Definitions

A group G acts on a set X. The **orbit problem** ORB(G, X) asks, for x, y ∈ X, whether y ∈ G·x. The **transporter** is T(x, y) = {g ∈ G : g·x = y}; Stab(x) = T(x, x). For N ⊴ G write π : G → G/N.

For a commutative ring R and a pattern P ∈ {G, M}^d, the **multilinear transformation problem** RES_P(R) asks, given tensors T ∈ R^{n_1} ⊗ … ⊗ R^{n_d} and T′ ∈ R^{m_1} ⊗ … ⊗ R^{m_d}, whether T = (A_1, …, A_d)·T′ with A_i ∈ GL_{n_i}(R) (then n_i = m_i) where P_i = G and A_i ∈ R^{n_i × m_i} arbitrary where P_i = M. RES_{G…G} is an orbit problem (tensor isomorphism); any M is a *freed mode*.

A family of instances is **pinning-closed** if G ≤ Sym(Ω) acts faithfully on a finite set Ω, and for instances x, y and points ω, ω′ ∈ Ω there are pinned instances x_ω, y_{ω′} (computable in polynomial time, iterable) with T(x_ω, y_{ω′}) = {g ∈ T(x, y) : g·ω = ω′}. (Individualisation of a vertex in a graph is the model case.)

## 3. The law

**Law V (torsor law).** *An orbit problem is the group-action case of the rectangular rung. (a) Its witness sets are torsors, so a transporter read along a cyclic coding only ever cuts out arithmetic progressions, and counting equals decision times a stabiliser order. (b) Refinement by a normal subgroup is decision plus one membership test in G/N. (c) Universality enters only by freeing a mode: on two-mode (matrix) actions every pattern of free and invertible modes is decided by invariant factors; on three-mode actions over ℤ and ℚ the orbit pattern is decidable, while every pattern with a freed mode that has been settled is Σ⁰₁-complete.*

| # | Statement | Status |
|---|---|---|
| 1 | **Torsor lemma.** T(x, y) is empty or a left coset g₀·Stab(x), closed under (g, h, k) ↦ g h⁻¹ k; for fixed x the sets T(x, y) are pairwise disjoint; and for every g ∈ G the exponent set {n ∈ ℤ : gⁿ ∈ T(x, y)} is empty, a singleton or a coset of a nonzero subgroup dℤ. So no transporter family read along the powers of one element realises every c.e. set (it misses {0, 2}). | proved |
| 2 | **Counting collapse.** For finite G, #T(x, y) = [x ∼ y]·\|Stab x\|, and for a character χ : G → ℂ^×, Σ_{g ∈ T(x,y)} χ(g) = [x ∼ y]·χ(g₀)·\|Stab x\|·[χ\|_{Stab x} = 1]. On a pinning-closed family, #T is computable in polynomial time with an ORB oracle (O(\|Ω\|²) queries). | proved; Mathon's method (1979) for graphs, here for any pinning-closed action |
| 3 | **Charge formula for any normal refinement.** If y = g₀·x then y ∈ N·x ⟺ π(g₀) ∈ π(Stab x). Hence N-ORB ≤_T G-ORB whenever G-ORB returns a transporter and generators of the stabiliser and membership in π(Stab x) ≤ G/N is decidable. | proved (abelian-quotient case: Lemma 1 of NormalSubgroupOrbitLaw; here N arbitrary) |
| 4 | **Two-mode line over a PID.** Let R be a PID, A ∈ R^{m×n}, B ∈ R^{m′×n′}, with invariant factors d_i(A), d_i(B). Then: (GG) B = PAQ with P, Q invertible ⟺ same shape and same invariant factors; (MG, n′ = n), (GM, m′ = m) and (MM) B = PAQ with the indicated factors free ⟺ rank B ≤ rank A and d_i(A) \| d_i(B) for i ≤ rank B. In particular freeing one mode of a matrix action loses the orbit structure but not decidability, and freeing the second mode adds nothing. Over ℤ all four are in polynomial time. | proved (key lemma: row-module containment forces invariant-factor divisibility, by a filtration count over each localisation) |
| 5 | **Three-mode line over ℤ and ℚ.** GGG decidable; GGM and MMM Σ⁰₁-complete; GMM contains SPAN-R1 ("is a matrix space spanned by its rank-one elements?"), undecided. Over F_q: GGG in NP ∩ coAM, GGM and MMM NP-complete. | GGG: Sarkisyan (ℚ), Grunewald–Segal (ℤ), as quoted in TensorRestrictionDecidabilityLadder; GGM: TensorRestrictionDecidabilityLadder; MMM: Shitov (arXiv 1611.01559) as quoted there; F_q rows as quoted there |
| V | **Conjecture V.** GMM is Σ⁰₁-complete over ℚ and ℤ; equivalently (on the unit-tensor source) SPAN-R1 is undecidable over ℚ. | conjecture; evidence: the gate reading of §4 and the partial reduction in `Proof.md` §6 |

**One sentence.** *Isomorphism problems are tame because their witness sets are torsors; they become universal only when a mode is freed and the freed action still has three modes, which is exactly where Law I's third-coordinate move supplies the missing output addition.*

## 4. How Law V sits on Laws I–IV

- **Law IV.** Theorem 1 is the section property of RectangularityObstructionAcrossDecidabilityCountingAndGeometry (df30ecf), read on transporters. Law IV already contains "coset structures of any group are never programmable"; Theorem 1 adds nothing to that clause. What Law V adds is that orbit problems are *decidable-but-not-classified*: their decision complexity (GI, TI) is not predicted by Laws I–IV at all, and the law isolates the two quantities it does reduce to, the stabiliser order (Theorem 2) and the charge (Theorem 3).
- **Law II.** Theorem 2 places every orbit problem on the cancellation rung: counting is no harder than decision plus the stabiliser. Contrast OneTermBilinearSystemsSeparateCountingFromDecision (4439f18): one-term B-systems have decision in P at rank one and #P-complete counting. Hence (Corollary 2.2) no parsimonious polynomial-time reduction maps rank-one B-system counting into a pinning-closed orbit problem decidable in polynomial time, unless FP = #P.
- **Law I.** A freed mode is an unknown linear map. On three modes it turns T = (A, B, C)·T′ into a one-term trilinear system in the unknown entries, and the third mode supplies the output addition: the third-coordinate move (move 2) of FullGateLawForExistentialUniversality. On two modes the equation PAQ = B has no third coordinate; Theorem 4 shows that it is then always decided by the Smith-form shadow, a linear shadow in the sense of Law III.

## 5. Recovery table

| Earlier local law (package, sha where known) | Reading under Law V | How |
|---|---|---|
| NormalSubgroupOrbitLaw (mark/controller law for N-ORB vs G-ORB) | Theorem 3 | its Lemma 1 is Theorem 3 for abelian G/N; marks and controllers are two ways to compute π(Stab x) |
| SpecialLinearTensorIsomorphismReductionTree b9da35f (OQ 1.9 ⟺ GEO ≤ TI ∧ KUM ≤ TI) | Theorem 3 | GEO = evaluating π(g₀) (geometric part), KUM = computing π(Stab x) (Kummer part); the "speck" is the charge formula on rigid tensors |
| ScalarAbsorptionLawForSpecialLinearOrbitProblems b0fc248 | Theorem 3 | stabilisers given as units of an adjoint algebra make π(Stab x) computable, so the SL refinement is easy |
| Even-GI ≤ GI; special monomial code equivalence ≤ LCE | Theorems 2–3 | pins compute the stabiliser chain; the charge is a sign or a determinant |
| Mathon's #GI ≤ GI | Theorem 2 | pinning-closed case |
| PinnedSystemEquivalenceIsTensorIsomorphism 351c0ea (B-systems with right-hand side ≡ 3-TI) | Theorem 1 | B-system *equivalence* is an orbit problem; B-system *solvability* is not (it is Law I) |
| TensorRestrictionDecidabilityLadder 784a9ce | Theorem 5 | the three-mode line; GMM left open is Conjecture V |
| FaithfulGraphToGroupReductionsAreExponential 1135290; IsomorphismReflectingMapsToCayleyGroups 662221f | placed | size lower bounds for faithful actions; not predicted by Law V |
| GraphIsomorphismWithLinearDimensionTensors e00a00d; Qiao–Zhang consequences c812a35 | placed | complexity inside the orbit rung; Law V is silent on GI vs TI |
| RationalNilpotentEpimorphismUndecidable f3fe0c1 (epimorphism Σ⁰₁-c, isomorphism decidable) | Theorem 5 pattern | isomorphism = orbit; epimorphism = freed map |

## 6. Consequences

| Consequence | Field | Status |
|---|---|---|
| For integer matrices, "B = PAQ for some integer P and unimodular Q" holds iff rank B ≤ rank A and every invariant factor of A divides the corresponding one of B; the same criterion governs P, Q both free | integral linear algebra | proved (Theorem 4); classical in substance |
| Counting tensor isomorphisms (or code equivalences) reduces to decision plus the order of the automorphism group; for pinning-closed classes to decision alone | complexity | proved (Theorem 2) |
| The SL refinement of any integral orbit problem with a transporter-and-stabiliser algorithm is decidable (the quotient GL_n(ℤ)/SL_n(ℤ) = {±1} is finite) | arithmetic groups | proved modulo the existence of such an algorithm for the given action |
| Prediction: deciding whether a rational matrix space is spanned by its rank-one members is undecidable | algebraic geometry of linear sections of Segre varieties | Conjecture V |

## 7. Not-a-renaming test

**Partly passed.** Theorems 1–3 are known methods in a uniform statement; Theorem 1 is a special case of Law IV. Theorem 4 is classical in substance, but the uniform two-mode statement ("one freed mode loses the orbit, never decidability; the second freed mode adds nothing") is not stated in any source package and explains why the source ladder had to go to three modes. The law makes one prediction no source makes, Conjecture V. Verdict: Law V is needed — orbit problems are not placed by I–IV — but it is a frame law, like Law IV, not a deep law.

## 8. Prior art

R. Mathon (counting isomorphisms ≤ GI, 1979); L. Babai, E. M. Luks (individualisation and stabiliser chains); F. Grunewald, D. Segal (orbit problems for arithmetic groups, 1980); Sarkisyan (orbit problem over number fields); Y. Shitov (tensor rank over ℤ and ℚ, arXiv 1611.01559); J. Håstad (tensor rank NP-complete); H. J. S. Smith; R. Kannan, A. Bachem (polynomial-time Smith form); X. Chen, J. A. Grochow, Y. Qiao, G. Tang, C. Zhang (OQ 1.9, arXiv 2306.03135); Bhargava–Burungale (ℤ Diophantine in ℚ, arXiv 2611.16130). Cited by name; theorem numbers only as quoted in the source packages named above.

## 9. Open questions

1. Conjecture V: is GMM (equivalently SPAN-R1) undecidable over ℚ? NP-complete over F_q?
2. Is there a natural orbit problem of a *finitely generated linear* group (not arithmetic) that is Σ⁰₁-complete? (Mihailova-type subgroups of F₂ × F₂ give undecidable membership; Theorem 1 says such a problem is never programmable.)
3. Theorem 2 needs pins. Is counting tensor automorphisms over F_q polynomial-time reducible to TI ("polynomial Mathon" for TI)?

## Credits

The packages named in §5; the Hexagon papers of D. Ganz for the bilinear master theorem behind Law I; Mathon, Babai, Luks, Grunewald, Segal, Sarkisyan, Shitov, Smith, Kannan, Bachem, Chen, Grochow, Qiao, Tang, Zhang, Bhargava, Burungale.
