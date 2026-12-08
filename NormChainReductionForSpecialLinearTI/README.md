# Norm chains: special-linear isomorphism of Galois multiplication tensors reduces to ordinary isomorphism

Status: informal, for review. Written proof, not independently audited. Chen–Grochow–Qiao–Tang–Zhang Open Question 1.9 (whether special-linear tensor isomorphism TI_SL reduces to ordinary tensor isomorphism TI, arXiv 2306.03135) remains open.

Over a number field K, the determinant condition on tensors isotopic to the multiplication of a field L is a norm condition c ∈ N_{L/K}(L^×). An earlier package (CyclicAlgebraReductionForSpecialLinearTI) decided it with one TI query when every Sylow subgroup of Gal(L/K) is cyclic, using cyclic algebras. It left open non-cyclic Sylow subgroups of unbounded order, e.g. multiquadratic fields K(√a_1, …, √a_k) with k growing. In that case no conjunction of cyclic-algebra splittings detects the condition (Tate's biquadratic example). This package closes that case by a different query. The query does not test whether c is a norm. It computes the norm of an existentially quantified element, one Galois conjugate at a time, with bilinear maps only.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Norm-chain gadget.** Let L/K be Galois of degree n with explicit group G = {g_1, …, g_n} and c ∈ K^×. There is a fixed-signature tensor system of size poly(n), using only arity ≤ 3 maps and vector marks, that has an isomorphism to its copy with the last mark changed from 1 to c iff c ∈ N_{L/K}(L^×). One copy of L carries a marked primitive element, which pins it pointwise. Slots Z_0, …, Z_n are copies of L. The bilinear maps Z_{j−1} × L → Z_j, (z, v) ↦ z·g_j(v), force the slot multipliers to satisfy w_j = w_{j−1}·g_j(y). Hence w_n = ∏_g g(y) = N(y). | PROVED |
| 2 | **Every Galois group.** On tensors isotopic to the multiplication of a Galois extension L/K of a number field (any Galois group: multiquadratic of growing degree, non-abelian, non-solvable), TI_SL with any prescribed determinant triple reduces to TI over K by a deterministic polynomial-time many-one reduction with one query. Membership in the class is decidable in deterministic polynomial time. This contains Theorem 1 of the cyclic-algebra package and settles its open case. | PROVED, unconditional |
| 3 | **Étale algebras.** The same holds for tensors isotopic to the multiplication of an étale K-algebra A = ∏ L_i. Each factor must either be Galois or have a Galois closure of degree polynomial in the input. The condition becomes membership in the product of norm groups ∏ N_{L_i}(L_i^×), and the chains for the factors are concatenated. | PROVED, unconditional |
| 4 | **Transfer to finite fields is blocked in this form.** Over F_q the norm conditions are vacuous, since norms of finite fields are surjective and H^1(F_q, H) = 0 for connected H (Lang). The F_q-charge of any tensor consists of a geometric part and a component-group (Kummer) part, and contains no H^1 of a connected group. Number-field TI_SL results whose content is a connected-torus H^1 condition (norm groups, Brauer classes, Hasse principle) therefore specialise to statements already trivial over F_q. A transfer by lifting tensors to an order and reducing modulo a prime needs lifts compatible with an unknown transporter, which already requires search for ordinary transporters over F_q. | PROVED (structural statement; not a lower bound) |

## Known versus new

Transitivity of norms, Hilbert 90, Lang's theorem and Wedderburn theory are classical. Recognising field multiplication tensors and computing Galois groups uses polynomial factorization over number fields (A. K. Lenstra 1983, Landau 1985). The fixed-signature compiler from tensor systems to one three-tensor query is Chen–Grochow–Qiao–Tang–Zhang, Theorem 4.1, with the ordered coordinate algebra used for geometric rank frames. We found no earlier occurrence of the norm-chain gadget or of a TI_SL ≤ TI reduction for non-cyclic Galois multiplication tensors. Prior-art search: arXiv/web for tensor isomorphism with norm equations, and the Grochow–Qiao series.

Why this evades the obstruction for cyclic algebras: those tests ask whether a fixed algebra built from c splits. That information lies in Brauer groups, and for non-cyclic G the class of c in Ĥ^0(G, L^×) does not inject into them. The norm chain instead uses the existential quantifier of the isomorphism problem over the whole torus R_{L/K} G_m and evaluates the norm character as a product of n characters, each defined over L. The query depends on the computed ordinary transporter only through the scalar c. It is not GL-natural in the second tensor, so the naturality barrier does not apply. Among the query models in TorusKernelTensorDeterminants it is a single monomial coset query. Over number fields one such query suffices, because the difficulty there is arithmetic (norm groups), not query count.

## Weakest step

Compiling a system with n + O(1) slot blocks into one three-tensor query. As for geometric rank frames, the slots are combined into one space with an ordered coordinate algebra K^I, and the fixed-signature compiler is then applied over a number field. We rely on the compiler being field-independent: its gadgets have 0/1 structure constants and its correctness argument is linear algebra over an arbitrary field. We did not re-derive it.

## Open questions

- Non-Galois fields L whose Galois closure has superpolynomial degree (e.g. generic degree-n fields, closure group S_n). The chain needs the n embeddings to live in one explicit field. Is there a chain through a tower of non-normal subfields?
- Semisimple algebras with non-split centre (central simple over a Galois field Z). The determinant is N_{Z/K} of a reduced norm. Can the Pfaffian block-volume construction of the central-simple package feed a Z-line carrying Nrd into a norm chain?
- The unrestricted Open Question 1.9. Over finite fields the remaining charge is of a different kind (row 4).

## Credits

Chen, Grochow, Qiao, Tang, Zhang (Open Question 1.9; Theorem 4.1, the fixed-signature compiler). A. A. Albert (isotopy). J. Tate (biquadratic norm example). S. Lang (H^1 of connected groups over finite fields). A. K. Lenstra and S. Landau (factoring over number fields). The cyclic-algebra package CyclicAlgebraReductionForSpecialLinearTI and the Lang-descent package DeterminantChargeLangDescent in this repository. No announced statement is used.

[Proofs](Proof.md)
