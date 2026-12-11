# Top-degree products of degree-one classes on closed manifolds

Status: informal, not independently audited. Theorems 1–5 and Corollaries 1–3 are proved in `Proof.md` modulo the following cited inputs. The fixed universal pattern for an integral bilinear form of rank ≥ 3 and the decidability of rank-≤ 2 cross and one-family systems come from RankLawForIntegralBilinearForms (3c0fe10), Theorems 1.1, 1.2 and 2.1. The rank ≤ 2 decidability there is proved modulo Diekert–Elder, arXiv 1701.03297. Triple products of degree-one classes come from CupProductGatesOnThreeManifolds (14f0658), Theorem A. The index-set clause comes from FixedObjectUniversalityForDecisionProblems, Theorem B. Corollary 2 uses standard Hodge theory on compact Kähler manifolds.

## 1. The question

The full-gate law (FullGateLawForExistentialUniversality, c6bfacb) predicts that a one-term product problem is universal exactly when the products can be routed through a further unknown that supplies the missing output addition. The earlier 3-manifold test treated triple products. Here the test is run on every closed oriented manifold, in every dimension, and for products in mixed degrees. The ingredients are new: Poincaré duality in higher dimensions, the Albanese map of Kähler manifolds, and the trilinear form of 6-manifolds. None of them appears in the source packages.

## 2. Set-up

Let M be a closed connected oriented n-manifold. Put F^p = H^p(M; ℤ)/torsion. For degrees p_1 + … + p_r = n, the *product form* is

  T_p(x_1, …, x_r) = ⟨x_1 ∪ … ∪ x_r, [M]⟩ ∈ ℤ.

It is multilinear and factors through the groups F^{p_i}, because a torsion class has torsion products and H^n(M; ℤ) ≅ ℤ. The *product-evaluation problem* Π(M; p) has instances that are finite lists of unknown classes, each with a degree, possibly some fixed classes used as constants, and prescriptions T_p(…) = c ∈ ℤ for chosen tuples. The question is whether a solution exists. The most important case is p = (1, …, 1), the *degree-one top-product problem*. Its form is the alternating n-form ω_M on H¹(M; ℤ) ≅ ℤ^{b_1}.

*Universal* means: there is one fixed instance whose prescribed values are constants, except two that are linear in parameters e and n, and it is solvable iff n ∈ W_e. In that case the problem is Σ⁰₁-complete, and every index-set question about the fixed instance has its classical complexity (FixedObjectUniversality, Thm B).

## 3. Results

**Lemma 1 (generalised cross products are onto).** For n ≥ 2, define ×(p_1, …, p_{n−1}) ∈ ℤ^n by ⟨u, ×(p)⟩ = det(u, p_1, …, p_{n−1}). Every v ∈ ℤ^n is of this form.

**Theorem 1 (decomposable top forms, no constants).** Let n ≥ 3 and let ω be a nonzero alternating integral n-form on ℤ^b such that ω ⊗ ℚ is decomposable. Then the one-term ω-problem is universal, with a fixed table that uses no constants.

**Theorem 2 (every nonzero form, with constants).** Let n ≥ 3 and let ω be any nonzero alternating integral n-form. Then the one-term ω-problem is universal with at most n − 2 constant classes. If ω = 0 the problem is trivial: an instance is solvable iff all prescribed values are 0.

**Corollary 1 (manifolds, all dimensions).** For a closed oriented n-manifold the degree-one top-product problem behaves as follows.

| n | criterion |
|---|---|
| 1 | trivial (decidable) |
| 2 (surface of genus g) | decidable for g ≤ 1, universal for g ≥ 2 (RankLaw 4.1) |
| ≥ 3 | universal iff some product of n degree-one classes is nonzero on [M], otherwise trivial |

For n ≥ 3, universality forces b_1(M) ≥ n. Constants are not needed when ω_M ⊗ ℚ is decomposable, for example when b_1(M) = n. On the n-torus, one fixed table of n × n determinants of unknown integer vectors realises every c.e. set, for every n ≥ 3. Nilmanifolds that are not tori, simply connected manifolds and every M with b_1 < n give trivial problems.

**Corollary 2 (compact Kähler manifolds).** Let X be a compact Kähler manifold of complex dimension d ≥ 2. Its degree-one top-product problem is universal iff X has maximal Albanese dimension, i.e. the Albanese map is generically finite onto its image. Otherwise it is trivial. Examples:
- universal: complex tori, products of curves of positive genus, and surfaces whose Albanese map is generically finite;
- trivial: ℂP^d, K3 surfaces, every X with irregularity q < d.

**Theorem 3 (mixed-degree Poincaré pairings).** Let 1 ≤ p ≤ n − 1 with p ≠ n − p. The pairing problem F^p × F^{n−p} → ℤ is decidable if b_p ≤ 2 and universal if b_p ≥ 3. The middle-degree case p = n/2 is RankLaw 4.1: decidable iff the intersection form has rank ≤ 2.

**Theorem 4 (three or more slots, general degrees).** Let r ≥ 3 and T_p ≠ 0.
- (a) Suppose constant classes can be put into all slots but two, i, j, so that the resulting bilinear form F^{p_i} × F^{p_j} → ℤ has rank ≥ 3. Then Π(M; p) is universal with those constants.
- (b) Suppose constants can be put into all slots but three degree-one slots so that a nonzero alternating 3-form remains. Then Π(M; p) is universal (Theorem 2).
- (c) If T_p has tensor rank one (T = λ·ℓ_1 ⊗ … ⊗ ℓ_r), then Π(M; p) is decidable.

**Corollary 3 (trilinear forms of 6-manifolds).** For degrees (2, 2, 2) on a closed oriented 6-manifold with cubic form μ on F²:
- ℂP³: decidable (μ = h³ has rank one);
- (ℂP¹)³ and ℂP³ # ℂP³ # ℂP³: universal, with one constant class (the contraction by a + b + c has rank 3).

So the Betti number alone does not decide the question.

**Theorem 5 (answer to two round-one questions).** CupProductGates asked two open questions; here are the answers.
- Q2, the 4-form analogue. A nonzero alternating 4-form on ℤ^b always has a nonzero 3-form contraction. So quadruple products of degree-one classes on a closed oriented 4-manifold are universal iff they are nonzero (with at most two constants), and with no constants when the form is decomposable over ℚ (e.g. T⁴).
- The complexity shadow of Q4. With one constant class and all unknown classes boxed, the triple-product problem of T³ is NP-complete. This is proved modulo FeasibleManinBilinearSystems (0eaa0f3), which shows that boxed one-term systems are NP-complete for every nonzero integral bilinear form. Without constants it is open.

## 4. Recovery and placement

| local law | reading here |
|---|---|
| move 2 of the full-gate law (third coordinate) | Lemma 1: the remaining n − 1 slots produce every vector, so they act as one unknown of the dual lattice |
| RankLaw (rank ≥ 3 universal, ≤ 2 decidable) | Theorem 3 and Theorem 4(a) are its multilinear transport |
| CupProductGates Thm A (3-manifolds) | the n = 3 case of Corollary 1 |
| Theorem T (programmable ⇒ IP) | consistent: Π(M; p) over ℤ is not NIP; over ℝ (de Rham classes with real periods) all these problems are decidable by Tarski |
| Conjecture G | the forms not covered by Theorem 4 (all two-slot contractions of rank ≤ 2, not rank one, e.g. the binary cubic of ℂP¹ × ℂP²) are exactly the partial-interface cells that Conjecture G predicts decidable |

## 5. Consequences

| consequence | field | status |
|---|---|---|
| n × n determinant tables of unknown integer vectors are universal, with no constants, for every n ≥ 3 | linear algebra / topology of T^n | proved |
| For compact Kähler X: universality of degree-one top products ⇔ maximal Albanese dimension | complex geometry | proved (standard Hodge theory) |
| ℂP³ vs (ℂP¹)³: same kind of form (H² cubic), opposite answers | 6-manifolds | proved |
| Mixed-degree Poincaré pairings: the threshold is b_p ≥ 3 | algebraic topology | proved modulo the rank law |
| 4-manifold quadruple products: answer to round-one Q2 | 4-manifolds | proved |
| Index sets of the fixed T^n table are Σ⁰₂-/Σ⁰₃-complete (finite, cofinite, decidable) | logic of topology | proved via FixedObjectUniversality Thm B |

**Not-a-renaming test.** The law (move 2 of the full-gate law) predicts that higher products behave like the 3-manifold case once the free slots fill the dual lattice. Lemma 1 is what makes that prediction true for decomposable forms in every dimension. Corollary 2 (Albanese dimension) and Corollary 3 (ℂP³ decidable) are not stated in any source and are not formal consequences of the rank law alone. Theorem 3 *is* a direct transport of the rank law and is listed for completeness, not as new.

## 6. Prior art

| item | source |
|---|---|
| cohomology rings of closed manifolds; Poincaré duality over ℤ modulo torsion | classical |
| Hodge decomposition; Albanese map; positivity of ∫ η ∧ η̄ for holomorphic d-forms | classical Hodge theory |
| maximal Albanese dimension ⇔ some wedge of d holomorphic 1-forms is nonzero (the criterion behind Corollary 2) | F. Catanese, "Moduli and classification of irregular Kaehler manifolds (and algebraic varieties) with Albanese general type fibrations", Invent. Math. 104 (1991); also used in generic vanishing (M. Green, R. Lazarsfeld). Corollary 2 is this classical criterion combined with Theorem 1; only the decidable/universal split is new |
| rank-3 integer completion undecidable | Shitov, arXiv 1611.01559 (via the rank law) |
| CSP and Diophantine problems on cohomology rings | no prior statement found. A search for cup-product Diophantine problems found Gray–Levine, arXiv 2512.07690: equations in Seifert 3-manifold *groups*. That is a different problem: it concerns π_1, not cohomology |

## 7. Open questions

1. Theorem 2 without constants for non-decomposable forms (e.g. Σ₂ × Σ₂, whose 4-form is ω_1 ∧ ω_2).
2. The residual trilinear cells, e.g. degrees (2, 2, 2) on ℂP¹ × ℂP² (binary cubic x y²). Conjecture G predicts decidable.
3. Mixed-degree triple products with torsion linking forms (linking pairings H^p_tors × H^{n−p+1}_tors → ℚ/ℤ are finite and decidable; do Massey-type mixed operations ignite?).
4. Real or rational coefficients: over ℚ the problems become questions of the form "gates over ℚ-vector spaces" (round-one open question 5), now with a concrete test case: n × n determinant tables of unknown rational vectors.

## Credits

D. Sullivan; W. Hodge; F. Catanese (Albanese-dimension criterion behind Corollary 2); M. Green, R. Lazarsfeld; Y. Shitov; V. Diekert, M. Elder; Garreta, Miasnikov, Ovchinnikov (e-interpretation); F. Manin (Conjecture 7.2). Source packages: FullGateLawForExistentialUniversality, CupProductGatesOnThreeManifolds, RankLawForIntegralBilinearForms, FixedObjectUniversalityForDecisionProblems, FeasibleManinBilinearSystems.
