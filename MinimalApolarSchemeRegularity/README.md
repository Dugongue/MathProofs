# Regularity of minimal apolar schemes: an unconditional upper bound and exact values on the moduli family

**Status: written proof, not independently audited.** Items 1, 2, 4 are unconditional. Item 3 uses the support theorem of hexagon:2612.00669 (Theorem 1.1(2)); item 4's word "minimal" uses its cactus-rank theorem (Theorem 1.1(1)).

Setting (hexagon:2612.00669): k algebraically closed of characteristic 0; d ≥ 3, k ≥ 2, m ≥ 1 (we write κ for the number of points to avoid a clash with the field: κ = the paper's k). V = P ⊕ U₁ ⊕ … ⊕ U_κ with dim P = 2, dim U_r = m, n = κm + 1, L_1,…,L_κ ∈ P pairwise non-proportional, p_r = [L_r], Q_r = Σ_i U_{r,i}², and

F = F_{κ,m}^{(d)} = Σ_r L_r^{d−2} Q_r.

The paper shows that, for m > κ³ + 11κ² + 12κ, cr(F) = κ(m+2), every minimal apolar scheme is supported on the κ collinear points p_r, and reg(W) ≥ κ − 1, with reg(Z) = κ − 1 for the natural scheme Z (κ ≥ 3). It also gives a (κ − d)κm-dimensional affine family W(w) of minimal apolar schemes when κ ≥ d + 1.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | If F ∈ S_d is concise in n+1 variables and W is a 0-dimensional apolar scheme, then reg(W) ≤ max(1, len(W) − n). In particular every minimal apolar scheme has reg ≤ cr(F) − n. | PROVED (standard Hilbert-function argument, written out) |
| 2 | For all d ≥ 3, κ ≥ 2, m ≥ 1: every minimal apolar scheme of F_{κ,m}^{(d)} has **reg(W) ≤ 2κ − 1**. | PROVED, unconditional |
| 3 | For m > κ³ + 11κ² + 12κ: every minimal apolar scheme W of F_{κ,m}^{(d)} has κ − 1 ≤ reg(W) ≤ 2κ − 1. So the regularity of minimal apolar schemes of this family is Θ(κ), uniformly in the choice of W, and Question 2 of Bernardi–Oneto–Taufer fails with linear growth in κ along this family. | CONDITIONAL on 2612.00669 Thm 1.1(2) for the lower bound |
| 4 | For κ ≥ 3, every scheme W(w) of the paper's affine family (including Z = W(0)) has **reg(W(w)) = κ − 1 exactly**. More generally this holds for any disjoint union W = ⊔ W_r of local schemes at the p_r satisfying three explicit conditions (P1)–(P3) below. | PROVED (as a statement about these schemes); they are *minimal* apolar schemes by 2612.00669 Thm 1.1(1) |
| 5 | For a general minimal apolar scheme of F_{κ,m}^{(d)}, is reg(W) = κ − 1? | OPEN. The only obstruction to the proof of item 4 is the possibility that the linear form μ_r along the line restricts on W_r to a socle element outside the image of U*. |

Note: the Bernardi–Ranestad bound cr ≤ 2n + 2 is for *general* cubics only, so it does not give a uniform bound on regularity for all cubics; item 1 with an arbitrary upper bound on cr is the uniform statement.

## Open questions

1. Item 5.
2. Determine R(n, d) := max reg(W) over minimal apolar schemes of degree-d forms in n+1 variables. The paper's family gives R(n, d) ≥ c·n^{1/4} (since n ≈ κ⁴); item 1 gives R(n, d) ≤ max cr − n.
3. Can the threshold m > κ³ + 11κ² + 12κ be lowered to a linear function of κ? That would raise the lower bound on R(n, d) to order √n.

## Credits

hexagon:2612.00669, *Minimal Apolar Schemes Have Unbounded Regularity: Negative Answers to the Bernardi–Oneto–Taufer (2024) Questions* (the family F_{κ,m}^{(d)}, its natural scheme, the support and cactus-rank theorems, the moduli family W(w)). A. Bernardi, A. Oneto and D. Taufer (the questions); F. Gesmundo (AGATES problem list); A. Bernardi and K. Ranestad (cactus rank of cubics).

Full text: [Proof.md](Proof.md).
