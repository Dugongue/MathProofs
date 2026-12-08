# Bilinear systems with both sides short: rank-one SIS

Status: **written proof, not independently audited.**

Take a fixed bilinear map B, uniform coefficients a mod q, and a bilinear system Σ_{i,j} a^{(q)}_{ij} B(u_i, v_j) ≡ c_q in which *both* the left and the right unknowns are secret and short. The system is linear in the table T = (B(u_i, v_j)), which has rank one for B = uv. So the problem is **SIS restricted to rank-one solutions**. This package places it exactly between two SIS problems, proves one-wayness of the planted map in the compressing regime, and solves it in polynomial time when the number of rows reaches r_L r_R.

| # | Statement | Status |
|---|---|---|
| 1.1 | SIS_{s, r_L r_R} (bound C_Bβ²) ≤ bilinear SIS (both sides short, nontrivial table, bound β) ≤ SIS_{s, r_R}. So it is hard assuming worst-case SIVP_γ in dimension s, and no harder than linear SIS. | PROVED (reductions); hardness CONDITIONAL on SIVP_γ |
| 2.2 | The planted bilinear map (line-planted for general B; uniform for B = uv) is one-way when min(r_L, r_R)·log(2N+1) ≥ s·log q + O(1): an inverter yields an SIS solver. | PROVED (reduction); CONDITIONAL |
| 3.1 | If s ≥ r_L r_R: linearisation plus a fixed-dimension integer-programming solution of the "complete-table problem" inverts planted instances in polynomial time, for every fixed B. | PROVED (attack) |
| 3.2 | One side with polynomially many values: guess it and solve linearly. | PROVED (attack) |
| 3.3 | Rank-one MinRank attacks (relinearisation, support minors) are expected to be polynomial for s ≥ c·r_L r_R. | KNOWN techniques; heuristic here |
| 3.4 | One-wayness in the window max(r_L + r_R + 1, entropy bound) < s < c₀ r_L r_R. | CONJECTURE (attacks listed) |

**Single strongest statement.** For every fixed nonzero B, finding short u, v (both secret) with a nontrivial table and Σ a_{ij}^{(q)} B(u_i, v_j) ≡ 0 for uniform a is at least as hard as SIS with s rows and r_L r_R columns, and at most as hard as SIS with s rows and r_R columns.

**Known versus new.** The SIS worst-case-to-average-case theorem, the leftover hash lemma, Lenstra's algorithm and the algebraic MinRank attacks are KNOWN. A "bilateral SIS" in the literature (Wang–Zhu–Ma–Feng 2014) consists of two independent linear SIS instances and is not this problem. The rank-one SIS sandwich, the one-wayness theorem and the complete-table algorithm were not found in the literature. They are elementary.

**Weakest step.** Heuristic 3.3 is quoted, not proved. The exact location of the polynomial-time threshold below r_L r_R is not determined, so Conjecture 3.4's window is only as good as the attacks considered.

**Answer to "at least as hard as LWE?"** For uniform coefficients this is OPEN. On degenerate distributions, where a frame gadget forces one side to be a constant, LWE with bounded uniform errors reduces to bounded bilinear systems, with no rounding needed (companion package IntegerBoxVersusModularBilinearSystems).

**Open.** (i) A reduction from LWE (or SIS) in the injective window of Conjecture 3.4. (ii) The exact algebraic-attack threshold for rank-one tables with short factors.

**Credits.** C. Gentry, C. Peikert, V. Vaikuntanathan; R. Impagliazzo, L. Levin, M. Luby; H. W. Lenstra Jr.; A. Kipnis, A. Shamir; M. Bardet et al.; J.-C. Faugère, M. Safey El Din, P.-J. Spaenlehauer; S. Wang, Y. Zhu, D. Ma, R. Feng; F. Manin (bilinear systems).
