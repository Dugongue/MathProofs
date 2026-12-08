# Bounded bilinear systems as structured multivariate quadratic systems

Written proof, not independently audited.

A B-system (rows Σ a^{(q)}_{ij} B(u_i, v_j) = c_q for a fixed bilinear map B, as in FeasibleManinBilinearSystems) is placed exactly inside multivariate quadratic (MQ) cryptography, and the field versions are attacked.

## Results

| # | Statement | Status |
|---|-----------|--------|
| 1.1 | A B-system is the bilinear system with coefficient tensor a ⊗ B (Kronecker product); for B = d·xy it is every bipartite bilinear system | PROVED |
| 1.3 | Bipartite quadratic systems = quadratic maps with two complementary common isotropic subspaces; a B-system over a field is an oil-and-vinegar system whose oil space is public | PROVED |
| 1.4 | Scalar B-systems are literally the Kipnis–Shamir modelling of a MinRank instance (s × (r+1) matrices, target rank r) | PROVED (the modelling itself KNOWN) |
| 1.5 | Equivalence of B-systems under shape-preserving changes of unknowns is matrix code equivalence (TI-complete, the MEDS problem); B plays no role | PROVED (MCE facts KNOWN) |
| — | Seed "random B-systems with the same centre give a hard isomorphism problem" | KILLED: the centre depends on B only, so all B-systems share it |
| 1.6 | Kronecker cancellation a ⊗ B ≅ a' ⊗ B ⟹ a ≅ a' | OPEN |
| 2.1 | Over F_q: if ρ r ≥ s p' + k (one side has more freedom than there are equations), all right sides are solvable by linear algebra for all but a q^{−k} fraction of coefficient arrays | PROVED |
| 3.1 | If the coefficient array has rank r² (s ≥ r²), the Gram tensor B(u_i, v_j) is recovered by linear algebra and a solution follows: any field for p' = 1; q^{O(1)} enumeration for fixed B; deterministic polynomial time over Z in a fixed box | PROVED |
| 4.1 | Planted scalar instances with r + ω(log r) ≤ s ≤ r^{2−ε} need time 2^{Ω(r)} | CONJECTURE |

## Known versus new

Known: Kipnis–Shamir MinRank modelling; UOV inversion by fixing vinegar; Faugère–Safey El Din–Spaenlehauer degree-of-regularity bound min(n_x, n_y) + 1 for generic bilinear systems; TI-completeness of matrix code equivalence (Grochow–Qiao). Not found in the literature in this form: the Kronecker dictionary for B-systems, the one-sided surjectivity bound of Theorem 2.1 with the rank parameter ρ of B, and the Gram-tensor recovery of Theorem 3.1. All are elementary.

## Weakest step

Section 4 (the middle window) is a survey of attack costs applied to this shape; Conjecture 4.1 rests on that survey and on the MQ reduction of the companion package, which covers structured, not uniform, coefficient arrays.

## Open questions

- Kronecker cancellation (Question 1.6).
- A rigorous polynomial-time algorithm, or a reduction from a named assumption, for uniform scalar instances with s = r + O(1).
- Complexity of monomial (box-preserving) equivalence of B-systems over Z.

## Credits

A. Kipnis, J. Patarin, L. Goubin (UOV); A. Kipnis, A. Shamir (relinearisation, MinRank modelling); L. Goubin, N. Courtois (kernel attack); J.-C. Faugère, M. Safey El Din, P.-J. Spaenlehauer (bilinear Gröbner bases); J. A. Grochow, Y. Qiao (TI-completeness); T. Chou et al. (MEDS); E. Petrank, R. M. Roth (code equivalence).
