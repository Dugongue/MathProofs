# Polynomial isomorphism of Manin bilinear problems

Status: **written proof, not independently audited.** Details in [Proof.md](Proof.md).

Manin's Conjecture 7.2 is proved: for each fixed nonzero bilinear map B over the integers, solvability of B-systems is undecidable. Here: how rigid is that class at the level of polynomial-time structure, and where does the NP layer sit inside it?

| # | Statement | Status |
|---|---|---|
| 1.2 | For every nonzero B, the Manin problem QBLIN(B) is p-isomorphic to the halting set; hence all QBLIN(B) (all B, all dimensions) are pairwise p-isomorphic, and p-isomorphic to Hilbert's tenth problem over Z | PROVED, given the project's polynomial-time reduction from c.e. sets (ManinBilinearManuscript, Theorem A) |
| 2.1 | The bounded problem (solution in a box [−N, N], N in unary, or N fixed ≥ N_B) is p-isomorphic to SAT; first-order isomorphic to SAT given Agrawal's theorem | PROVED |
| 3.1 | The least witness size w_B(n) of solvable B-systems of size ≤ n eventually exceeds every computable function | PROVED, given the same reduction |
| 4.1 | For every fixed simply connected finite Y that is not a rational H-space, the extension problem EXT(Y) is p-isomorphic to the halting set | CONDITIONAL on linear size of the simplicial gadgets in Manin's Theorem 8.1 construction (not re-checked) |

## Idea

Padding inside the bilinear language is free: rows k·B(u_1, v_1) − k·B(u_1, v_1) = 0 are satisfied by every assignment, carry arbitrary information in k, and leave the solution set unchanged. With polynomial-time reductions in both directions, the Berman–Hartmanis theorem (which does not need NP) gives p-isomorphisms. The witness-growth theorem is a recursion-theorem diagonal against the length-increasing isomorphism.

## Known versus new

KNOWN and cited: Berman–Hartmanis padding theorem; Agrawal's first-order isomorphism theorem; Myhill's theorem (recursive isomorphism of the c.e.-complete sets, so the recursive version of 1.2 is classical once the conjecture is proved); Jones–Matiyasevich polynomial-time Diophantine coding. Project inputs: the polynomial-time reduction of c.e. sets to two-term B-systems (ManinBilinearManuscript), the constant-box NP-completeness (FeasibleManinBilinearSystems). Not found in the literature: the p-isomorphism statements for Manin's problem and the witness-growth theorem for it. Both are short given the inputs.

## Weakest step

The polynomial-time bound of the project reduction from c.e. sets to B-systems (used for 1.2 and 3.1), which was not re-audited here. Theorem 2.1 does not depend on it.

## Open questions

1. Prove Proposition 4.1 unconditionally by counting simplices in the fat-wedge construction.
2. Is the counting version (#solutions in a box, up to the forced factor) complete under parsimonious-up-to-a-known-factor reductions that are also bijective on instances?
3. For which natural restricted families of B-systems (bounded rows, bounded left unknowns) does the p-isomorphism with SAT or with the halting set persist?

## Credits

L. Berman and J. Hartmanis; M. Agrawal; J. Myhill; J. P. Jones and Yu. V. Matiyasevich; F. Manin (Conjecture 7.2 and Theorem 8.1); B. Koymans and C. Pagano.
