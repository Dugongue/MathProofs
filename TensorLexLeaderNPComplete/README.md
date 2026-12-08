# Lexicographic canonical forms for tensor isomorphism are NP-complete

Status: written proof, not independently audited.

Tensor isomorphism (TI) over a finite field is in NP ∩ coAM (Grochow–Qiao), so it is not NP-complete unless the polynomial hierarchy collapses. This package shows that the most natural canonical form, the lexicographically least element of the orbit, is NP-complete to compute already for 3-tensors, matrix codes and alternating matrix spaces, over every finite field.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | For a nonzero n × n' matrix of rank ρ, the maximum number of leading zeros (row-major) in its GL × GL orbit is n'(n − ρ) + n' − 1. | PROVED (elementary) |
| 2 | For 3-TI over every F_q (any order on F_q with 0 least), deciding whether the lex-leader of the orbit is ≤ a given word is NP-complete under deterministic Karp reductions. The source of hardness is the minimum distance of a linear code, embedded as a diagonal matrix space (rank = Hamming weight). | PROVED, using KNOWN hardness of minimum distance (Vardy; Austrin–Khot) |
| 3 | The same for matrix code equivalence, for d-tensor isomorphism with d ≥ 3, and for homogeneous bilinear-system instances. For d = 2 the lex-leader is in P (rank). | PROVED |
| 4 | The same for alternating matrix space isometry (TI-complete), in every characteristic, via the embedding c ↦ Σ c_i(E_{2i−1,2i} − E_{2i,2i−1}) of rank 2·wt(c). | PROVED |
| 5 | If the lex-leader problem Turing-reduces to TI over F_q, then PH = Σ₂ᵖ. | PROVED from KNOWN facts (TI ∈ NP ∩ coAM, Grochow–Qiao; Schöning's lowness) |
| 6 | Lex-leader computable in FP^NP; is it FP^NP-complete? | upper bound PROVED; completeness OPEN |

## Known versus new

- KNOWN: TI over F_q in NP ∩ coAM (Grochow–Qiao, arXiv:1907.00309, Remark 3.4); lex-least adjacency matrix of a graph is NP-hard (Babai–Luks); minimum distance NP-complete (Vardy over F_2; Austrin–Khot over every F_q, deterministic).
- Not found in the literature (two web searches, and the Grochow–Qiao papers): the NP-completeness of lex-leader canonical forms for tensors, matrix codes or alternating matrix spaces.

## Weakest step

The imported exact NP-hardness of minimum distance over fields of odd characteristic (Austrin–Khot). Over F_{2^k} the argument needs only Vardy's theorem and extension of scalars.

## Open questions

- FP^NP-completeness of the lex-leader function.
- Symmetric matrix spaces and cubic forms: isotropy breaks the leading-zero count.
- Lex-leader for matrix tuple equivalence (third group trivial), where isomorphism itself is in P.

## Credits

J. A. Grochow and Y. Qiao (TI framework, NP ∩ coAM); A. Vardy; P. Austrin and S. Khot; U. Schöning; L. Babai and E. M. Luks.

See [Proof.md](Proof.md).
