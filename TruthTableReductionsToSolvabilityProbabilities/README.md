# Truth-table reductions to solvability probabilities: the code decides

Status: **written proof, not independently audited.**

Question (left open in `SolvabilityProbabilitiesAndStrongReducibilities`). Encode the Diophantine equations by a complete code: a decidable prefix-free set P of measure 1 with a computable bijection to the instances. Let Ω(H10) be the probability that a random code word names a solvable equation. Is H10 truth-table reducible to Ω(H10) under some complete code, or under every complete code?

Answer. **Under some complete code: yes.** There is a complete code under which every instance's solvability is a single binary digit of Ω(H10), so H10 ≤_{1-tt} Ω(H10) and in fact Ω(H10) ≡_tt H10. The same works for every problem whose complement contains an infinite decidable set with infinite complement, so the open question has content only for a *given* code. **Under every complete code: still open.** The natural route through randomness is closed.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | Let A ⊆ I be any set of instances such that I ∖ A contains an infinite decidable set D with I ∖ D infinite. On the standard complete code {1^m 0 w : \|w\| = m} there is a computable bijection with the instances such that the binary expansion of Ω(A) has digit A(u_m) in position 2m + 1 (u_m the m-th instance outside D) and 0 elsewhere. Hence A ≤_{1-tt} Ω(A) ≤_tt A | PROVED |
| Cor 2 | For H10 over Z (D = the constant equations c = 0, c ≠ 0) there is a complete code with H10 ≡_tt Ω(H10), each instance read off one digit. The same holds for every Diophantine problem of the series whose no-instances include an infinite decidable family | PROVED |
| Prop 3 | The depth route to a negative answer is closed: the halting set is not tt-reducible to any Martin-Löf random sequence (Bennett; Juedes–Lathrop–Lutz), but under a complete code Ω(A) is never random (`SolvabilityProbabilitiesAreNotRandom`, Theorem 2). A direct attempt to realise a random measure inside the standard complete code fails for the same reason | PROVED (remark) |
| — | H10 ≤_tt Ω(H10) under every complete code | OPEN |
| — | Depth-2 resource-bounded isomorphisms of Diophantine problems with K | not addressed |

## Idea

A complete code fixes only the multiset of weights, not which instance gets which weight. Put the undecided instances on one word per level of {1^m 0 w}, so they get the weights 2^{−(2m+1)}, and fill every other word with instances known to be unsolvable. Then Ω has no carries. Its odd-position digits are the answers and its even-position digits are 0.

## Open questions

1. Is H10 ≤_tt Ω(H10) under every complete code, or under the standard bijection of {1^m 0 w} with a natural enumeration of equations? A negative answer needs a code built against all truth tables while the uncontrolled part of H10 shifts Ω. The mimic trick of `SolvabilityProbabilitiesAndStrongReducibilities` makes Ω independent of one controlled choice, but the verdict of a table still depends on finitely many uncontrolled digits that settle only in the limit.
2. Is there an intrinsic (code-independent) version, for example the existence of a code with A ≰_tt Ω(A) for every 1-complete A?

## Credits

- C. H. Bennett, *Logical depth and physical complexity* (1988); D. W. Juedes, J. I. Lathrop, J. H. Lutz, *Computational depth and reducibility*, Theoret. Comput. Sci. 132 (1994): the halting set is not tt-reducible to a Martin-Löf random sequence (used as cited).
- C. Calude and A. Nies (Chaitin Ω is not tt-complete), for context.
- Builds on the repository packages `SolvabilityProbabilitiesAreNotRandom` and `SolvabilityProbabilitiesAndStrongReducibilities`.

Files: [Proof.md](Proof.md).
