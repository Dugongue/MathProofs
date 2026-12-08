# Random bounded bilinear systems: sharp threshold and easy regimes

Status: written proof, not independently audited.

Model: a fixed nonzero bilinear map B: Z^m × Z^n → Z^p, a prime Q, a box Σ of σ integers distinct mod Q; s random rows Σ_{i,j} a_ij B(u_i, v_j) ≡ c_q (mod Q) with a_ij uniform in Z_Q, c_q uniform in Z_Q^p, unknowns u_i ∈ Σ^m, v_j ∈ Σ^n (1 ≤ i, j ≤ r). T = σ^{r(m+n)} is the number of box assignments.

## Results

| # | Statement | Status |
|---|---|---|
| 2.1 | E[#solutions] = T Q^{−ps} exactly, for every B. | PROVED |
| 2.2–2.3 | If B is anisotropic mod Q (m = n and every nonzero functional of B is a nondegenerate form; e.g. p = 1 with det ≠ 0 mod Q, or multiplication in an order of a number field with Q inert), the satisfiability threshold is sharp at s* = r(m+n) log σ / (p log Q), with a window of O(m²/p + 1) rows for Q ≥ r. In the ratio s/r: 2m log σ / (p log Q). | PROVED (second moment) |
| 2.4 | For degenerate B the first-moment location is wrong (example with a radical). | PROVED |
| 2.5 | Threshold for nondegenerate non-anisotropic B | OPEN (conjecture stated) |
| 3.1 | Given all pairings z_ij = B(u_i, v_j), a box realisation is found in polynomial time, for every B. | PROVED |
| 3.2 | Linearisation: s ≥ r² + log_Q T + ω(1) rows ⟹ errorless average polynomial time. | PROVED (technique KNOWN: Kipnis–Shamir linearisation) |
| 3.3 | Below the threshold the uniform and planted distributions are statistically close (distance ≤ (Q^p K / E[X])^{1/2}/2). | PROVED for anisotropic B |
| 4.1 | Integer model with right sides on the full range: refuted in polynomial time by a spectral bound except on a polynomially small fraction. | PROVED |
| — | Refuting random systems for s* < s < r² − ω(r); finding solutions below s* | OPEN, conjectured hard (analogue of random k-SAT refutation; see the companion package on the planted map for a reduction from LWE) |

Known versus new: the methods (first and second moment, linearisation, leftover hash lemma, spectral refutation) are standard. The threshold location and window for random bounded bilinear systems, and the realisation lemma 3.1, were not found in the literature.

## Weakest step

The type-counting Lemma 1.2 (collisions of the Gram map u_i, v_j ↦ uᵢᵀ M v_j), on which the second moment rests. Its crude constants only enter the window width.

## Open questions

- The threshold for non-anisotropic nondegenerate B (Open 2.5).
- A polynomial-time refutation, or evidence of hardness, strictly between s* and r² rows.
- The integer model with right sides at the typical scale A·r.

## Credits

Paley–Zygmund; A. M. Odlyzko (subspaces and random vectors); A. Kipnis and A. Shamir (linearisation); L. Goubin and N. Courtois (kernel attack); U. Feige (refutation hypothesis); R. Impagliazzo, L. Levin, M. Luby (leftover hash lemma); P. Ayre, A. Coja-Oghlan, P. Gao, N. Müller (thresholds for random linear equations).
