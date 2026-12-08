# The maximal-torus and component-group hinges for special-linear tensor isomorphism in characteristic p

Status: informal, for review. Written proofs, not independently audited. **Open Question 1.9 of Chen–Grochow–Qiao–Tang–Zhang (arXiv 2306.03135) remains open.**

The structural route to "special-linear TI reduces to TI" needs the weight algebra of a maximal torus of Aut(T) (hinge 1) and control of the component group (hinge 2). Over fixed F_q, with both supplied and logarithmic weight multiplicities, a reduction was already known. This package settles what the derivation algebra Der(T) gives for hinge 1 in characteristic p, and states exactly what the two hinges buy.

| Result | Statement | Status |
| --- | --- | --- |
| Prop 1 | Der(T) sees a torus S only through the X(S)/pX(S)-grading. Toral derivations are exactly Z/p-gradings with T of degree 0 (μ_p-subgroup schemes). | proved (elementary) |
| Prop 2 | Ghost. For the group-algebra tensor of Z/2 in characteristic 2 (a 2×2×2 tensor), a maximal toral subalgebra of Der(T) comes from no torus. Its torus is the scalar torus of rank 2, while maximal tori have rank 3. Over F_8 its determinant image has index 7 in the true one, which is all of (F_8^*)^3. | proved; the non-reducedness phenomenon is known (Geiß–de la Peña, Geiß–Voigt) |
| Prop 3 | If Aut(T) is smooth, ghosts do not exist. Every F-rational maximal toral subalgebra is Lie(T_0) for a maximal F-torus T_0. The torus built from it equals T_0 exactly when distinct T_0-weights in one leg are incongruent modulo pX(T_0), and the computable test rank = dim certifies this. | proved, citing Borel Prop. 11.8 |
| Prop 4 | Under smoothness, every μ_{p^r}-grading lies in a torus, and compatible chains close up to tori. The next p-adic digit is an affine-linear system. Selecting a toral solution is blocked by additive Hilbert 90 in degree-p extensions; this is the exact residual of hinge 1. | proved, citing SGA 3; algorithmic step open |
| Thm 5(a) | Over fixed F_q: deterministic TI_SL ≤_T TI, with the full determinant coset, for smooth stabilisers with weights incongruent mod p, a supplied split maximal toral subalgebra, and logarithmic weight multiplicities. | assembled from earlier repository results and Prop 3 |
| Thm 5(b) | Hinges 1 and 2 alone cannot reach the strongly rigid stratum. There both hinges are trivial, yet structure-query reductions without determinant-reading gadgets need q^{n−1}/poly queries. The multiplicity bound is exactly the budget of the exterior-algebra determinant gadget. With the barrier's Theorem G (no subexponential determinant-reading query in that model), the weight-algebra method cannot pass large multiplicity inside the structure-query model. | proved from the companion barrier |
| Lemma 6 | One-mode coset search: A∘t has the same slice space as A, so every matrix-space invariant on the two large legs is blind to t. The search is torus ∩ coset of the label projection of the matrix-space automorphism group. | proved; the residual case stays open |

Answers to the hinge questions. (1) A maximal toral subalgebra of Der(T) gives the maximal torus of Aut(T)° exactly when the stabiliser is smooth and no two weights in a leg are congruent mod p. Both conditions are needed (Prop 2; Prop 1(a)). (2) Above a torus of logarithmic multiplicity the component group needs no Sylow or involution search (earlier weight-algebra theorem, with its two load-bearing steps checked here). Below that, the residual is the large-multiplicity stratum, where Thm 5(b) applies. (3) The two-large-leg rank-constant coset search is not resolved.

Known versus new. Known: the torus-plus-components decomposition of determinant images, the weight-algebra reduction with logarithmic multiplicities (earlier in this repository), non-reduced automorphism schemes from non-liftable Z/p-gradings, and Borel's and SGA 3 structure results. New here: the exact Lie-algebra criterion (Props 1 and 3) with a certificate, the determinant-image consequence of ghosts (Prop 2(d)), the p-adic refinement framework and its precise stall (Prop 4), and the orthogonality statement Thm 5(b).

Weakest step: the cited Borel Prop. 11.8 and SGA 3 facts; Thm 5(a) inherits an unaudited earlier theorem and a cited toral-subalgebra algorithm (heuristic in characteristics 2 and 3). The smoothness promise is not known to be checkable in polynomial time.

Open questions: a deterministic digit-selection rule (Prop 4) giving hinge 1 for smooth stabilisers without the mod-p condition; hinge 1 for non-smooth stabilisers; determinant-reading gadgets for large-multiplicity blocks; the two-large-leg coset search.

Proofs: [Proof.md](Proof.md).

Credits: X. Chen, J. A. Grochow, Y. Qiao, G. Tang, C. Zhang; V. Futorny, J. A. Grochow, V. V. Sergeichuk; A. Borel; M. Demazure, A. Grothendieck; Ch. Geiß, J. A. de la Peña, D. Voigt; W. A. de Graaf, G. Ivanyos, L. Rónyai; D. Roozemond; A. Elduque, M. Kochetov; S. Lang.

## Update 1

Status: informal, for review. Open Question 1.9 remains open. Proofs in [Proof.md](Proof.md), Section 7.

| Result | Statement | Status |
| --- | --- | --- |
| Prop 3‴ | The certificate rank T_R = dim 𝔱 is sound with no smoothness assumption. If it passes, T_R is an F-rational maximal torus with weight algebra F[𝔱]. This corrects Corollary 3′: the ghost of Prop 2 fails the test rather than passing it. | proved |
| §7.2 | An F-rational maximal toral subalgebra (maximal also over F̄) is computable in deterministic polynomial time over every finite field, characteristics 2 and 3 included. The earlier "heuristic" caveat applies only to *split* toral subalgebras. | known (de Graaf–Ivanyos–Rónyai 1996); a self-contained loop is sketched |
| Thm 5(a′) | Self-certifying reduction. A deterministic polynomial-time algorithm with a TI oracle either answers TI_SL correctly, with the full determinant coset, or abstains; it never errs. It answers whenever both certificates pass, the computed tori are F-split, and multiplicities are O(log N). No smoothness promise and no supplied subalgebra. | proved from Prop 3‴ and the recorded weight-algebra theorem |
| §7.4 | Smoothness ⇔ the transcendence degree of the orbit coordinates equals codim Der(T). This is decidable in P with an algebraic-independence oracle, hence with an AM ∩ coAM oracle (Guo–Saxena–Sinhababu). Deterministic P is open, and the reduction does not need it. | proved, cited bound |
| §7.5 | The digit stall is not Artin–Schreier root finding, which is F_p-linear. The next digit is an F-rational toral element t with φ(t) = 1 for a restricted character φ. A torus fails exactly when every Frobenius orbit with φ ≠ 0 has length divisible by p. So the stall reduces to the split-torus problem. | proved (one direction only) |
| §7.6 | Determinant-constrained monomial code equivalence ≤_T TI over fixed F_q (via Theorem C of the two-commutative-mode package), so it is not a hardness source. The residual coset search is TI with one leg restricted to a Coxeter torus. Its 2-tensor shadow tU = U′ in F_{q^d} is linear algebra. | proved; residual still open |

Exact residual of Theorem 5(a): one input, a *maximally split* maximal torus. This is constructive Lang, or equivalently split maximal toral subalgebras. The digit stall reduces to the same problem.

Additional credits: W. A. de Graaf, G. Ivanyos, L. Rónyai (restricted Cartan subalgebras); Z. Guo, N. Saxena, A. Sinhababu (algebraic dependence over finite fields in AM ∩ coAM); D. Roozemond; A. M. Cohen, S. H. Murray (an algorithm for Lang's theorem).
