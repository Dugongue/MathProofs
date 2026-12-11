# Canonical forms for 3-tensors after the Qiao–Zhang isomorphism test

Status: informal, not independently audited. Theorems 1 and 2 and Proposition 3 do not depend on the Qiao–Zhang manuscript.

## The problem and its literature status

Y. Qiao and C. Zhang (manuscript, 3 November 2026, unrefereed, AI-generated per its own statement) claim 3-tensor isomorphism over F_q in q^{O(n)} and Cayley-table group isomorphism in poly(N). For graphs, Babai's quasipolynomial isomorphism test (2015) was followed by quasipolynomial canonical forms (STOC 2019). The analogous question here: is there a canonical form for n × n × n tensors over F_q in q^{O(n)}, equivalently (for alternating maps, p odd) canonical Cayley tables for class-2 exponent-p groups in poly(N)?

What was known before this package:
- Lex-leader canonical forms are NP-hard for tensors (our package TensorLexLeaderNPComplete).
- Matrix tuples have Las Vegas polynomial-time canonical forms under the left–right and conjugation actions (Qiao–Sun, arXiv:2409.12457, Theorem 1.1, Corollary 1.2). Qiao–Sun name tensor canonical forms as the motivating open problem.
- The naive canonical form is the minimum over GL³, costing q^{3n²}.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | For any generator-given subgroup Γ of the lower-triangular group B⁻ × B⁻ × B⁻, the lex-leader of Γ·T and the full coset of minimising elements can be computed deterministically in q^{O(n)}. The reason: initial lex segments are down-sets of the product order, so coordinate prefixes are Γ-equivariant, and a greedy algorithm with point stabilisers works. | proved, unconditional |
| 1.1 | Lex-leaders under the full GL³ in q^{Σ n_i(n_i−1)/2 + O(n)}, about the square root of the naive bound. All of the lex-leader hardness sits in the choice of flags. | proved |
| — | The NP-hardness of tensor lex-leaders comes from minimum distance of a k-dimensional code, which is solvable in q^k, so it does not rule out q^{O(n)} lex-leaders. | observation |
| 2 | CF(T) = lexmin_{g ∈ GL(k)} QS(g·T), with QS the Qiao–Sun left–right canonical form, is a canonical form for n₁ × n₂ × k tensors in q^{k²} poly (Las Vegas running time, deterministic output). It gives q^{O(n)} canonical forms when one side is O(√n), and q^{n²} poly for cubes. | proved modulo Qiao–Sun Thm 1.1 |
| 3 | For odd p: canonical Cayley tables for class-≤2 exponent-p groups in poly(N) ⟺ canonical forms for alternating bilinear maps over F_p in p^{O(n+m)} (Baer correspondence, canonical basis choice in a labelled table). | proved |
| 4 | **q^{O(n)} canonical forms for n × n × n tensors do not follow from the Qiao–Zhang statements.** The algorithm outputs a coset whose representative depends on the encoding. A canonical version would need invariant branching and canonical base cases: congruence via *-algebras, classical-group cohomology steps, and Luks–Miyazaki divide-and-conquer. For the first two none is known to us. | analysis; question OPEN |

## Verdict

The isomorphism problem has moved to q^{O(n)} (modulo QZ), but the best canonical form for cubes we can prove is q^{n²} poly, against the naive q^{3n²}. The gap between q^{O(n)} isomorphism and canonical forms is real and open. It is not explained by NP-hardness: lex-leaders are NP-hard, yet no lower bound excludes q^{O(n)} for them.

## Prior art and credits

Qiao–Sun canonical forms (arXiv:2409.12457). The Baer correspondence, and its use for isomorphism of class-2 exponent-p groups by Grochow–Qiao (arXiv:1907.00309). Schreier–Sims (Sims; Furst–Hopcroft–Luks). Babai–Luks canonical forms (1983). Babai's canonical forms for graphs (STOC 2019). Blass–Gurevich and Fortnow–Grochow on canonical forms versus equivalence relations. Theorem 1 and Theorem 2 are short and likely known to experts in some form; we did not find them stated.

Credits: Y. Qiao, X. Sun, C. Zhang; J. A. Grochow; L. Babai, E. M. Luks; C. C. Sims; M. Furst, J. Hopcroft; A. Blass, Y. Gurevich; L. Fortnow.

## Open questions

- A q^{O(n)} (or even q^{o(n²)}) canonical form for n × n × n tensors over F_q. Equivalently, for alternating maps and odd p, poly(N) canonical tables for class-2 exponent-p groups.
- Lex-leaders for 3-tensors in q^{O(n)}.
- Canonical forms for matrix tuple congruence (the *-algebra base case), in odd and in even characteristic.
- Do the Grochow–Qiao gadget reductions between 3-tensors and alternating maps transfer canonical forms (reconstruction from the canonical image)?

See [Proof.md](Proof.md).
