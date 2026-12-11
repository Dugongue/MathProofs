# Pinned system equivalence is tensor isomorphism

Status: informal, not independently audited.

## Problem

A bilinear (or quadratic) Diophantine system Σ_{i,j} (A_q)_{ij} B(u_i, v_j) = c_q is given by a matrix tuple **A** and a right-hand side C. Linear changes of the unknowns and invertible recombinations of the equations act on (**A**, C). With C = 0 this is 3-tensor isomorphism (3-TI) in the matrix-tuple model of Grochow and Qiao, or symmetric / alternating matrix space isometry. With C ≠ 0 the recombination R must carry C to C′, which pins part of the third-mode action. The companion package BilinearSystemInstanceEquivalence proved this pinned problem 3-TI-complete only for a fixed number p of right-hand-side columns. Its gadget had exponential size in p, and input p was left open (its Remark 1.4).

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Pinned bilinear-system equivalence ≡ 3-TI over every field, with polynomial-time many-one reductions, **p part of the input**. The output has dimension O(n p²) instead of n·2^{O(p)}. | proved |
| 2 | Pinned symmetric systems ≡ symmetric matrix space isometry ≡ 3-TI over every field. For char ≠ 2: linear equivalence of systems of quadratic equations with constants is 3-TI-complete. | proved (the homogeneous hardness and membership are cited from Grochow–Qiao, Cor. 7.4 and the remark after Cor. 8.5) |
| 3 | Pinned alternating systems with marks fixed up to a common scalar ≡ alternating matrix space isometry ≡ 3-TI. The exact version is the same problem with the scalar restricted to the square class of 1. | proved; exact version ≤ 3-TI OPEN |
| 4 | Over Q, Theorems 1–2 make equivalence of pinned bilinear and quadratic Diophantine systems decidable iff 3-TI over Q is decidable. | corollary |

The key change is a separating gadget with block sizes in a window [m, 2m). Rank then recognises supports of size ≤ 1, and that is all the earlier correctness proof used. Distinct subset sums, which force exponential sizes, are not needed. In the symmetric case the block sizes must be odd: P P^T = λ I in odd dimension forces λ to be a square, so the common scalar can be absorbed. In the alternating case no block parity does this, which is why only the projective version is settled.

## Prior art

- Grochow–Qiao, arXiv 1907.00309: 3-TI ≤ alternating / symmetric matrix space isometry (Prop. 7.3, Cor. 7.4), and the matrix-tuple model.
- Grochow–Qiao, arXiv 2306.16317 (Part IV), §4.3 (automorphism gadget lemmas 4.6–4.7): a general method for restricting TI to subgroups that are projections of tensor automorphism groups. The pinned problem is TI with the third-mode group restricted to the stabiliser of C. It may also follow from that framework with a suitable gadget tensor; we did not derive it that way. Our gadget is direct and self-contained.
- Rank-separated identity blocks are a standard individualisation device in this literature. The new points here are the polynomial window, the odd-size trick and the projective alternating statement. We found no prior statement of Theorems 1–3, but they are routine for experts.

## Open questions

- Exact pinned alternating equivalence (class-2 exponent-p groups with exactly marked commutator elements) ≤ 3-TI by a many-one reduction.
- Affine substitutions (u ↦ Pu + b), which add linear terms (Patarin's IP with affine maps). Homogenising needs a flag-preserving gadget.
- Over Z, Step 0 of the normalisation fails (RC = C′ over Z needs more than equal row spaces).

## Credits

J. A. Grochow, Y. Qiao for the TI framework and gadget lemmas. F. Manin (Conjecture 7.2 setting of B-systems). Companion package BilinearSystemInstanceEquivalence.
