# Arithmetic charge of connected tensor stabilisers in characteristic zero

Status: informal, for review. Written proof, not independently audited. Chen–Grochow–Qiao–Tang–Zhang Open Question 1.9 (whether special-linear tensor isomorphism TI_SL reduces to ordinary tensor isomorphism TI, arXiv 2306.03135) remains open.

Earlier packages settled TI_SL ≤ TI over number fields for multiplication tensors of Galois fields and étale algebras, using norm chains. This package treats general tensors over fields of characteristic 0. It asks how much of the special-linear question remains once an ordinary transporter g_0 is known. Determinant coset membership (DCM) is the problem: given T, an ordinary transporter g_0 : T → T′ and a target triple, decide whether some transporter has that determinant triple. TI_SL is the case of the triple (1, 1, 1). Over a finite field the connected part of the stabiliser contributes nothing, by Lang's theorem. Over a number field it contributes norm groups, real sign conditions and Hasse-principle defects. We show that this whole connected contribution is decided by one TI query, and we isolate what is left.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Geometric part by linear algebra (char 0).** Lie(δ(Aut T)^0) = {(tr A, tr B, tr C) : (A, B, C) ∈ Der T}. So the identity component S^0 of the determinant image, and the lattice of characters vanishing on it, are computable in deterministic polynomial time. Every attained triple c has c^λ a root of unity for these λ; over Q, c^λ = ±1. This method is unavailable in characteristic p. | PROVED |
| 2 | **Multiplicative-circuit gadget.** Fix M/K Galois of polynomial degree. Take any system of constraints x_c = x_a x_b, x_b = σ(x_a), x_a = constant, on unknowns x ∈ (M^×)^N, together with positivity of chosen unknowns at chosen real places of subfields. Its solvability is decided by one TI query over K. Real signs are enforced by similitude multipliers of a 2-fold Pfister form that is definite at exactly one real place. Norm chains, multinorm conditions and binary-exponent Galois-monomial systems are special cases. | PROVED (signs: number fields; rest: any field) |
| 3 | **Structure of the connected charge over a number field.** δ(Aut(T)^0(K)) = δ̃(D̃(K) ∩ ⋂_{v real} H_v). Here D̃ is the coradical torus of a z-extension of a Levi subgroup, and each H_v is cut out by finitely many sign conditions on real characters of D̃. Unipotent radicals are transparent. The derived group contributes only real signs (Kneser–Harder–Chernousov). If Aut(T)^0 is solvable, or K is totally imaginary, there are no sign conditions. | PROVED (classical inputs cited) |
| 3′ | **One query for the connected part.** Given explicit data (a splitting field of D̃ of polynomial degree with its Galois lattice, the characters δ̃ and the real sign characters), membership in δ(Aut(T)^0(K)) is one TI query (via 2). With representatives of the components of Aut T that carry K-points, the full determinant coset is decided with one query per such component. | PROVED relative to the stated data |
| 4 | **Local–global.** Local arithmetic charges are finite at every place. The triples attained locally everywhere, modulo those attained globally, form exactly the finite group Ш_T = ker(Ш^1(K, N) → H^1(K, Aut T)), where N is the kernel of the determinant map on the stabiliser. The Hasse principle for the charge holds iff Ш_T = 1. Galois field tensors: Ш_T is the Hasse-norm defect (trivial if cyclic, Z/2 for Tate's Q(√13, √17)). Rigid tensors: Ш_T = Ш^1(K, μ_n)^2, trivial outside the Grunwald–Wang special case. | PROVED |
| 5 | **Real places.** Over R every triple in S^0(R) with positive coordinates is attained. The arithmetic charge embeds in {±1}^3. | PROVED |
| 6 | **Good primes.** If the stabiliser scheme, the determinant map and its kernel are smooth over O_v, then integral determinant membership over O_v is exactly the finite-field problem for T mod v. Its obstruction is the Kummer part of the F_q-charge. | PROVED |
| 7 | **Q versus F_q.** Over Q the new arithmetic (H^1 of connected groups) is not an obstruction: Theorem 2 absorbs it. The residual over Q has three parts: transporter search; the component group, plus a question absent over F_q (which components carry rational points, an obstruction in H^1(K, Aut(T)^0)); and the splitting degree of the coradical torus. The finite-field hinges occur inside the Q-problem as integral local components at good primes, but the Q-problem does not reduce to them. | Structural conclusion |

## Update: computability of the torus data and rational components

Details in [TorusDataComputability.md](TorusDataComputability.md).

| # | Statement | Status |
|---|---|---|
| L1 | Deterministic polynomial time, no integer factoring: Der T, radical, unipotent radical, Levi subalgebra, central torus of a Levi subgroup, a maximal K-torus (Cartan subalgebra), envelope with its centres, real types by signatures. | PROVED (cited algorithms) |
| L2 | The splitting field of the coradical torus is the Galois closure of the étale algebra K[z]. Its degree e_Z can be bounded by B in time poly(N, B). It is ≤ 2^r r!, and m! is attained by S_m field multiplication tensors. | PROVED |
| L3 | All data of Theorem 3′ except the real sign subgroups, in time poly(N, e_H) from any maximal K-torus. This uses an explicit z-extension (L^{sc} × Z × P)/μ̂. e_H ≥ e_Z, and e_H can be n! when the canonical data are trivial. | PROVED |
| L4 | Torus-free class: if the Levi subgroup is the image of ∏ GL_1(A_i) with quasi-trivial toral kernel, the connected charge is one query, via sign-constrained norms (Hasse–Schilling–Maass). Examples: envelope units, matrix multiplication over central simple algebras. No splitting of any A_i is needed. This answers the connected part of the norm-chain package's question on non-split centres. | PROVED |
| L5 | Real sign subgroups: trivial or explicit for totally imaginary K, solvable G^0, or the torus-free class. In general a finite 2-group computation whose polynomial-time status is open. | PARTIAL |
| L6 | Integer factoring (Rónyai's barrier) is never needed for torus data. It enters only to shrink e_H and in search-type inputs (explicit algebra isomorphisms). | PROVED |
| L7 | Π_K = ker(π_0(K) → H^1(K, G^0)). A rigidifier gives one query per component. Component representatives contain TI search (swap components). Only Q_Π = δ(G(K))/δ(G^0(K)) matters. Over Q, strongly rigid tensors need only an n-th-power test once a transporter is known, so the generic core over Q is exactly search. | PROVED |
| L8 | Class over Q with deterministic TI_SL ≤ TI and no integer factoring, under explicit hypotheses [S], [C], [D], [R]. The remaining hinges are exactly search, rational components without a rigidifier, splitting degree, and real forms. | PROVED relative to hypotheses |

## Known versus new

Classical inputs: Mostow's Levi decomposition, z-extensions (Milne–Shih), the Hasse principle for simply connected groups (Kneser, Harder, Chernousov), Borel–Serre finiteness, Pfister forms and Hasse–Minkowski, the classification of lattices for the group of order 2, Lang's theorem, and Hensel's lemma for smooth group schemes. The compiler is Futorny–Grochow–Sergeichuk 2019, Theorem 1.1 (CGQTZ Theorem 4.1). It is field-independent, as checked in the update to NormChainReductionForSpecialLinearTI. New here, as far as we found: the circuit gadget with real-sign constraints, the reduction of the connected charge of an arbitrary tensor to it, and the local–global and good-prime statements for the special-linear charge. Prior-art check: web and arXiv search for tensor isomorphism with SL over number fields, Galois cohomology and norm conditions, and the Grochow–Qiao series (including part V, over commutative rings). Nothing found on the special-linear charge over number fields.

## Weakest step

(Updated: see L1–L8. The remaining weakest step is the real sign subgroups for non-solvable G^0 with real places, which are reduced to a finite computation with no polynomial bound proved.) Original text: the explicit-data hypotheses of 3′ are not shown to be polynomial-time computable from T: the splitting field and Galois lattice of D̃, the real sign subgroups, and the component representatives. Theorem 1 and Der T give S^0, the unipotent radical and a Levi subalgebra unconditionally. Second weakest: the classical chain in Theorem 3 (Levi, z-extension, Hasse principle for simply connected groups) is cited rather than re-derived.

## Open questions

- Compute the coradical torus data (Galois lattice, splitting field) from Der T in polynomial time when the splitting degree is polynomial, and decide the real sign subgroups H_v.
- Decide which components of Aut T carry K-points with a TI oracle. This is possible by marks when π_0 acts faithfully on finite covariant data. In general it is open.
- Transporter search over number fields with a TI oracle. Enumeration-based search-to-decision methods do not apply over infinite fields.
- The unrestricted Open Question 1.9.

## Credits

Chen, Grochow, Qiao, Tang, Zhang (Open Question 1.9). Futorny, Grochow, Sergeichuk (the compiler). G. D. Mostow; J. S. Milne and K.-y. Shih; M. Kneser, G. Harder, V. I. Chernousov; A. Borel and J.-P. Serre; A. Pfister; S. Lang; J. Tate; W. Grunwald and S. Wang; F. E. Diederichsen and I. Reiner. In this repository: NormChainReductionForSpecialLinearTI, CyclicAlgebraReductionForSpecialLinearTI and DeterminantChargeLangDescent. No announced statement is used.

[Proofs](Proof.md)
