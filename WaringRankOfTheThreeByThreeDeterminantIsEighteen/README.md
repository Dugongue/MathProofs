# The Waring rank of the 3×3 determinant is 18

Over ℂ, the generic 3×3 determinant is a sum of 18 cubes of linear forms and of no fewer. Zach Teitler posed the question on the Open Problem Garden in 2019 ("What is the Waring rank of the determinant of a d × d generic matrix?"), and the 3×3 case had stood at 17 ≤ WR ≤ 18. The lower bound 17 comes from Conner–Harper–Landsberg's border rank and the upper bound 18 from Conner–Gesmundo–Landsberg–Ventura. Yaroslav Shitov claimed 18 in an unrefereed preprint (viXra 2010.0193, 2020). On Left to Solve, a sorry-free Lean proof of exactly this statement was merged. We audited the Lean statement against the source and found it faithful (for d = 3). We then read the Lean lower-bound proof line by line and wrote it out as a short human proof. The kernel step of that proof is replaced by a new half-page argument (Lemma K). We also record consequences: rank strictly above border rank for det₃, and det₃ strictly harder than perm₃ for sums of cubes.

**Status: written proof, not independently audited.** The result itself is kernel-checked in Lean by the Left to Solve contributors credited below. Our Proof.md is an independent human-readable account.

## Main theorem

**Theorem.** WR(det₃) = 18 over ℂ. Equivalently, the least r with det X = Σ_{k=1}^{r} ℓ_k(X)³ for linear forms ℓ_k on M₃(ℂ) is 18.

Proof idea (Proof.md, §§2–5). Polarizing a decomposition gives Q_X = 6 Σ_k ℓ_k(X) c_k c_kᵀ, where Q_X is the slice of the polarized determinant. Q_X has rank 4, 6 or 9 according to rank X. A Sylvester rank inequality gives t(X) + rank Q_X ≥ 2·dim U(X), where t(X) is the number of forms alive at X and U(X) is their span. The kernel lemma then shows that with ≤ 17 forms the alive forms at every rank-one matrix span all of M₃. A singular matrix killed by 7 of 17 forms then gives a contradiction.

## Corollaries

* **Rank above border rank.** R̲_S(det₃) = 17 < WR(det₃) = 18.
* **det₃ is harder than perm₃.** WR(perm₃) ≤ 16 (Glynn's formula plus 24xyz as 4 cubes), so WR(perm₃) < WR(det₃). This parallels Ilten–Teitler's product ranks 4 < 5.
* **ΣΛΣ size.** The optimal homogeneous sum-of-cubes formula for det₃ has top fan-in exactly 18.
* **Skew CW square.** The Kronecker square of the skew Coppersmith–Winograd tensor T_{skewcw,2} (which is det₃, per CGLV) has Waring rank 18 and Waring border rank 17.

## Comparison

| item | Left to Solve claim | fidelity | our result | status |
|---|---|---|---|---|
| opg-waring-rank-of-determinant | `IsLeast {r \| HasPowerSum r} 18`: det₃ is a sum of 18 cubes and not of fewer | **faithful** for d = 3. The OPG question asks for all d, so this is the first open case and not the general question. HasPowerSum uses exactly r cubes with zero forms allowed, which is the same as "at most r" | full human proof of the lower bound, with a new proof of the kernel lemma; corollaries C1–C4 | PROVED (Lean-checked by others; human proof here) |
| novelty | listed as an open problem | the value 18 was claimed in viXra 2010.0193 (Shitov, unrefereed). Literature in 2019–2022 records 17 ≤ WR ≤ 18 (Boij–Teitler arXiv 1908.08896 had ≥ 15; CHL ≥ 17; CGLV ≤ 18) | the Lean proof's header credits the reduction to slices and the rank inequality to an outline of Shitov's paper. The rest is independent | first machine-checked proof; credit to Shitov for the first claim |
| reduction R1 (PR #99502) | splits IsLeast into H1 (18 works) and H2 (nothing below 18) | faithful, trivial | none needed | PROVED |

## Open questions

1. Is the tensor rank R(det₃) equal to 17 or 18? Comon's question for det₃ is equivalent to R(det₃) = 18. The symmetric-slice argument does not transfer directly (Proof.md §7).
2. What is WR(perm₃)? It is at most 16. Can the same slice calculus, with Q_X for the permanent, settle it?
3. Does the method give anything for det₄? Known: 52 ≤ WR(det₄), using the border-rank input recorded in our package KroneckerSquaresAndFourByFourPermanentRanks.
4. Over which fields K of characteristic ≠ 2, 3 does WR_K(det₃) = 18 still hold? The proof uses algebraic closure three times.

## Credits

* Left to Solve contributors: `@yus100` (root proof, PR #189286), `@deetilya` (statement and source), `@YevhenDiachenko0` (step H2, PR #255760), `@drdedge` (step H1, PR #159417), `@Ciphore` (reduction R1, PR #99502). The formal statement is by `AkiRA-COM-FP`.
* Problem: Z. Teitler, Open Problem Garden, "Waring rank of determinant" (2019).
* Y. Shitov, "The Waring rank of the 3 × 3 determinant", viXra 2010.0193 (2020).
* A. Conner, A. Harper, J. M. Landsberg, arXiv 1911.07981; A. Conner, F. Gesmundo, J. M. Landsberg, E. Ventura, arXiv 1909.04785; C. Johns, Z. Teitler, arXiv 2004.06158; M. Boij, Z. Teitler, arXiv 1908.08896; H. Derksen, Z. Teitler, arXiv 1409.0061; N. Ilten, Z. Teitler, arXiv 1503.00822; D. G. Glynn (permanent formula).
