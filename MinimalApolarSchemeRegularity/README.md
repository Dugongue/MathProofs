# Regularity of minimal apolar schemes: exact value for every minimal apolar scheme of the unbounded-regularity family

**Status: written proof, not independently audited.** Revised version (December 2026). It supersedes the first version: the open item "is reg(W) = κ − 1 for a general minimal apolar scheme?" is now answered positively. Theorem 7 and Corollary 9 are unconditional. Corollary 8 uses the structure results of hexagon:2612.00669 (proof of its Theorem 1.1, §4.2–4.4), which we read but did not audit line by line.

Setting (hexagon:2612.00669): k algebraically closed of characteristic 0; d ≥ 3, κ ≥ 2 (the paper's k), m ≥ 1. V = P ⊕ U₁ ⊕ … ⊕ U_κ, dim P = 2, dim U_r = m, n = κm + 1; L_1, …, L_κ ∈ P pairwise non-proportional, p_r = [L_r], Q_r = Σ_i U_{r,i}²,

F = F_{κ,m}^{(d)} = Σ_r L_r^{d−2} Q_r.

reg(W) denotes the index of regularity min{ j : HF_W(j) = len W }.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | For concise F and apolar 0-dimensional W: reg(W) ≤ max(1, len W − n). Every minimal apolar scheme of F_{κ,m}^{(d)} has reg ≤ 2κ − 1 (all d ≥ 3, κ ≥ 2, m ≥ 1). | PROVED (first version) |
| 2 | **Block theorem.** Let W = ⊔ W_s, W_s local at p_s = [L_s], L_s ∈ P, with V = P ⊕ U_1 ⊕ … ⊕ U_κ. Assume (B1) each O_{W_s} has m³ = 0 and one-dimensional socle m², and the U_s*-coordinates span m/m²; (B2) the U_q*-coordinates (q ≠ s) restrict on W_s into m². Then **reg(Supp W) ≤ reg(W) ≤ max(2, reg(Supp W))**. No condition is imposed on the other P*-coordinates. | PROVED, unconditional |
| 3 | For d ≥ 3, κ ≥ 2, m > κ³ + 11κ² + 12κ: **every** minimal apolar scheme W of F_{κ,m}^{(d)} has **reg(W) = max(2, κ − 1)**. | CONDITIONAL on 2612.00669 §4.2–4.4 (support on the κ collinear points, local structure (1, m, 1), and the block conditions (B1), (B2), all established there for every minimal apolar scheme) |
| 4 | For κ ≥ 3, every scheme W(w) of the paper's (κ − d)κm-dimensional affine family (including the natural scheme Z) has reg = κ − 1. | PROVED (as a statement about these schemes; minimality is 2612.00669 Thm 1.1(1)) |

So, along this family, the regularity of a minimal apolar scheme is determined by F: it does not depend on which minimal apolar scheme is chosen, nor on d or m. With m ≈ κ³ this gives reg = κ − 1 ≈ n^{1/4} for every minimal apolar scheme.

How the general case was settled: the first version built separating forms as products of linear forms, which needs the linear form μ_r vanishing at L_r to vanish on W_r. When μ_r restricts to a nonzero socle element this construction genuinely fails, since then no linear form vanishes on W_r and not at the other points. The block theorem works instead on the dual side. It computes the image of O_{W}* in S_j through a terminating Taylor expansion and separates it by U-multidegree: the socle functional of W_s is the only one with a component of multidegree 2e_s, the tangent functionals the only ones of multidegree e_s, and what is left is the support.

## Open questions

1. Growth of R(n, d) := max reg over minimal apolar schemes of degree-d forms in n + 1 variables. This family gives R(n, d) ≥ c·n^{1/4} (and now even the *minimum* over minimal apolar schemes is ≥ c·n^{1/4}). Lowering the threshold m > κ³ + 11κ² + 12κ to linear in κ would give order √n.
2. Does the block theorem extend to local components of socle degree 3 (Hilbert function (1, m, m, 1) or (1, m, 1, 1))? The multidegree argument needs the top functional to have a component that no other functional has.

## Credits

hexagon:2612.00669, *Minimal Apolar Schemes Have Unbounded Regularity: Negative Answers to the Bernardi–Oneto–Taufer (2024) Questions* (the family, the support and cactus-rank theorems, the local structure of minimal apolar schemes, the moduli family). A. Bernardi, A. Oneto and D. Taufer (the questions); F. Gesmundo (AGATES problem list).

Full text: [Proof.md](Proof.md).
