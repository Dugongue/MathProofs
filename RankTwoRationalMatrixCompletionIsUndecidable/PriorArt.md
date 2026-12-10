# Addendum 2 (2026-12-10): prior art for the ∃ℝ statement, and a check of the generic gadgets

Status: informal, not independently audited. This addendum changes no theorem. It adds credits, places Corollary A′.1 of `GenericGadgets.md` against the literature, and records a line-by-line check of the side conditions in `GenericGadgets.md` §1.

## 1. Literature check: is "rank-2 completion over ℝ is ∃ℝ-complete" known?

We opened the following sources and found no earlier proof of hardness for exact rank-2 completion over ℝ, or over any infinite field.

| Source | What it proves | Relation to Corollary A′.1 |
|---|---|---|
| Y. Shitov, *How hard is the tensor rank?*, arXiv 1611.01559, Theorem 7 | Over commutative rings R ⊆ S, completion of rank **three** over S is polynomial-time equivalent to polynomial systems over S | Gives ∃ℝ-completeness for rank 3. Every rank k ≥ 3 follows by padding: take the block-diagonal sum with a specified (k−3)×(k−3) identity block and specified zero off-diagonal blocks. Rank 2 is not covered. Theorem A′ is the rank-2 analogue over infinite fields of characteristic ≠ 2. |
| M. Schaefer, J. Cardinal, T. Miltzow, *The existential theory of the reals as a complexity class: a compendium*, arXiv 2407.18006v1, entry (A16) | Records Buss–Frandsen–Shallit (1999): minimum rank of a matrix with variable entries is ∃ℝ-complete when variables may repeat | Lists minimum-rank *completion* (each variable once) as an open question and asks about hardness for constant rank bounds. Shitov's Theorem 7 settles the rank bound 3, though the compendium does not record it. Corollary A′.1 settles the rank bound 2. |
| A. Majumdar, *Affine rank minimization is ∃ℝ-complete*, arXiv 2602.14037 (preprint) | ARM(3) is ∃ℝ-complete: rank ≤ 3 under rational affine constraints | Completion is the special case of ARM in which each constraint fixes one entry. So ARM(3) also follows from Shitov, and Corollary A′.1 gives **ARM(2) ∃ℝ-complete**. That paper's Lemma 6.12 and Remark 6.13 explain why its determinant-forcing gadgets need rank 3. The gadgets here use no 3×3 minor at all, only multi-ratios of points on ℙ¹ around cycles (Lemma 1.2 of `Proof.md`). |
| M. Eisenberg-Nagy, M. Laurent, A. Varvitsiotis, arXiv 1203.6602 | Positive semidefinite completion of rank ≤ k, with all-ones diagonal, is NP-hard for every fixed k ≥ 2 | A different problem: symmetric, PSD, with diagonal constraints, and NP-hardness only. It is the closest earlier rank-2 hardness result. |
| D. Chawin, I. Haviv, arXiv 2506.18440, §1 | Survey: Peeters (1996) gives NP-hardness of rank-≤ d completion for d ≥ 3; for d = 2 only the PSD version (Eisenberg-Nagy–Laurent–Varvitsiotis) is cited | Confirms that plain exact rank-2 completion had no published hardness result. |

**Resulting classification over ℝ** (partial matrices with integer entries, polynomial-time many-one reductions):

| rank bound k | complexity of completion over ℝ | source |
|---|---|---|
| 1 | polynomial time | elementary (see below) |
| 2 | ∃ℝ-complete | Corollary A′.1 |
| ≥ 3 | ∃ℝ-complete | Shitov 1611.01559 Thm 7, plus padding |

*Rank 1 in polynomial time.* Every vertex (row or column) with a nonzero specified entry must have a nonzero vector. A zero entry between two such vertices makes the instance infeasible. Every other vertex can be set to 0, which satisfies all its zero entries. What remains is λ_i μ_j = c_ij on the bipartite graph of nonzero entries, over the group ℝ*. By the argument of Lemma 1.2 this holds iff the alternating product of the c_ij around each fundamental cycle of a spanning forest is 1. That is polynomially many rational products of polynomial bit length.

So over ℝ the threshold is between rank 1 and rank 2, not between rank 2 and rank 3 as the earlier literature left it. The same holds over every infinite field of characteristic ≠ 2, relative to POLY(K) (Theorem A′).

The credit in the README is to be read with this table: Shitov is the source for rank ≥ 3 over every ring, Buss–Frandsen–Shallit for repeated-variable min-rank, Eisenberg-Nagy–Laurent–Varvitsiotis for PSD rank 2. The README sentence "no complexity classification of rank-two completion over a general field was found in the literature" is confirmed by the sources above.

## 2. Check of the side conditions in `GenericGadgets.md` §1

Recall the conditions carried by the gadgets of `Proof.md` §2. D(a, a′; c; r) needs a, a′ ∉ {c, ∞}. M(a, b; v) needs a ≠ 0 and b ≠ 0, and the remaining nonzero entries (y ≠ v and the affinity conditions) then follow. All points are affine because of A(·). For each robust operation we list every condition and the parameter it constrains. In each condition the newest parameter appears with coefficient 1 or 2, so characteristic ≠ 2 guarantees that exactly one value is excluded.

**Addition z = x + y.** s₂ = 2s needs s ≠ 0. The midpoint c = (y + 2s)/2 needs y ≠ 2s. a₁ = 2s − x needs s ≠ x. z = 2c − a₁ needs a₁ ≠ c, which is 2s ≠ 2x + y. So s avoids {0, y/2, x, x + y/2}. **Correct as stated.**

**Subtraction z = u − w.** R_p(w) needs p ≠ w. X = u − w + 2p is an addition with its own later parameter. d = p + q is likewise. R_d(X) needs X ≠ d, that is q ≠ u − w + p. Then R_d(X) = 2d − X = 2q − u + w, and R_q of it needs 2q − u + w ≠ q, that is q ≠ u − w. The result is z = u − w. **Correct as stated.** Both conditions on q involve only u, w and the earlier p. The addition parameter of d = p + q is chosen after q.

**Multiplication z = xy.**
- b = y + t ≠ 0 needs t ≠ −y; M(·, t) needs t ≠ 0.
- a = 1 − x − s = R_c(x) with c = (1 − s)/2. Here R_0(s) needs s ≠ 0, the midpoint of 1 and −s needs s ≠ −1, R_c(x) needs s ≠ 1 − 2x, and a ≠ 0 needs s ≠ 1 − x. **Correct as stated.**
- v₁ = b(1 − a) = (x + s)(y + t). Correct.
- v₂ = M(1 − x − s′, t) = t(x + s′). Computing 1 − x − s′ in the same way needs s′ ∉ {0, −1, 1 − 2x, 1 − x}. **The text lists only s′ ≠ 1 − x; the other three are inherited from the construction of a and should have been listed.**
- v₃ = M(1 − s′, t) = ts′ needs 1 − s′ ≠ 0. **The text does not say how 1 − s′ is built.** Take 1 − s′ = R_H(s′) with H = P_{1/2}, the gadget D(s′, ·; H; −1). This needs s′ ≠ 1/2. With this, s′ avoids {0, −1, 1/2, 1, 1 − 2x, 1 − x}.
- sy = M(1 − y − t′, s) − M(1 − t′, s) needs t′ ∉ {0, −1, 1/2, 1, 1 − 2y, 1 − y}, again built the same way.
- st = M(1 − s, t) with 1 − s = R_H(s) needs s ∉ {1/2, 1}. These are conditions on s involving only constants. They are added to the list for s, which becomes {0, −1, 1/2, 1, 1 − 2x, 1 − x}.
- The three robust subtractions use fresh parameters chosen last.

**Order.** Choose s, then t, then s′, t′, and then the parameters of the auxiliary additions and subtractions in order of construction. Each condition excludes finitely many values of the newest parameter, determined by the solution and the earlier parameters. So Lemma G holds as stated over every infinite field of characteristic ≠ 2.

**Ties.** A parameter that occurs only as a centre (a w-copy) gets its u-copy from A(·), as required by the tie construction of `Proof.md` §2. Every point carries A(·), so this is automatic.

**Verdict.** The two omissions are presentational. Each adds finitely many exclusions of the newest parameter and changes neither Lemma G nor Theorem A′, Corollary A′.1, A′.2 or A′.3.

## 3. A new corollary recorded here

**Corollary A′.4 (affine rank minimisation at rank two).** ARM(2), that is deciding whether some real matrix of rank ≤ 2 satisfies given rational affine constraints, is ∃ℝ-complete. Membership is standard. Hardness follows because completion is the special case with one fixed entry per constraint. The same holds over every infinite field K of characteristic ≠ 2 relative to POLY(K): it is undecidable over ℚ (Bhargava–Burungale, arXiv 2611.16130).
