# The tensor-isomorphism catalogue in singly exponential time

Status: informal, not independently audited. Everything marked "modulo QZ" is conditional on the Qiao–Zhang manuscript, which is unrefereed.

The QZ theorems used here rest on internal steps that are hard to verify; see Proof.md §0:
- Thm 8.1 rests on Lemma E.19 (a rank bound over F_2) and on Lemma E.22 (the amortisation behind q^{O(n)} rather than q^{O(n log n)}).
- Thm 8.10 additionally rests on characteristic-2 cohomology vanishing (Thm 6.1–6.3, App. C). Our characteristic-2 and characteristic-3 results depend on that vanishing.

## The problem and its literature status

Y. Qiao and C. Zhang, "Testing isomorphism of finite groups in time polynomial in the group order" (manuscript, 3 November 2026; unrefereed; by its own methodology statement, its main results were generated with an AI system) claims two results relevant here:

- Thm 8.1: the full 3-tensor transporter over F_q within **any** generator-given subgroup Γ ≤ GL(U₁) × GL(U₂) × GL(U₃), in q^{O(n₁+n₂+n₃)}.
- Thm 8.10: transporters for degree-≤3 quotient tensor modules with affine translations, for any finite group with given representations, in p^{O(d)}. Here d is the total dimension of the representations only; multiplicities are free.

Its Corollary 1.4 derives q^{O(n)} bounds for cubic forms (char ≠ 2, 3), quadratic maps (char ≠ 2) and algebra isomorphism. The companion package QiaoZhangTransporterConsequences already records the consequences for counting, TI_SL, TI_O, TI_Sp, monomial TI and homogeneous B-systems. Zhang–Wang–Zhuang (arXiv:2611.18084) treat rings by table and bilinear maps over finite commutative rings.

This package goes through the remaining cells of our own catalogue of TI-type problems. For each it states which QZ black box gives which bound, extends Cor 1.4 to characteristics 2 and 3 and to affine substitutions, and says exactly where the q^{O(n)} bound does **not** survive.

All statements are running-time bounds. None is a reduction: equal bounds do not make two problems equivalent.

## Results

| # | Statement | Status |
|---|---|---|
| 2.1(1) | Pinned bilinear-system equivalence (right-hand side with p columns) in q^{O(n)}, **independent of p**. Through the round-1 gadget reduction to 3-TI one only gets q^{O(np²)}; absorbing the pin into the subgroup avoids the blow-up. | proved modulo QZ Thm 8.1 |
| 2.1(2,3) | Quadratic systems with constants; alternating systems with **exactly** fixed marks (the version left open in round 1, as a running time, not a reduction) in q^{O(n)}. | proved modulo QZ Thm 8.1 |
| 2.1(4,5) | (GL,GL,S), (GL,GL,Mon), all-monomial and all-permutation arrays in q^{O(n)}. For the GI-complete cells this is worse than Babai's quasipolynomial bound. No claim for code equivalence. | proved modulo QZ Thm 8.1 |
| 3.1 | Pinned equivalence with a spanning right-hand side is in P, with Las Vegas polynomial-time canonical forms. With k equations, q^{k²} poly. | proved (Qiao–Sun canonical forms; module isomorphism) |
| 4.2(1) | Cubic form equivalence in q^{O(n)} in **every** characteristic, including 2 and 3 (QZ Cor 1.4 excludes them). | proved modulo QZ Thm 8.10 |
| 4.2(2,3) | Quadratic map equivalence (homogeneous IP2S) and quadratic systems with constants in characteristic 2 in q^{O(n+m)}. | proved modulo QZ Thm 8.10 |
| 4.3 | Affine IP2S (Patarin's isomorphism of polynomials with affine secrets, degree ≤ 2), and affine equivalence of cubic polynomials, in q^{O(n+m)} in every characteristic. Homogenise and restrict to AGL ≤ GL(n+1). | proved modulo QZ Thm 8.1 (char ≠ 2) / Thm 8.10 |
| 5.2 | d-TI and degree-d form equivalence, d ≥ 4. Every kernel reduction to 3-TI composed with a q^{O(side)} algorithm costs q^{Ω(n^{d/3})}; this is worse than brute force for d ≥ 7. The known reduction (GQ Theorem B) composed with QZ gives q^{O(d² n^{d−1})}, worse than brute force for every d ≥ 4. | proved (the counting is Grochow–Qiao's Remark 9.1) |
| 5.3 | For d ≥ 4 there is no nonzero linear equivariant map from d-tensors into any degree-≤3 quotient tensor module over the natural modules of ∏ GL(U_i). So QZ Thm 8.10 cannot be applied to d-TI by direct linear encoding. | proved (composition factors) |

## What it means

- Every cell of our round-1 tables that lives on at most three tensor factors is in q^{O(n)} modulo QZ. The decisive point is the "any subgroup Γ" clause: side conditions (pins, marks, affine structure, permutation modes) become a subgroup and cost nothing, while the gadget reductions to plain 3-TI cost polynomial dimension and with it the singly exponential bound.
- Characteristic 2 and 3 cost nothing either, because QZ Thm 8.10 accepts quotient presentations. Forms are quotients of multilinear maps, with no division by 2 or 6.
- The bound stops at degree 3. For d-tensors and forms of degree ≥ 4, q^{O(n)} does not follow from the QZ statements by any linear-size kernel reduction (counting) or by any direct linear encoding (Lemma 5.3). Whether 4-TI or quartic form equivalence is in q^{O(n)} is open.

## Prior art and credits

All algorithmic content is due to Qiao and Zhang. The counting bound in Proposition 5.1 is Remark 9.1 of Grochow–Qiao (arXiv:1907.00309), and Theorem B there gives the d-TI → algebra reduction. The other results are routine for experts once the QZ statements are granted; we found none of them stated: not in QZ, not in arXiv:2611.18084, not in the companion package. Proposition 3.1 uses Qiao–Sun canonical forms (arXiv:2409.12457, Theorem 1.1) and module isomorphism (Chistov–Ivanyos–Karpinski; Brooksbank–Luks). Homogenisation for affine isomorphism-of-polynomials problems is standard (Patarin's IP setting).

Credits: Y. Qiao, C. Zhang; J. A. Grochow, Y. Qiao; Y. Qiao, X. Sun; A. Chistov, G. Ivanyos, M. Karpinski; P. A. Brooksbank, E. M. Luks; J. Patarin; L. Babai; W. Zhang, Z. Wang, J. Zhuang.

## Open questions

- 4-TI and quartic form equivalence in q^{O(n)}, or a barrier stronger than Lemma 5.3, for nonlinear encodings or other groups.
- Many-one reductions behind the new bounds: exact pinned alternating equivalence ≤ 3-TI; affine IP2S ≤ homogeneous IP2S.
- Code equivalence: does any subgroup formulation beat the known simply exponential bounds? (QZ §1.6.)

See [Proof.md](Proof.md).
